#!/bin/sh

# vim: set sts=4 sw=4 et:

# Set dock size
defaults write com.apple.dock tilesize -int 64
# Set dock magnification
defaults write com.apple.dock largesize -int 80

# Restart dock
killall Dock
