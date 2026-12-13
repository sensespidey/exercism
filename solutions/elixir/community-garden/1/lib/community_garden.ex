# Use the Plot struct as it is provided
defmodule Plot do
  @enforce_keys [:plot_id, :registered_to]
  defstruct [:plot_id, :registered_to]
end

defmodule CommunityGarden do
  def start(opts \\ []) do
    Agent.start(fn -> %{next_id: 1, plots: []} end, opts)
  end

  def list_registrations(pid) do
    Agent.get(pid, fn state -> state[:plots] end)
  end

  def register(pid, register_to) do
    plot_id = Agent.get_and_update(pid, fn state -> 
      {state[:next_id], %{state | next_id: state[:next_id]+1}} 
    end)
    
    new_plot = %Plot{plot_id: plot_id, registered_to: register_to}
    Agent.update(pid, fn state -> 
      Map.update!(state, :plots, fn plots -> 
        [new_plot | plots] end) 
      end)
    new_plot
  end

  def release(pid, plot_id) do
    Agent.update(pid, fn state -> 
      Map.update!(state, :plots, fn plots ->
        Enum.filter(state[:plots], fn plot -> 
          plot.plot_id != plot_id 
          end)
      end)
    end)
  end

  def get_registration(pid, plot_id) do
    Agent.get(pid, fn state -> 
      {:ok, plots} = Map.fetch(state, :plots)
      Enum.find(plots, {:not_found, "plot is unregistered"}, fn plot -> 
        plot.plot_id == plot_id 
      end)
    end)
  end
end
