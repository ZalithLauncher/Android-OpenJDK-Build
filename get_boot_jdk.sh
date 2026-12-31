#!/bin/bash
set -e
. set_devkit_path.sh

# Get Temurin 11：同时充当 boot JDK（javac）与外部 build JDK（--with-build-jdk）
# 旧方案用 2018 年的 JDK 10.0.2，其 javac 在新环境上会偶发内部编译错误
wget "https://api.adoptium.net/v3/binary/latest/11/ga/linux/x64/jdk/hotspot/normal/eclipse" -O temurin11.tar.gz
tar xf temurin11.tar.gz
