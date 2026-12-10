"""Functions used in preparing Guido's gorgeous lasagna.

Learn about Guido, the creator of the Python language:
https://en.wikipedia.org/wiki/Guido_van_Rossum

This is a module docstring, used to describe the functionality
of a module and its functions and/or classes.
"""

EXPECTED_BAKE_TIME = 40
PREPARATION_TIME = 2

def bake_time_remaining(elapsed_bake_time):
    """Calculate the bake time remaining.

    Parameters:
        elapsed_bake_time (int): The baking time already elapsed.

    Returns:
        int: The remaining bake time (in minutes) derived from 'EXPECTED_BAKE_TIME'.

    Function that takes the actual minutes the lasagna has been in the oven as
    an argument and returns how many minutes the lasagna still needs to bake
    based on the `EXPECTED_BAKE_TIME`.
    """
    return EXPECTED_BAKE_TIME - elapsed_bake_time

def preparation_time_in_minutes(layers):
    """Calculate the preparation time in minutes.

    Parameters:
        layers (int): The number of layers.

    Returns:
        int: The preparation time (in minutes) derived from 'PREPARATION_TIME'.

    Function that takes the number of layers the lasagna has as
    an argument and returns how many minutes the lasagna will need to prepare
    based on the `PREPARATION_TIME`.
    """
    return PREPARATION_TIME * layers
    
def elapsed_time_in_minutes(number_of_layers, elapsed_bake_time):
    """Calculate the total elapsed time in minutes.

    Parameters:
        number_of_layers: (int): The number of layers.
        elapsed_bake_time: (int): How long it's already been in the oven.

    Returns:
        int: Total elapsed time getting the lasagna ready.

    Function that takes the number of layers and elapsed bake time and calculates the total.
    """
    return preparation_time_in_minutes(number_of_layers) + elapsed_bake_time
