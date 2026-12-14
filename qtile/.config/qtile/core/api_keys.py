from pathlib import Path

from libqtile.log_utils import logger


def _load_secrets():
    """Return the OpenWeather key, or None so the bar loads without weather."""
    secrets_path = Path.home() / ".config" / "qtile" / "secrets.env"

    try:
        lines = secrets_path.read_text().splitlines()
    except OSError:
        logger.warning("Qtile secrets file is missing or unreadable: %s", secrets_path)
        return None

    secrets = {}
    for line in lines:
        line = line.strip()
        if not line or line.startswith("#"):
            continue

        name, separator, value = line.partition("=")
        if not separator:
            continue

        name = name.strip()
        if name.startswith("export "):
            name = name[7:].strip()
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "'\"":
            value = value[1:-1]
        secrets[name] = value

    if "OPENWEATHER_API_KEY" not in secrets:
        logger.warning("OPENWEATHER_API_KEY is missing from %s", secrets_path)
    return secrets.get("OPENWEATHER_API_KEY")


open_weather = _load_secrets()
