#!/bin/bash
source /opt/buildpiper/shell-functions/functions.sh
source /opt/buildpiper/shell-functions/log-functions.sh

SCAN_PATH="${WORKSPACE}/${CODEBASE_DIR}"
REPORT_DIR="/home/buildpiper/reports"
REPORT_OUTPUT="${REPORT_DIR}/${OUTPUT_FILE}"

mkdir -p ${REPORT_DIR}

STATUS=0

logInfoMessage "Running Semgrep scan on ${SCAN_PATH}"
sleep $SLEEP_DURATION

logInfoMessage "Executing command"
logInfoMessage "semgrep scan --config ${SEMGREP_CONFIG} --json --output ${REPORT_OUTPUT} ${SCAN_PATH}"

semgrep scan \
  --config ${SEMGREP_CONFIG} \
  --json \
  --output ${REPORT_OUTPUT} \
  ${SCAN_PATH}

STATUS=`echo $?`

if [ $STATUS -eq 0 ]
then
  logInfoMessage "Congratulations Semgrep scan succeeded!!!"
  generateOutput ${ACTIVITY_SUB_TASK_CODE} true "Congratulations Semgrep scan succeeded!!!"
elif [ $VALIDATION_FAILURE_ACTION == "FAILURE" ]
  then
    logErrorMessage "Please check Semgrep scan failed!!!"
    generateOutput ${ACTIVITY_SUB_TASK_CODE} false "Please check Semgrep scan failed!!!"
    exit 1
  else
    logWarningMessage "Please check Semgrep scan failed!!!"
    generateOutput ${ACTIVITY_SUB_TASK_CODE} true "Please check Semgrep scan failed!!!"
fi