#!/bin/bash

# ========================================================
# Generador y Auditor de Contraseñas
# Descripción: Genera claves seguras o audita su fortaleza.
# ========================================================

# Colores para la terminal
VERDE="\e[32m"
ROJO="\e[31m"
AMARILLO="\e[33m"
AZUL="\e[34m"
FIN="\e[0m"

mostrar_menu() {
    echo -e "${AZUL}=================================================${FIN}"
    echo -e "${AZUL}       HERRAMIENTA DE CONTRASEÑAS (ASIR)         ${FIN}"
    echo -e "${AZUL}=================================================${FIN}"
    echo -e "1. Generar contraseña segura"
    echo -e "2. Auditar fortaleza de una contraseña"
    echo -e "3. Salir"
    echo -e "${AZUL}=================================================${FIN}"
    read -p "Selecciona una opción [1-3]: " opcion
}

generar_password() {
    read -p "Introduce la longitud deseada (mínimo 12 recomendado): " longitud
    
    # Comprobar que sea un número válido
    if ! [[ "$longitud" =~ ^[0-9]+$ ]] || [ "$longitud" -lt 6 ]; then
        echo -e "${ROJO}[!] Por favor, introduce un número válido mayor o igual a 6.${FIN}"
        return
    fi

    # Generar contraseña usando /dev/urandom y filtrando caracteres alfanuméricos y especiales
    password=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+' < /dev/urandom | head -c "$longitud")
    
    echo -e "\n${VERDE}[+] Contraseña generada con éxito:${FIN}"
    echo -e "${AMARILLO}-------------------------------------------------${FIN}"
    echo -e "  ${AZUL}$password${FIN}"
    echo -e "${AMARILLO}-------------------------------------------------${FIN}\n"
}

auditar_password() {
    read -sp "Introduce la contraseña que deseas auditar: " pass
    echo ""
    
    puntuacion=0
    
    # Comprobar longitud (mínimo 12 caracteres)
    if [ ${#pass} -ge 12 ]; then
        ((puntuacion++))
    else
        echo -e "${ROJO}[-] Longitud baja (se recomiendan al menos 12 caracteres).${FIN}"
    fi

    # Comprobar letras minúsculas
    if [[ "$pass" =~ [a-z] ]]; then
        ((puntuacion++))
    else
        echo -e "${ROJO}[-] Le faltan letras minúsculas.${FIN}"
    fi

    # Comprobar letras mayúsculas
    if [[ "$pass" =~ [A-Z] ]]; then
        ((puntuacion++))
    else
        echo -e "${ROJO}[-] Le faltan letras mayúsculas.${FIN}"
    fi

    # Comprobar números
    if [[ "$pass" =~ [0-9] ]]; then
        ((puntuacion++))
    else
        echo -e "${ROJO}[-] Le faltan números.${FIN}"
    fi

    # Comprobar caracteres especiales
    if [[ "$pass" =~ [\!\@\#\$\%\^\&\*\(\)\_\+\-\=\[\]\{\}\|;:,.<>/?] ]]; then
        ((puntuacion++))
    else
        echo -e "${ROJO}[-] Le faltan caracteres especiales (!@#$, etc.).${FIN}"
    fi

    echo -e "\n--- RESULTADO DE LA AUDITORÍA ---"
    if [ "$puntuacion" -eq 5 ]; then
        echo -e "${VERDE}Fortaleza: MUY FUERTE (5/5 criterios cumplidos).${FIN}\n"
    elif [ "$puntuacion" -ge 3 ]; then
        echo -e "${AMARILLO}Fortaleza: MEDIA ($puntuacion/5 criterios cumplidos). Se puede mejorar.${FIN}\n"
    else
        echo -e "${ROJO}Fortaleza: DÉBIL ($puntuacion/5 criterios cumplidos). Vulnerable a ataques.${FIN}\n"
    fi
}

# Bucle principal del script
while true; do
    mostrar_menu
    case $opcion in
        1)
            generar_password
            ;;
        2)
            auditar_password
            ;;
        3)
            echo -e "${VERDE}¡Saliendo de la herramienta. Hasta pronto!${FIN}"
            exit 0
            ;;
        *)
            echo -e "${ROJO}[!] Opción no válida. Inténtalo de nuevo.${FIN}\n"
            ;;
    end
    read -p "Pulsa [Enter] para continuar..."
    clear
done
