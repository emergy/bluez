Format: 3.0 (quilt)
Source: bluez
Binary: libbluetooth3, libbluetooth-dev, bluetooth, bluez, bluez-cups, bluez-obexd, bluez-meshd, bluez-test-tools, bluez-test-scripts, bluez-source
Architecture: linux-any all
Version: 5.88-1+b1+reconnect2+deb14
Maintainer: Debian Bluetooth Maintainers <team+pkg-bluetooth@tracker.debian.org>
Uploaders: Nobuhiro Iwamatsu <iwamatsu@debian.org>
Homepage: https://bluez.github.io/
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
 84c8bbad2dd312c7e4910c8b3da166d6e6c2a528 3733004 bluez_5.88.orig.tar.gz
 ed9588c46d87c780e63957a713cda0ec6f22d20e 42584 bluez_5.88-1+b1+reconnect2+deb14.debian.tar.xz
Checksums-Sha256:
 2babca2cd0d36368da22f76512c0ce0d8409471b0f518f5f95e2709992b5329e 3733004 bluez_5.88.orig.tar.gz
 81071f484f64609cfd88a1155c6b3edcc852c374fcb4e699aad97ec42f08cd24 42584 bluez_5.88-1+b1+reconnect2+deb14.debian.tar.xz
Files:
 0ab110041f0be38bbe861111590b6f39 3733004 bluez_5.88.orig.tar.gz
 56f3bf990b680e7c7f4338e3178630b8 42584 bluez_5.88-1+b1+reconnect2+deb14.debian.tar.xz
