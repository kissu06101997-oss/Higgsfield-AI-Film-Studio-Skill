"""Validate shot list readiness, bucket durations for Seedance/HappyWan, and estimate credits."""

import argparse
import csv
import math
from collections import defaultdict
from pathlib import Path

MODEL_LIMITS = {
    "happywan": {"max_sec": 45.0, "draft_480_per_30s": 30.0, "final_1080_per_30s": 120.0},
    "seedance": {"max_sec": 30.0, "draft_480_per_30s": 90.0, "final_1080_per_30s": 480.0},
}
REQUIRED_COLS = ["Shot", "Size_and_Angle", "What_Happens", "Line", "Seconds"]


def main() -> None:
    parser = argparse.ArgumentParser(description="Validate shot list readiness and estimate credits.")
    parser.add_argument("csv_path", help="Path to shot-list CSV.")
    parser.add_argument("--model", default="happywan", choices=["happywan", "seedance"])
    parser.add_argument("--takes", type=int, default=4, help="480p draft takes per clip bucket (default 4).")
    args = parser.parse_args()

    cfg = MODEL_LIMITS[args.model]
    rows = list(csv.DictReader(Path(args.csv_path).open(encoding="utf-8-sig")))
    if not rows:
        raise SystemExit("ERROR: Shot list CSV is empty.")

    missing_cols = [c for c in REQUIRED_COLS if c not in rows[0]]
    if missing_cols:
        raise SystemExit(f"ERROR: Missing required columns: {missing_cols}")

    buckets = defaultdict(list)
    unready = []
    for r in rows:
        for col in REQUIRED_COLS:
            if not (r.get(col) or "").strip():
                unready.append((r.get("Shot", "?"), col))
        sec = float(r["Seconds"])
        bucket = (r.get("Clip_Bucket") or f"Clip_{r['Shot']}").strip()
        buckets[bucket].append((r["Shot"], sec))

    if unready:
        print("NOT READY SHOTS (fill every column before generating):")
        for shot_id, col in unready:
            print(f"  - Shot {shot_id}: missing {col}")
        raise SystemExit(1)

    total_draft_credits = 0.0
    total_final_credits = 0.0
    over_limit = False

    print(f"Model: {args.model} | Max clip: {cfg['max_sec']:.0f}s | Takes/bucket: {args.takes}")
    for b, items in buckets.items():
        dur = sum(s for _, s in items)
        status = "OK" if dur <= cfg["max_sec"] else f"OVER LIMIT ({dur:.1f}s > {cfg['max_sec']:.0f}s -> SPLIT)"
        if dur > cfg["max_sec"]:
            over_limit = True
        scale = max(dur / 30.0, 0.25)
        draft_cr = math.ceil(scale * cfg["draft_480_per_30s"] * args.takes)
        final_cr = math.ceil(scale * cfg["final_1080_per_30s"])
        total_draft_credits += draft_cr
        total_final_credits += final_cr
        print(f"  {b}: {len(items)} shots, {dur:.1f}s [{status}] | 480p ({args.takes} takes) ~{draft_cr} cr | 1080p locked ~{final_cr} cr")

    print(f"TOTAL ESTIMATE -> 480p Drafts: ~{total_draft_credits:.0f} cr | 1080p Locked Final: ~{total_final_credits:.0f} cr")
    if over_limit:
        raise SystemExit(2)


if __name__ == "__main__":
    main()
