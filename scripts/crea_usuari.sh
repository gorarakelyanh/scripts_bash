if [[ $EUID -ne 0 ]]; then
    echo "Error: Aquest script s'ha d'executar com a root."
    exit 1
fi

if [[ $# -ne 2 ]]; then
    echo "Ús: ./crea_usuari.sh <usuari> <contrasenya>"
    exit 2
fi

if id "$1" &>/dev/null; then
    echo "L'usuari $1 ja existeix al sistema."
    exit 3
fi

useradd -m -s /bin/bash "$1"

echo "$1:$2" | chpasswd

echo "Usuari $1 creat correctament."

exit 0