#!/bin/sh

# vim: set sts=4 sw=4 et:

OP="restow"
if [ "$#" -eq 1 ]; then
    OP="$1"
fi

# To avoid sym-linking the whole ~/.config folder, create a static file.
mkdir -p $HOME/.config

stow \
    --$OP \
    --verbose=1 \
    --target $HOME \
    static
