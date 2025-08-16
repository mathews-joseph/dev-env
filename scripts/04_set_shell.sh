#!/bin/sh

# vim: set sts=4 sw=4 et:

echo "$(which fish)" | sudo tee -a /etc/shells

chsh -s $(which fish)
