# syntax=docker/dockerfile:1.4
# base版本已经拥有  make git tini bash git tzdata
# ------------------------
# 基础版本
# ------------------------
FROM gitea/act_runner:latest AS basic

RUN apk add --no-cache make git tini bash tzdata nodejs curl 

VOLUME /data
ENTRYPOINT ["/sbin/tini","--","run.sh"]

# ------------------------
# Docker 版本
# ------------------------
FROM basic AS docker

RUN apk add --no-cache docker-cli \
    && mkdir -p /opt/docker-compose-plugin \
    && curl -L https://github.com/docker/compose/releases/download/v2.27.0/docker-compose-linux-x86_64 \
        -o /opt/docker-compose-plugin/docker-compose \
    && chmod +x /opt/docker-compose-plugin/docker-compose

# ------------------------
# Claude 版本
# ------------------------
FROM basic AS claude

RUN curl -fsSL https://claude.ai/install.sh | bash


# # 构建基础版本
# docker build -t 10.7.1.22:5000/act-runner:basic --target basic . 
# docker push 10.7.1.22:5000/act-runner:basic

# # 构建 Docker 版本
# docker build -t 10.7.1.22:5000/act-runner:docker --target docker .
# docker push 10.7.1.22:5000/act-runner:docker

# # 构建 Claude 版本
# docker build -t 10.7.1.22:5000/act-runner:claude --target claude .
# docker push 10.7.1.22:5000/act-runner:claude