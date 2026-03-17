# act-runner-docker

> 官方的 act_runner 镜像无法满足我，所以我构建了一些

基于 Gitea act_runner 的 Docker 镜像构建项目，提供多个版本以满足不同需求。

## 支持的版本

### basic
基础版本，包含以下工具：
- make
- git
- tini
- bash
- tzdata
- nodejs
- curl

### docker
Docker 版本，在 basic 基础上增加：
- docker-cli
- docker-compose (v2.27.0)

### claude
Claude 版本，在 basic 基础上增加：
- Claude CLI 工具

## 快速开始

### 环境变量
设置 Docker 镜像仓库地址：
```bash
export DOCKER_REGISTRY_ADDRESS=<your-registry-address>
```

### 构建和推送镜像

使用提供的脚本一键构建并推送所有版本：
```bash
./buildandpush.sh
```

或手动构建指定版本：

```bash
# 基础版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:basic --target basic .
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:basic

# Docker 版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:docker --target docker .
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:docker

# Claude 版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:claude --target claude .
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:claude
```

## 使用说明

镜像数据卷挂载到 `/data` 目录，入口点为 `/sbin/tini -- run.sh`。
