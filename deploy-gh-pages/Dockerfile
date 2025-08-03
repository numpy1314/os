FROM alpine:3.20

RUN sed -i 's@dl-cdn.alpinelinux.org@mirrors.cloud.tencent.com@g' /etc/apk/repositories \
    && apk --no-cache update \
    && apk --no-cache add jq bash git

ADD deploy-gh-pages/deploy-gh-pages.sh /bin/
RUN chmod +x /bin/deploy-gh-pages.sh

ENTRYPOINT ["/bin/deploy-gh-pages.sh"]
