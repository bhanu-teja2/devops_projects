#!/usr/bin/env python3
import argparse
import json
import subprocess
from datetime import datetime, timezone


def kubectl_json(args):
    result = subprocess.run(["kubectl", *args, "-o", "json"], check=True, text=True, capture_output=True)
    return json.loads(result.stdout)


def main():
    parser = argparse.ArgumentParser(description="Generate a Kubernetes namespace readiness report")
    parser.add_argument("--namespace", required=True)
    parser.add_argument("--output", default="readiness-report.json")
    args = parser.parse_args()

    deployments = kubectl_json(["-n", args.namespace, "get", "deployments"])
    services = kubectl_json(["-n", args.namespace, "get", "services"])
    pods = kubectl_json(["-n", args.namespace, "get", "pods"])

    report = {
        "generatedAt": datetime.now(timezone.utc).isoformat(),
        "namespace": args.namespace,
        "deployments": [],
        "services": len(services.get("items", [])),
        "podSummary": {"running": 0, "notRunning": 0},
    }

    for item in deployments.get("items", []):
        desired = item.get("spec", {}).get("replicas", 0)
        ready = item.get("status", {}).get("readyReplicas", 0)
        report["deployments"].append(
            {
                "name": item["metadata"]["name"],
                "desiredReplicas": desired,
                "readyReplicas": ready,
                "ready": desired == ready,
            }
        )

    for item in pods.get("items", []):
        phase = item.get("status", {}).get("phase")
        if phase == "Running":
            report["podSummary"]["running"] += 1
        else:
            report["podSummary"]["notRunning"] += 1

    with open(args.output, "w", encoding="utf-8") as handle:
        json.dump(report, handle, indent=2)
        handle.write("\n")

    print(f"Wrote readiness report to {args.output}")


if __name__ == "__main__":
    main()
