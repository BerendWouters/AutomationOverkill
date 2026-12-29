#!/bin/bash

# Script to prune Docker images
echo "Pruning Docker images..."
docker image prune -a -f
echo "Docker image pruning completed."
