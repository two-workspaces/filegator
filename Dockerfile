FROM filegator/filegator:v8.1.7
USER root
RUN apk add --no-cache su-exec apache2-utils jq busybox-extras && cp /data/private/users.json.sample /seed.json
COPY --chmod=755 start.sh /start.sh
ENTRYPOINT ["/start.sh"]
