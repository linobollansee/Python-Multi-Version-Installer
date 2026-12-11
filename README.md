# Python Multi-Version Installer

A simple Windows batch script that automates the installation of multiple Python versions using the official Python Install Manager (`py`).

Instead of manually installing each version, this script loops through a predefined list of Python versions, installs them automatically, and displays a summary of successful and failed installations.

## Features

- **Automated installation** – Installs multiple Python versions sequentially.
- **Multiple versions** – Supports Python 2.7 and Python 3.5 through 3.15.
- **Installation status** – Displays success or failure for each version.
- **Failure tracking** – Counts unsuccessful installations without stopping the process.
- **Installation summary** – Displays the total number of versions and failed installations.
- **Version verification** – Lists installed Python versions at the end.

## Supported Python Versions

The script attempts to install the following Python versions:

| # | Python Version | Release Year |
|---|----------------|--------------|
| 1 | Python 2.7 | 2010 |
| 2 | Python 3.5 | 2015 |
| 3 | Python 3.6 | 2016 |
| 4 | Python 3.7 | 2018 |
| 5 | Python 3.8 | 2019 |
| 6 | Python 3.9 | 2020 |
| 7 | Python 3.10 | 2021 |
| 8 | Python 3.11 | 2022 |
| 9 | Python 3.12 | 2023 |
| 10 | Python 3.13 | 2024 |
| 11 | Python 3.14 | 2025 |
| 12 | Python 3.15 | 2026 |

*Note: Release years refer to the initial release of each Python version series. Actual availability depends on the Python Install Manager and the availability of installable builds for your Windows architecture.*

## Requirements

- Windows 10 or Windows 11.
- Python Install Manager installed.
- The `py` command available in the Windows command line.
- Internet connection to download Python installations.
- Sufficient disk space for multiple Python installations.

## Installation

1. Download or clone this repository.
2. Locate the `install-all-python-versions.bat` file.
3. Make sure the Python Install Manager is installed.
4. Open Command Prompt and verify that the `py` command works:

```cmd
py --version
```

## Usage

1. Navigate to the directory containing the batch file.
2. Run the script by double-clicking it or executing it from Command Prompt:

```cmd
install-all-python-versions.bat
```

3. Wait while the script processes all Python versions.
4. Review the installation results.
5. Press any key when prompted to close the window.

**Tip:** Run the script with an internet connection and allow sufficient time for all versions to download and install.

## Example Output

```text
========================================
      PYTHON VERSION INSTALLER
========================================

[1/12] Installing Python 2.7...
[SUCCESS] Python 2.7

[2/12] Installing Python 3.5...
[SUCCESS] Python 3.5

[3/12] Installing Python 3.6...
[SUCCESS] Python 3.6

...

[12/12] Installing Python 3.15...
[SUCCESS] Python 3.15

========================================
              SUMMARY
========================================
Total versions: 12
Failed: 0

All installations completed!

Installed Python versions:
...
```

*The output above is an illustrative example. Actual results depend on installation availability and system configuration.*

## How It Works

The script performs the following operations:

1. Disables command echoing and enables delayed variable expansion.
2. Defines the list of Python versions to install.
3. Initializes counters for total installations, completed installations, and failures.
4. Iterates through the version list.
5. Executes `py install` for each Python version.
6. Checks the exit code to determine whether the installation succeeded.
7. Updates the failure counter when an installation fails.
8. Displays a final installation summary.
9. Executes `py list` to show the installed Python versions.

## Customization

You can customize the Python versions by modifying the `versions` variable in the batch file.

For example:

```bat
set "versions=3.10 3.11 3.12 3.13"
```

If you change the number of versions, remember to update the total counter:

```bat
set /a total=4
```

## Troubleshooting

| Problem | Possible Solution |
|---------|-------------------|
| `'py' is not recognized` | Install or repair the Python Install Manager and verify PATH configuration. |
| Installation fails | Check your internet connection and whether the requested version is available. |
| Insufficient disk space | Free up disk space before running the installer. |
| Some versions cannot be installed | Check whether those versions are supported by the Python Install Manager. |
| Permission errors | Try running Command Prompt as Administrator if required. |

## Important Notes

- The script does not uninstall or replace existing Python installations.
- Multiple Python versions can coexist on the same Windows machine.
- Some older Python versions may not have installable builds available through the current installer.
- Installing multiple Python versions can consume significant disk space.
- The script reports installation failures but continues with the remaining versions.

## License

Feel free to use, modify, and distribute this script according to your project's license terms.

---

**Happy Python installing!** 🐍
