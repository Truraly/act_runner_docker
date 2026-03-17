#/bin/bash
echo "开始构建 DOCKER_REGISTRY_ADDRESS = $DOCKER_REGISTRY_ADDRESS"

# 构建基础版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:basic --target basic . 
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:basic

# 构建 Docker 版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:docker --target docker .
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:docker

# 构建 Claude 版本
docker build -t $DOCKER_REGISTRY_ADDRESS/act-runner:claude --target claude .
docker push $DOCKER_REGISTRY_ADDRESS/act-runner:claude