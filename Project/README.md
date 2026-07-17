# Python Project Template

A reusable, GitHub-ready Python project scaffold for Windows development. The template uses a project-local virtual environment, a small application package, consistent logging, tests, configuration paths, and maintenance batch files.

## Structure

```text
Project/
├── main.py                    # Root entry point
├── project_app/               # Application package
│   ├── app.py                 # Main program flow
│   ├── commands.py            # Reusable application commands
│   ├── config.py              # Stable constants and paths
│   ├── headers.py             # Console display helpers
│   ├── logging_utils.py       # Logger configuration
│   ├── objects.py             # Classes and data models
│   ├── settings.py            # User-adjustable settings
│   ├── utilities.py           # General helper functions
│   └── version.py             # Single version source
├── tests/                     # Automated tests
├── docs/                      # Documentation
├── src/                       # Reference/source assets
├── logs/                      # Generated logs; ignored by Git
├── outputs/                   # Generated output; ignored by Git
├── secret/                    # Private files; ignored by Git
├── Launch_Main.bat
├── Setup_Project.bat
├── Update_Requirements.bat
├── Archive_Project.bat
├── requirements.txt
├── requirements-dev.txt
├── pyproject.toml
└── .gitignore
```

## Initial setup

1. Install Python 3.11 or newer and enable the Windows Python launcher.
2. Run `Setup_Project.bat`.
3. Run `Launch_Main.bat`.

Equivalent commands:

```powershell
py -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

For development tools:

```powershell
.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
```

## Running the project

```powershell
.venv\Scripts\python.exe main.py
```

`Launch_Main.bat` resolves every path relative to its own location, so it works regardless of the terminal's current directory.

## Tests and quality checks

```powershell
.venv\Scripts\python.exe -m pytest
.venv\Scripts\python.exe -m ruff check .
.venv\Scripts\python.exe -m mypy project_app
```

## Requirements workflow

`Update_Requirements.bat` records packages installed in `.venv` to `requirements.txt`. It does not upgrade packages automatically, because upgrading and recording dependencies are separate operations.

For a reusable application template, manually maintained direct dependencies are often cleaner than a full `pip freeze`. Use the batch file when an exact environment snapshot is required.

## Archive workflow

Run `Archive_Project.bat` to create a timestamped ZIP in the project's parent directory:

```text
17-07-2026_14-35-42_Project_Archive.zip
```

The archive excludes private, generated, and machine-specific content, including:

- `.git`, `.venv`, IDE metadata, caches, and build directories
- `logs`
- `secret`
- environment files, log files, Python bytecode, and temporary files

The archive includes the project folder itself as the top-level ZIP directory.

## Logging

Use the shared logger factory instead of configuring logging in individual modules:

```python
from project_app.logging_utils import create_logger

logger = create_logger(__name__)
logger.info("Application event")
```

`create_logger()` prevents duplicate handlers and creates the `logs` directory automatically.

## Versioning

The application version is defined in `project_app/version.py` and exported from `project_app/__init__.py`:

```python
from project_app import __version__
```

Keep the version in `pyproject.toml` synchronized when publishing a package.

## Adapting the template

1. Rename `project_app` to the package name for the new project.
2. Update imports from `project_app` to the new package name.
3. Update project metadata in `pyproject.toml`.
4. Replace the example command and model.
5. Add runtime dependencies to `requirements.txt` or `pyproject.toml`.

## Security notes

Never commit credentials, API keys, account files, or customer data. Put private development files in `secret/` or environment variables. The directory is ignored by Git and excluded from archives, but that is not a substitute for proper credential management.
