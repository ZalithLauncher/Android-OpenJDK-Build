#!/bin/bash
set -e
. set_devkit_path.sh

# Get jdk10
wget https://download.java.net/java/GA/jdk10/10.0.2/19aef61b38124481863b1413dce1855f/13/openjdk-10.0.2_linux-x64_bin.tar.gz
tar xvf openjdk-10*.tar.gz

# Get Temurin 11 as the external build JDK (--with-build-jdk)
wget "https://api.adoptium.net/v3/binary/latest/11/ga/linux/x64/jdk/hotspot/normal/eclipse" -O temurin11.tar.gz
tar xf temurin11.tar.gz
