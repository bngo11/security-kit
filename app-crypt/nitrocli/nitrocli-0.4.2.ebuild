# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo

DESCRIPTION="A command line tool for interacting with Nitrokey devices."
HOMEPAGE="https://github.com/d-e-s-o/nitrocli"
SRC_URI="https://github.com/d-e-s-o/nitrocli/tarball/c577f9752830090566919f20ee41c37dc5220412 -> nitrocli-0.4.2-c577f97.tar.gz
https://direct.funtoo.org/de/76/6a/de766a7ee532c0bef723e7679dcd1aa4248277f7a8e8316a6a549781df278d20e4763a5ce618fd3ffff7e5293061e9e2f8fdad84dca236c30709e881add2b17b -> nitrocli-0.4.2-funtoo-crates-bundle-3cc3ad4f75f27a4a9ecbb351682ae63848924e57b92d33af828275b2cd59dad825eb282ca919979c2a3134abafdeae65e55d04855f4034d41df35b3134d3b952.tar.gz"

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