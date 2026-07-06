#!/usr/bin/env python3
import argparse
import pathlib
import sys


def check_file(path: pathlib.Path) -> list[str]:
    text = path.read_text(encoding="utf-8")
    failures: list[str] = []

    if "privileged: true" in text:
        failures.append(f"{path}: privileged containers are not allowed")
    if "allowPrivilegeEscalation: true" in text:
        failures.append(f"{path}: privilege escalation is not allowed")
    if "kind: Deployment" in text and "readinessProbe:" not in text:
        failures.append(f"{path}: deployment is missing readinessProbe")
    if "kind: Deployment" in text and "livenessProbe:" not in text:
        failures.append(f"{path}: deployment is missing livenessProbe")
    if "kind: Deployment" in text and "resources:" not in text:
        failures.append(f"{path}: deployment is missing resources block")
    if "kind: NetworkPolicy" not in text:
        failures.append(f"{path}: rendered environment is missing NetworkPolicy")

    return failures


def main() -> int:
    parser = argparse.ArgumentParser(description="Run lightweight manifest policy checks")
    parser.add_argument("--manifest-dir", required=True)
    args = parser.parse_args()

    manifest_dir = pathlib.Path(args.manifest_dir)
    if not manifest_dir.is_dir():
        print(f"manifest directory not found: {manifest_dir}", file=sys.stderr)
        return 2

    failures: list[str] = []
    for path in sorted(manifest_dir.glob("*.yaml")):
        failures.extend(check_file(path))

    if failures:
        for failure in failures:
            print(failure, file=sys.stderr)
        return 1

    print(f"Policy checks passed for {manifest_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
