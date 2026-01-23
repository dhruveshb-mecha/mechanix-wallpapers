Name:           mechanix-wallpapers
Version:        0.1
Release:        2%{?dist}
Summary:        Mechanix Lock Screen Wallpapers
License:        MIT
URL:            https://github.com/mecha/mechanix-wallpapers
Source0:        %{name}-%{version}.tar.gz

BuildArch:      noarch

%description
A collection of wallpapers for the Mechanix lock screen.

%prep
%setup -q

%install
mkdir -p %{buildroot}/usr/share/backgrounds/lock-screen/
cp -r wallpapers/* %{buildroot}/usr/share/backgrounds/lock-screen/

%files
/usr/share/backgrounds/lock-screen/

%changelog
* Thu Jan 22 2026 Dhruveshb <[Dhruveshb@mechasystems.com]> - 0.1-1
- Wallpapers added
