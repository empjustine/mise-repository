FROM registry.fedoraproject.org/fedora:43

RUN dnf install -y rpm-build rpmdevtools && dnf clean all && rpmdev-setuptree

WORKDIR /root/rpmbuild
