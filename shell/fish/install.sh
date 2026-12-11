#!/bin/bash

cd ..
fish_conf_file=~/.config/fish/config.fish
fish_conf_d=~/.config/fish/conf.d
fish_functions=~/.config/fish/functions

rm -f $fish_conf_file
rm -rf $fish_conf_d
rm -rf $fish_functions

mkdir -p ~/.config/fish
ln -sfn $(pwd)/fish/config.fish $fish_conf_file
ln -sfn $(pwd)/fish/conf.d $fish_conf_d
ln -sfn $(pwd)/fish/functions $fish_functions
