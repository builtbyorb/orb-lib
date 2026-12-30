pkgname=orb-pacman
pkgver=0.1.0
pkgrel=1
pkgdesc='Orb package management CLI for Arch Linux'
arch=('any')
depends=('bash' 'pacman' 'sudo')
source=('orb-pacman')
sha256sums=('390ab7b9ea5103a969556bc32f6a49dce3a28729309910ab96b81e0c33c26482')

package() {
    install -Dm755 "$srcdir/orb-pacman" "$pkgdir/usr/bin/orb-pacman"
}
