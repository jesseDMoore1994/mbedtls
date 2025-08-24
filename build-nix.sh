#/usr/bin/env bash

# have to use ".?" to pass the submodules argument to nix
nix build ".?submodules=1"
