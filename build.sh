#!/bin/bash
#source functions.sh

logInfoMessage "Starting Semgrep Scan"
logInfoMessage "Workspace: ${WORKSPACE}/${CODEBASE_DIR}"

./semGrepScanner.sh