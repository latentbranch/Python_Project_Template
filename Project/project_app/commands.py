# ==========================================================
# Script:      commands.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Contains reusable application commands and logic.
# ==========================================================

"""Reusable application commands."""

import logging


def run_example(logger: logging.Logger) -> None:
    """Run the template's example command."""

    logger.info("Example command completed successfully.")
