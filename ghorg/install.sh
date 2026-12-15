#!/bin/bash

set -e

if [ "$1" != "gitlab" ] && [ "$1" != "github" ]; then
    echo "Usage: $0 <gitlab|github>"
    echo "Example: $0 github"
    exit 1
fi

cd "$(dirname "$0")"
mkdir -p ~/.config/ghorg
ln -sfn "$(pwd)/$1_conf.yaml" ~/.config/ghorg/conf.yaml

echo "Linked ~/.config/ghorg/conf.yaml -> $(pwd)/$1_conf.yaml"
