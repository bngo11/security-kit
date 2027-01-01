# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo

DESCRIPTION="A command line tool for interacting with Nitrokey devices."
HOMEPAGE="https://github.com/d-e-s-o/nitrocli"
SRC_URI="https://github.com/d-e-s-o/nitrocli/tarball/c577f9752830090566919f20ee41c37dc5220412 -> nitrocli-0.4.2-c577f97.tar.gz
https://direct.funtoo.org/15/99/4b/15994b897a562d46c4c1337cefbcc36bb03fdd1505043bfe73c7ed21b36fd6e55f0404e1f23a35c11f86e061457711d160a94d006d827471e2727d7a55a61c03 -> nitrocli-0.4.2-funtoo-crates-bundle-da84eecc059ed5fecff4060472d2def8f6f79244ebec5bedacbc05fb13a9fe44d4d329c8331372c9a2b98a6210e46d8ff449f3c876f4db629f499b77d13bf168.tar.gz"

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