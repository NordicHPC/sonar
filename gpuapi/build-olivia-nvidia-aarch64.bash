#!/usr/bin/env bash
#
# See Makefile for information.

host=$(hostname)
if [[ ! $host =~ ^gpu-1-[0-9]+$ ]]; then
    echo "Wrong host: $host (expected gpu-1-<number>)"
    exit 1
fi

arch=$(uname -m)
if [[ $arch != aarch64 ]]; then
    echo "Wrong architecture: $arch (expected aarch64)"
    exit 1
fi

module load NRIS/GPU
module load CUDA/13.3.0
module load GCC/15.2.0
module list

make libsonar-nvidia.a
mkdir -p aarch64
mv libsonar-nvidia.a aarch64
