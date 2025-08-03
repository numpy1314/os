#!/usr/bin/env python3
"""
multi-rank-log (https://github.com/yfblock/multi-rank-log)

Author: Converted from original by yfblock
License: MIT
"""

import argparse
import json
import os
import sys
from datetime import datetime, timezone
from pathlib import Path
from typing import Dict


class MultiRankLogger:

    def __init__(
        self,
        details: str,
        points: str,
        ref: str,
        stop_if_fail: bool = False,
        public_dir: str = "public",
    ):
        self.details = details
        self.points_string = points
        self.points = points.split("/") if points else []
        self.stop_if_fail = stop_if_fail
        self.public_dir = public_dir
        self.ref = ref



    def _generate_timestamp(self) -> str:
        now = datetime.now(timezone.utc)
        return now.strftime("%Y_%m_%d_%H_%M_%S")

    def _read_latest_json(self) -> Dict[str, str]:
        latest_file = Path("latest.json")
        if latest_file.exists():
            try:
                with open(latest_file, "r", encoding="utf-8") as f:
                    content = f.read().strip()
                    return json.loads(content) if content else {}
            except (json.JSONDecodeError, IOError) as e:
                print(f"Warning: Could not read latest.json: {e}")
                return {}
        return {}

    def _create_public_dir(self) -> None:
        try:
            Path(self.public_dir).mkdir(parents=True, exist_ok=True)
        except OSError as e:
            print(f"Warning: Could not create public directory: {e}")

    def _check_points(self) -> None:
        if (
            self.stop_if_fail
            and len(self.points) >= 2
            and self.points[0] != self.points[1]
        ):
            print("Error: Did not get all points.")
            sys.exit(1)

    def _write_log_file(self, filename: str) -> None:
        log_path = Path(self.public_dir) / filename
        log_content = f"{self.details}\n\nPoints: {self.points_string}"

        try:
            with open(log_path, "w", encoding="utf-8") as f:
                f.write(log_content)
            print(f"Log file written: {log_path}")
        except IOError as e:
            print(f"Error writing log file: {e}")
            sys.exit(1)

    def _write_latest_json(self, latest_data: Dict[str, str]) -> None:
        latest_path = Path(self.public_dir) / "latest.json"

        try:
            with open(latest_path, "w", encoding="utf-8") as f:
                json.dump(latest_data, f, indent=2, ensure_ascii=False)
            print(f"Latest index updated: {latest_path}")
        except IOError as e:
            print(f"Error writing latest.json: {e}")
            sys.exit(1)

    def run(self) -> None:
        print("multi-rank-log starting...")
        print(f"Branch: {self.ref}")
        print(f"Points: {self.points_string}")
        print(f"Public directory: {self.public_dir}")

        self._check_points()
        self._create_public_dir()

        latest_data = self._read_latest_json()
        timestamp = self._generate_timestamp()
        filename = f"{timestamp}.txt"
        latest_data[self.ref] = filename

        self._write_log_file(filename)
        self._write_latest_json(latest_data)

        print("multi-rank-log completed successfully!")


def get_git_ref() -> str:
    return os.environ.get("CNB_BRANCH", "main")


def generate_timestamp() -> str:
    now = datetime.now(timezone.utc)
    return now.strftime("%Y_%m_%d_%H_%M_%S")


def read_latest_json(public_dir: str) -> Dict[str, str]:
    latest_file = Path(public_dir) / "latest.json"
    if latest_file.exists():
        try:
            with open(latest_file, "r", encoding="utf-8") as f:
                content = f.read().strip()
                return json.loads(content) if content else {}
        except (json.JSONDecodeError, IOError) as e:
            print(f"Warning: Could not read latest.json: {e}")
            return {}
    return {}


def create_public_dir(public_dir: str) -> None:
    try:
        Path(public_dir).mkdir(parents=True, exist_ok=True)
    except OSError as e:
        print(f"Warning: Could not create public directory: {e}")


def check_points(points: str, stop_if_fail: bool) -> None:
    if stop_if_fail and points:
        points_list = points.split("/")
        if len(points_list) >= 2 and points_list[0] != points_list[1]:
            print("Error: Did not get all points.")
            sys.exit(1)


def write_log_file(public_dir: str, filename: str, details: str, points: str) -> None:
    log_path = Path(public_dir) / filename
    log_content = f"{details}\n\nPoints: {points}" if details else f"Points: {points}"

    try:
        with open(log_path, "w", encoding="utf-8") as f:
            f.write(log_content)
        print(f"Log file written: {log_path}")
    except IOError as e:
        print(f"Error writing log file: {e}")
        sys.exit(1)


def write_latest_json(public_dir: str, latest_data: Dict[str, str]) -> None:
    latest_path = Path(public_dir) / "latest.json"

    try:
        with open(latest_path, "w", encoding="utf-8") as f:
            json.dump(latest_data, f, indent=2, ensure_ascii=False)
        print(f"Latest index updated: {latest_path}")
    except IOError as e:
        print(f"Error writing latest.json: {e}")
        sys.exit(1)


def run_logger(
    details: str, points: str, stop_if_fail: bool, public_dir: str, ref: str
) -> None:
    git_ref = ref

    print("multi-rank-log starting...")
    print(f"Branch: {git_ref}")
    print(f"Points: {points}")
    print(f"Public directory: {public_dir}")

    check_points(points, stop_if_fail)
    create_public_dir(public_dir)

    latest_data = read_latest_json(public_dir)
    timestamp = generate_timestamp()
    filename = f"{timestamp}.txt"
    latest_data[git_ref] = filename

    write_log_file(public_dir, filename, details, points)
    write_latest_json(public_dir, latest_data)

    print("multi-rank-log completed successfully!")


def main():
    parser = argparse.ArgumentParser(
        description="Generate log files for classroom ranking programs",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  %(prog)s --details "Test completed" --points "8/10"
  %(prog)s --details "Assignment submitted" --points "10/10" --stop-if-fail
  %(prog)s --details "Lab work" --points "5/5" --public-dir logs --ref feature-branch
        """,
    )

    parser.add_argument(
        "--details",
        default="",
        help="the details of the execution. write the details information to the log file.",
    )

    parser.add_argument(
        "--points",
        required=True,
        help="the points of the execution. write the points to the end of the log file. such as xx/xx",
    )

    parser.add_argument(
        "--stop-if-fail",
        action="store_true",
        help="fail the whole workflow if the points not get full",
    )

    parser.add_argument(
        "--public-dir", default="public", help="the directory to save temporary logs"
    )

    parser.add_argument(
        "--ref", required=True, help="Git reference (branch name)"
    )

    args = parser.parse_args()

    try:
        run_logger(
            details=args.details,
            points=args.points,
            stop_if_fail=args.stop_if_fail,
            public_dir=args.public_dir,
            ref=args.ref,
        )
    except KeyboardInterrupt:
        print("\nOperation cancelled by user.")
        sys.exit(1)
    except Exception as e:
        print(f"Unexpected error: {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()
