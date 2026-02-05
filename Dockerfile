# base版本已经拥有  make git tini bash git tzdata


# 用于部署的版本 直接用 /var/run/docker.sock 访问
FROM gitea/act_runner:latest AS basic
RUN apk add --no-cache  nodejs

VOLUME /data

ENTRYPOINT ["/sbin/tini","--","run.sh"]


FROM basic:latest AS docker
RUN apk add --no-cache docker-cli
RUN mkdir -p /opt/docker-compose-plugin
RUN curl -L https://github.com/docker/compose/releases/download/v2.27.0/docker-compose-linux-x86_64 \
    -o /opt/docker-compose-plugin/docker-compose 
RUN chmod +x /opt/docker-compose-plugin/docker-compose


VOLUME /data

ENTRYPOINT ["/sbin/tini","--","run.sh"]

FROM basic:latest AS claude
RUN curl -fsSL https://claude.ai/install.sh | bash

VOLUME /data

ENTRYPOINT ["/sbin/tini","--","run.sh"]
