# ==========================================================
# Script:      settings.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Defines user-adjustable runtime settings.
# ==========================================================

"""User-adjustable application settings."""

from dataclasses import dataclass
import logging


@dataclass(frozen=True, slots=True)
class Settings:
    """Runtime settings for the application."""

    log_level: int = logging.INFO
    log_to_console: bool = True
    log_to_file: bool = True


DEFAULT_SETTINGS = Settings()
