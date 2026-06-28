Name:           mise-repository
Version:        1.0
Release:        1%{?dist}
Summary:        DNF repository configuration for mise
License:        MIT
Source0:        mise-repository.repo

BuildArch:      noarch

%description
Installs the DNF/COPR repository configuration for mise,
a polyglot tool version manager (https://mise.jdx.dev).

The repository is sourced from the jdxcode/mise COPR project.
DNF resolves %%{releasever} and %%{basearch} at install time,
so this package covers Fedora 41+, CentOS Stream 9+, and RHEL 10+.

After installing this package, run: dnf install mise

%install
install -Dm644 %{SOURCE0} \
    %{buildroot}%{_sysconfdir}/yum.repos.d/_copr:copr.fedorainfracloud.org:jdxcode:mise.repo

%files
%{_sysconfdir}/yum.repos.d/_copr:copr.fedorainfracloud.org:jdxcode:mise.repo

%changelog
* Wed May 27 2026 Unknown <unknown@example.com> - 1.0-1
- Initial package
