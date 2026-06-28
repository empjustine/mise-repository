#!/bin/sh

set -ex

podman build -t deb-builder - <build-deb.Containerfile

_debbuilder() {
    podman run --rm -v "$(pwd)/debuild:/root/debbuild:Z" deb-builder "$@"
}

# Fetch the mise GPG key at build time so it is embedded in the package.
# Re-running this script will refresh the key if it is ever rotated.
_debbuilder sh -c 'curl -fSs https://mise.en.dev/gpg-key.pub \
    > mise-repository_1.0-1_all/etc/apt/keyrings/mise-archive-keyring.asc'

_debbuilder chmod 0644 mise-repository_1.0-1_all/etc/apt/keyrings/mise-archive-keyring.asc
_debbuilder chmod 0644 mise-repository_1.0-1_all/etc/apt/sources.list.d/mise.list
_debbuilder dpkg-deb --build --root-owner-group mise-repository_1.0-1_all

find . -name '*.deb'
