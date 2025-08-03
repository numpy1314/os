FROM alpine:3.20

RUN sed -i 's@dl-cdn.alpinelinux.org@mirrors.cloud.tencent.com@g' /etc/apk/repositories \
    && apk --no-cache update \
    && apk --no-cache add curl

ADD send-score/send-score.sh /bin/
RUN chmod +x /bin/send-score.sh

ENTRYPOINT ["/bin/send-score.sh"]
