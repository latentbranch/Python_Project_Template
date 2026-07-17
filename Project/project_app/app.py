# ==========================================================
# Script:      app.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Coordinates application startup and main flow.
# ==========================================================

"""Primary application flow."""

from project_app.commands import run_example
from project_app.config import APPLICATION_NAME, LOGS_DIR, OUTPUTS_DIR
from project_app.headers import build_header
from project_app.logging_utils import create_logger
from project_app.utilities import ensure_directories
from project_app.version import __version__


def main() -> int:
    """Run the application and return a process exit code."""

    ensure_directories(LOGS_DIR, OUTPUTS_DIR)
    logger = create_logger()

    try:
        print(build_header(f"{APPLICATION_NAME} v{__version__}"))
        logger.info("Application started.")
        run_example(logger)
        logger.info("Application finished successfully.")
        return 0
    except Exception:
        logger.exception("Application stopped because of an unhandled error.")
        return 1
