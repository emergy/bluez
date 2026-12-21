Format: 3.0 (quilt)
Source: bluez
Binary: libbluetooth3, libbluetooth-dev, bluetooth, bluez, bluez-cups, bluez-obexd, bluez-meshd, bluez-hcidump, bluez-test-tools, bluez-test-scripts, bluez-source
Architecture: linux-any all
Version: 5.85-4ubuntu0.5+reconnect2~resolute
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Uploaders: Nobuhiro Iwamatsu <iwamatsu@debian.org>
Homepage: http://www.bluez.org
Standards-Version: 4.7.3
Vcs-Browser: https://salsa.debian.org/bluetooth-team/bluez
Vcs-Git: https://salsa.debian.org/bluetooth-team/bluez.git
Testsuite: autopkgtest
Testsuite-Triggers: python3-dbus
Build-Depends: debhelper-compat (= 13), dh-sequence-installsysusers, bison, check <!nocheck>, flex, libasound2-dev, libdbus-1-dev (>= 1.6), libdw-dev, libebook1.2-dev [!i386] <!pkg.bluez.noeds>, libell-dev (>= 0.39), libglib2.0-dev, libical-dev, libjson-c-dev (>= 0.13), libreadline-dev, libudev-dev, python3-docutils, python3-pygments, systemd-dev, udev
Package-List:
 bluetooth deb admin optional arch=all
 bluez deb admin optional arch=linux-any
 bluez-cups deb admin optional arch=linux-any
 bluez-hcidump deb admin optional arch=linux-any
 bluez-meshd deb admin optional arch=linux-any
 bluez-obexd deb admin optional arch=linux-any
 bluez-source deb admin optional arch=all
 bluez-test-scripts deb admin optional arch=all profile=!nodoc,!noinsttest profile:v1=!nodoc&!noinsttest
 bluez-test-tools deb admin optional arch=linux-any
 libbluetooth-dev deb libdevel optional arch=linux-any
 libbluetooth3 deb libs optional arch=linux-any
Checksums-Sha1:
 6ca5813b4bb6aa45f2ef0f55513f333f710ec87a 3307971 bluez_5.85.orig.tar.gz
 15eca3283df6191b30eb974429f65896d3181751 49412 bluez_5.85-4ubuntu0.5+reconnect2~resolute.debian.tar.xz
Checksums-Sha256:
 7516f167f6aaabff9a48eac1515638fd349ecb884d254b558481b02520e7abe8 3307971 bluez_5.85.orig.tar.gz
 267d59bb88907a54b556021b08b68594d224dc69e8571fd7c694533985f38942 49412 bluez_5.85-4ubuntu0.5+reconnect2~resolute.debian.tar.xz
Files:
 17707d43b6766e3f52bb8fefaee73929 3307971 bluez_5.85.orig.tar.gz
 8830566dac75581ab3675c20183fa8dd 49412 bluez_5.85-4ubuntu0.5+reconnect2~resolute.debian.tar.xz
Original-Maintainer: Debian Bluetooth Maintainers <team+pkg-bluetooth@tracker.debian.org>
