#!/bin/bash

echo "Installing the last available version of go"
mise use -g go@$(mise ls-remote go | tail -n 1)

echo "Installing the last available version of node"
mise use -g node@$(mise ls-remote node | tail -n 1)

