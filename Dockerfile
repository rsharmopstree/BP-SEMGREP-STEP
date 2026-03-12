FROM semgrep/semgrep:1.154.0-nonroot

USER root

RUN apk add --no-cache bash 
RUN apk add jq

USER semgrep

COPY build.sh .
COPY semGrepScanner.sh .
#COPY BP-BASE-SHELL-STEPS/functions.sh .
#COPY BP-BASE-SHELL-STEPS/log-functions.sh .

ENV ACTIVITY_SUB_TASK_CODE=BP-SEMGREP-TASK
ENV SLEEP_DURATION=5s
ENV VALIDATION_FAILURE_ACTION=WARNING
ENV SEMGREP_CONFIG=auto
ENV OUTPUT_FILE=semgrep-report.json

ENTRYPOINT ["./build.sh"]