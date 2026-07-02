#!/usr/bin/env bash
set -euo pipefail

namespace="${1:-}"
job_name="${2:-}"
sql_file="${3:-}"

if [[ -z "$sql_file" && -n "$job_name" ]]; then
  sql_file="$job_name"
  job_name="db-migration"
fi

if [[ -z "$job_name" ]]; then
  job_name="db-migration"
fi

if [[ -z "$namespace" || -z "$sql_file" ]]; then
  echo "usage: $0 <namespace> [job-name] <sql-file>" >&2
  exit 2
fi

if [[ ! -f "$sql_file" ]]; then
  echo "SQL file not found: ${sql_file}" >&2
  exit 1
fi

kubectl -n "$namespace" create configmap "${job_name}-sql" --from-file=migration.sql="$sql_file" --dry-run=client -o yaml | kubectl apply -f -
kubectl -n "$namespace" delete job "$job_name" --ignore-not-found=true
kubectl -n "$namespace" apply -f - <<YAML
apiVersion: batch/v1
kind: Job
metadata:
  name: ${job_name}
spec:
  backoffLimit: 1
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: migration
          image: postgres:16-alpine
          command: ["sh", "-c", "psql \"$DATABASE_URL\" -f /migration/migration.sql"]
          env:
            - name: DATABASE_URL
              valueFrom:
                secretKeyRef:
                  name: database-credentials
                  key: url
          volumeMounts:
            - name: migration-sql
              mountPath: /migration
      volumes:
        - name: migration-sql
          configMap:
            name: ${job_name}-sql
YAML

kubectl -n "$namespace" wait --for=condition=complete "job/${job_name}" --timeout=300s
