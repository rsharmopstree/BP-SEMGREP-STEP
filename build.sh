#!/bin/bash
source ./BP-BASE-SHELL-STEPS/functions.sh
source ./BP-BASE-SHELL-STEPS/log-functions.sh

logInfoMessage "Starting Semgrep Scan"
logInfoMessage "Workspace: ${WORKSPACE}/${CODEBASE_DIR}"

./semGrepScanner.sh