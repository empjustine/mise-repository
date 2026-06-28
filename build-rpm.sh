#!/bin/sh

set -ex

podman build -t rpm-builder - <build-rpm.Containerfile

_rpmbuilder() {
    podman run --rm -v "$(pwd)/rpmbuild:/root/rpmbuild:Z" rpm-builder "$@"
}

_rpmbuilder rpmbuild -bb SPECS/mise-repository.spec

find . -name '*.rpm'
