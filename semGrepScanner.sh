#!/bin/bash

source ./BP-BASE-SHELL-STEPS/functions.sh
source ./BP-BASE-SHELL-STEPS/log-functions.sh

SCAN_PATH="${WORKSPACE}/${CODEBASE_DIR}"

logInfoMessage "Running Semgrep scan on ${SCAN_PATH}"

mkdir -p reports
chmod -R 777 reports

OUTPUT_FILE="reports/semgrep-report.json"

semgrep scan \
  --config auto \
  --json \
  --output ${OUTPUT_FILE} \
  ${SCAN_PATH}

if [ $? -ne 0 ]; then
    logWarningMessage "Semgrep scan completed with findings"
else
    logInfoMessage "Semgrep scan completed successfully"
fi

generateOutput ${ACTIVITY_SUB_TASK_CODE} false "Semgrep scan completed"