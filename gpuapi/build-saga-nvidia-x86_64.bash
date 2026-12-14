#!/usr/bin/env bash
#
# See Makefile for information.

# Build on the `accel` partition on Saga because GCC will crash because of
# the different CPU on those nodes.
host=$(hostname -f)
if [[ ! $host =~ ^c7-[1-8]\.saga$ ]]; then
    echo "Wrong host: $host"
    exit 1
fi

# Build against the newest available CUDA and GCC for best API coverage.
module reset
module load CUDA/13.3.0
module load GCC/15.2.0

make libsonar-nvidia.a
mkdir -p x86_64
mv libsonar-nvidia.a x86_64
