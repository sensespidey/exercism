defmodule PaintByNumber do
  def palette_bit_size(color_count) do
    pbs(color_count, 1)
  end
  defp pbs(color_count, bits) do
    if color_count <= 2 ** bits do
      bits
    else
      pbs(color_count, bits + 1)
    end
  end

  def empty_picture() do
    <<>>
  end

  def test_picture() do
    << 0::2, 1::2, 2::2, 3::2 >>
  end

  def prepend_pixel(picture, color_count, pixel_color_index) do
    b = palette_bit_size(color_count)
    if picture == <<>> do
      <<pixel_color_index::size(b)>>
    else
      <<pixel_color_index::size(b), picture::bitstring>>
    end
  end

  def get_first_pixel(picture, color_count) do
    b = palette_bit_size(color_count)
    if picture == <<>> do
      nil
    else 
      <<pixel::size(^b), _::bitstring>> = picture
      pixel
    end
  end

  def drop_first_pixel(picture, color_count) do
    b = palette_bit_size(color_count)
    if picture == <<>> do
      empty_picture()
    else
    <<_::size(^b), rest::bitstring>> = picture
    rest      
    end
  end

  def concat_pictures(picture1, picture2) do
    <<picture1::bitstring, picture2::bitstring>>
  end
end
