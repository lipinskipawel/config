#!/bin/bash

set -e

mkdir -p ~/.config/ghorg
ln -sfn $(pwd)/conf.yaml ~/.config/ghorg/conf.yaml
