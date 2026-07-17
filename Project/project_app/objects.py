# ==========================================================
# Script:      objects.py
# Version:     1.0.0
# Author:      Kyle May
# Created:     2026-07-17
# Description: Contains project-specific classes and models.
# ==========================================================

"""Project-specific classes and data models."""

from dataclasses import dataclass


@dataclass(slots=True)
class ExampleRecord:
    """Example data model that can be replaced by project classes."""

    name: str
    value: int
