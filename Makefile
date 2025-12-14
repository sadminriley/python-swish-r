# For scanning and reporting sadminriley/pythontest image with Trivy locally.

IMAGE_NAME ?= sadminriley/python-test
IMAGE_TAG  ?= latest
IMAGE ?= $(IMAGE_NAME):$(IMAGE_TAG)
TRIVY_SEVERITY ?= HIGH,CRITICAL,MEDIUM # you could add low and unknown if desired.
REPORT_DIR ?= reports


.PHONY: help scan scan-json scan-ci remediate clean

help:
	@echo "Available targets:"
	@echo "  scan        - Scan image for CVE vulnerabilities"
	@echo "  scan-json   - Scan image and generate JSON report"
	@echo "  scan-ci     - Scan image and fail on HIGH/CRITICAL"
	@echo "  rebuild     - Rebuilds image after fixing requirements.txt"
	@echo "  clean       - Runs rm -rf on outputted json report from scan-json"
	@echo ""
	@echo "Defaults:"
	@echo "  IMAGE=$(IMAGE)"


scan:
	@mkdir -p $(REPORT_DIR)
	trivy image \
	  --severity $(TRIVY_SEVERITY) \
	  $(IMAGE)


scan-json:
	@mkdir -p $(REPORT_DIR)
	trivy image \
	  --severity $(TRIVY_SEVERITY) \
	  --format json \
	  --output $(REPORT_DIR)/trivy-report.json \
	  $(IMAGE)
	@echo "JSON report written to $(REPORT_DIR)/trivy-report.json"


scan-ci:
	trivy image \
	  --severity $(TRIVY_SEVERITY) \
	  --exit-code 1 \
	  $(IMAGE)


rebuild:
	@echo "Please ensure you have actually fixed the requirements.txt before rebuilding the docker image with no cache...\n"
	@echo "Rebuilding image $(IMAGE)..."
	docker build --no-cache -t $(IMAGE) .


clean:
	rm -rf $(REPORT_DIR)
