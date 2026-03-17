#/bin/bash

# 构建基础版本
docker build -t 10.7.1.22:5000/act-runner:basic --target basic . 
docker push 10.7.1.22:5000/act-runner:basic

# 构建 Docker 版本
docker build -t 10.7.1.22:5000/act-runner:docker --target docker .
docker push 10.7.1.22:5000/act-runner:docker

# 构建 Claude 版本
docker build -t 10.7.1.22:5000/act-runner:claude --target claude .
docker push 10.7.1.22:5000/act-runner:claude