pkgname=orb-pacman
pkgver=0.1.0
pkgrel=1
pkgdesc='Orb package management CLI for Arch Linux'
arch=('any')
license=('MIT')
depends=('bash' 'pacman' 'sudo')
source=('orb-pacman' 'LICENSE')
sha256sums=('390ab7b9ea5103a969556bc32f6a49dce3a28729309910ab96b81e0c33c26482'
            'bb4908d61c63b76d4cc2ce3a2a46982ea511a03003156183ae0717336ffe1976')

package() {
    install -Dm755 "$srcdir/orb-pacman" "$pkgdir/usr/bin/orb-pacman"
    install -Dm644 "$srcdir/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
