#!/data/data/com.termux/files/usr/bin/sh

VERSION="1.2.0"

# 1. دعم الخيارات -v و -h
case "$1" in
    -v|--version)
        echo "tsu-next version $VERSION"
        exit 0
        ;;
    -h|--help)
        echo "Usage: tsu [options]"
        echo "Options:"
        echo "  -v, --version    Show version"
        echo "  -h, --help       Show this help message"
        exit 0
        ;;
esac

# 2. معرفة الشل الحالي (zsh أو bash أو sh)
CURRENT_SHELL="${SHELL:-$PREFIX/bin/sh}"

# 3. التشغيل المباشر بالطريقة القديمة المستقرة
exec su --mount-master -c "export PATH=$PATH:$PREFIX/bin; export LD_LIBRARY_PATH=$PREFIX/lib; export HOME=/data/data/com.termux/files/home; exec $CURRENT_SHELL -i"
