#!/bin/bash
source /opt/buildpiper/shell-functions/functions.sh
source /opt/buildpiper/shell-functions/log-functions.sh

logInfoMessage "Starting Semgrep Scan"
logInfoMessage "Workspace: ${WORKSPACE}/${CODEBASE_DIR}"

/home/buildpiper/semGrepScanner.sh