# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo

DESCRIPTION="A command line tool for interacting with Nitrokey devices."
HOMEPAGE="https://github.com/d-e-s-o/nitrocli"
SRC_URI="https://github.com/d-e-s-o/nitrocli/tarball/c577f9752830090566919f20ee41c37dc5220412 -> nitrocli-0.4.2-c577f97.tar.gz
https://direct.funtoo.org/bd/b5/e1/bdb5e13f04abd0207b42b25109bb8d04a27dddb035914e69a7ae5a768758cf1077ab76418cab77dd31250801f2e66ce40baf074678498d90746cea1fc7bf4ee5 -> nitrocli-0.4.2-funtoo-crates-bundle-7f5c0d035c2efbea0497d177c41589ffc3cefb97cf4b52d9d19b0537cc9de4113a2910d5c859e1bef84ef00e21bc163599d02c2a8ddfcc8b8e1d682994fd6d80.tar.gz"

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