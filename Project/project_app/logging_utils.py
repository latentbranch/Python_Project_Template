# ==========================================================
# Script:      logging_utils.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Configures consistent console and file logging.
# ==========================================================

"""Logging configuration helpers."""

from __future__ import annotations

import logging
from pathlib import Path

from project_app.config import DEFAULT_LOG_NAME, LOGS_DIR
from project_app.settings import DEFAULT_SETTINGS, Settings

_LOG_FORMAT = "%(asctime)s | %(levelname)-8s | %(name)s | %(message)s"
_DATE_FORMAT = "%Y-%m-%d %H:%M:%S"


def create_logger(
    name: str = DEFAULT_LOG_NAME,
    *,
    log_directory: Path = LOGS_DIR,
    settings: Settings = DEFAULT_SETTINGS,
) -> logging.Logger:
    """Create or return a configured application logger.

    Handlers are added only once, preventing duplicate messages when the
    function is called repeatedly.
    """

    logger = logging.getLogger(name)
    logger.setLevel(settings.log_level)
    logger.propagate = False

    if logger.handlers:
        return logger

    formatter = logging.Formatter(_LOG_FORMAT, datefmt=_DATE_FORMAT)

    if settings.log_to_console:
        console_handler = logging.StreamHandler()
        console_handler.setFormatter(formatter)
        logger.addHandler(console_handler)

    if settings.log_to_file:
        log_directory.mkdir(parents=True, exist_ok=True)
        file_handler = logging.FileHandler(
            log_directory / f"{name}.log",
            encoding="utf-8",
        )
        file_handler.setFormatter(formatter)
        logger.addHandler(file_handler)

    return logger
