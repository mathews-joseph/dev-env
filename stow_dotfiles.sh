#!/bin/sh

# vim: set sts=4 sw=4 et:

stow \
    --restow \
    --verbose=1 \
    --target $HOME \
    dotfiles
