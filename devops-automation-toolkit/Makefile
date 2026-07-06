SHELL := /usr/bin/env bash

NAMESPACE ?= demo-payments
DEPLOYMENT ?= sample-api
OVERLAY_ROOT ?= ../payment-platform-environment-setup/k8s/overlays
ARTIFACT_DIR ?= artifacts

.PHONY: lint render-matrix policy-check readiness evidence validate

lint:
	bash -n scripts/*.sh
	python3 -m py_compile scripts/*.py

render-matrix:
	./scripts/render_kustomize_matrix.sh $(OVERLAY_ROOT) $(ARTIFACT_DIR)/rendered

policy-check:
	python3 scripts/policy_check.py --manifest-dir $(ARTIFACT_DIR)/rendered

readiness:
	python3 scripts/readiness_report.py --namespace $(NAMESPACE) --output $(ARTIFACT_DIR)/readiness-report.json

evidence:
	./scripts/evidence_bundle.sh $(NAMESPACE) $(ARTIFACT_DIR)/evidence

validate: lint render-matrix policy-check
