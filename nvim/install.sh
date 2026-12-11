#!/bin/bash

cd ..

rm -rf ~/.local/share/nvim
rm -rf ~/.config/nvim
mkdir -p ~/.config
ln -sfn $(pwd)/nvim ~/.config/nvim
