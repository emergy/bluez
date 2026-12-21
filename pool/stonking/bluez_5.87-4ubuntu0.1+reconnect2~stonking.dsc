Format: 3.0 (quilt)
Source: bluez
Binary: libbluetooth3, libbluetooth-dev, bluetooth, bluez, bluez-cups, bluez-obexd, bluez-meshd, bluez-test-tools, bluez-test-scripts, bluez-source
Architecture: linux-any all
Version: 5.87-4ubuntu0.1+reconnect2~stonking
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Uploaders: Nobuhiro Iwamatsu <iwamatsu@debian.org>
Homepage: http://www.bluez.org
Standards-Version: 4.7.4
Vcs-Browser: https://salsa.debian.org/bluetooth-team/bluez
Vcs-Git: https://salsa.debian.org/bluetooth-team/bluez.git
Testsuite: autopkgtest
Testsuite-Triggers: python3-dbus
Build-Depends: debhelper-compat (= 13), dh-sequence-installsysusers, bison, check <!nocheck>, flex, libasound2-dev, libdbus-1-dev, libdw-dev, libebook1.2-dev [!i386] <!pkg.bluez.noeds>, libell-dev, libglib2.0-dev, libical-dev, libjson-c-dev, libreadline-dev, libudev-dev, python3-docutils, python3-pygments, systemd-dev, udev
Package-List:
 bluetooth deb admin optional arch=all
 bluez deb admin optional arch=linux-any
 bluez-cups deb admin optional arch=linux-any
 bluez-meshd deb admin optional arch=linux-any
 bluez-obexd deb admin optional arch=linux-any
 bluez-source deb admin optional arch=all
 bluez-test-scripts deb admin optional arch=all profile=!nodoc,!noinsttest profile:v1=!nodoc&!noinsttest
 bluez-test-tools deb admin optional arch=linux-any
 libbluetooth-dev deb libdevel optional arch=linux-any
 libbluetooth3 deb libs optional arch=linux-any
Checksums-Sha1:
 591370aee6bb621a5c9158ec6472de9945bdaec8 3489201 bluez_5.87.orig.tar.gz
 eec2219e6fe3931e3978157e20d366917f724aa2 45672 bluez_5.87-4ubuntu0.1+reconnect2~stonking.debian.tar.xz
Checksums-Sha256:
 8e086b38e7d269781fa78fb702fe2f38bd366d107cdc4debc1674ae9381988e4 3489201 bluez_5.87.orig.tar.gz
 8af5c8e6fc0a26da9492266eff2af7533011bd5d3781a12e46bcdde5a13086d7 45672 bluez_5.87-4ubuntu0.1+reconnect2~stonking.debian.tar.xz
Files:
 a8638650939a33a21e654f9f03457adb 3489201 bluez_5.87.orig.tar.gz
 2fef05a6ab473ceb3d2327d0f7a0b3e7 45672 bluez_5.87-4ubuntu0.1+reconnect2~stonking.debian.tar.xz
Original-Maintainer: Debian Bluetooth Maintainers <team+pkg-bluetooth@tracker.debian.org>
