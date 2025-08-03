FROM python:3.11-alpine

COPY multi-rank-log/entrypoint.sh /bin/entrypoint.sh
COPY multi-rank-log/multi_rank_log.py /bin/multi_rank_log.py

RUN chmod +x /bin/entrypoint.sh

ENTRYPOINT ["/bin/entrypoint.sh"]
