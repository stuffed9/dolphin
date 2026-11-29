"""
Module for controlling the emulation.
"""


def pause() -> None:
    """
    Pauses the emulation. Acts like tapping the "Pause"-Button.
    """

def resume() -> None:
    """ 
    Resumes the emulation. Acts like tapping the "Play"-Button.
    """

def reset() -> None:
    """
    Resets the emulation. Acts like tapping the "Reset"-Button.
    """

def set_speed(speed: float) -> None:
    """
    Sets the emulation speed limit, like the speed hotkeys.
    1.0 is full speed, 0 disables the speed limit (unlimited).
    The value is not saved to the config file.
    """

def get_speed() -> float:
    """
    Returns the current emulation speed limit (1.0 = full speed, 0 = unlimited).
    """
