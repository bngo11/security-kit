# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo

DESCRIPTION="A command line tool for interacting with Nitrokey devices."
HOMEPAGE="https://github.com/d-e-s-o/nitrocli"
SRC_URI="https://github.com/d-e-s-o/nitrocli/tarball/c577f9752830090566919f20ee41c37dc5220412 -> nitrocli-0.4.2-c577f97.tar.gz
https://direct.funtoo.org/20/bd/65/20bd6510574c5a0346b97c7f4839de4bdefe349a9988acaa903c5ac2776b64cd84350d1975879c5b85716efe5c612d7372e59cc442bd42aba655ce70b07d78ad -> nitrocli-0.4.2-funtoo-crates-bundle-3c8c66f26ecd68127b4590c7ae007e479d318022cfd67ce4d7e89904d31065574910eafb5e241ca99d340825b6a0fde21c3dd54f91eb61dc8ad9873393f089be.tar.gz"

LICENSE="Apache-2.0 BSD-2 CC0-1.0 GPL-3+ LGPL-3 MIT"
SLOT="0"
KEYWORDS="*"

DEPEND="
	dev-libs/hidapi
"
# We require gnupg for /usr/bin/gpg-connect-agent.
RDEPEND="
	${DEPEND}
	app-crypt/gnupg
"
BDEPEND="virtual/rust"

DOCS=( README.md CHANGELOG.md )

# Uses a plugged-in Nitrokey and runs tests on it. These tests assumes a
# pristine configuration and will modify the device's state. Not meant
# to be run as part of the installation.
RESTRICT="test"
QA_FLAGS_IGNORED="/usr/bin/nitrocli"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/d-e-s-o-nitrocli-* ${S} || die
}

src_install() {
	cargo_src_install --bin=nitrocli
	einstalldocs

	target/release/shell-complete bash > nitrocli.bash || die
	newbashcomp nitrocli.bash ${PN}

	doman "doc/nitrocli.1"
}