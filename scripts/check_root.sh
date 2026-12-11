if [ "$(id -u)" -ne 0 ]; then
        echo "Error: Aquest script requereix privilegis de superusuari."
        exit 1
else
        whoami
        pwd
        exit 0
fi

