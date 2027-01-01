"""Scaffold a complete Higgsfield AI Film Studio project directory tree."""

import argparse
import json
from pathlib import Path

FOLDERS = [
    "Characters/Faces",
    "Characters/Outfits",
    "Characters/Sheets",
    "Characters/Video_ID",
    "Characters/Voices",
    "Locations/Clay",
    "Locations/Swatches",
    "Locations/Final",
    "Props",
    "Previs",
    "Scenes/Tests",
    "Scenes/Renders",
    "Audio",
    "Edit",
]


def main() -> None:
    parser = argparse.ArgumentParser(description="Initialize a local AI Film Studio project.")
    parser.add_argument("project_dir", help="Target directory for the film project.")
    parser.add_argument("--name", default="Untitled_Film", help="Human-readable film title.")
    parser.add_argument("--code", default="PRJ1", help="Short element prefix code (e.g. AZ2, RV1).")
    parser.add_argument("--model", default="HappyWan Prime", choices=["HappyWan Prime", "Seedance 2.5", "Meta Muse Video 2"])
    args = parser.parse_args()

    root = Path(args.project_dir).resolve()
    for rel in FOLDERS:
        (root / rel).mkdir(parents=True, exist_ok=True)

    registry = {
        "project_name": args.name,
        "project_code": args.code.lower(),
        "aspect_ratio": "2.39:1",
        "default_video_model": args.model,
        "lut_file": "",
        "elements": {"characters": [], "locations": [], "props": []},
    }
    reg_path = root / "asset_registry.json"
    if not reg_path.exists():
        reg_path.write_text(json.dumps(registry, indent=2) + "\n", encoding="utf-8")

    print(f"Initialized studio project '{args.name}' ({args.code}) at {root}")


if __name__ == "__main__":
    main()
