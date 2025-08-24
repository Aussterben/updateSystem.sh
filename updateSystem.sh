#!/bin/bash 

#Colores
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"


##############################################
#            Script By Aussterben            #
##############################################

# Recuerda dar permisos de ejecución con "chmod +x updateSystem"

# ctrl_c
ctrl_c(){
  echo -e "\n\n${redColour}[!]${endColour}${grayColour}Saliendo...${endColour}\n"
  tput cnorm; exit 1
}

if [ "$(whoami)" == "root" ]; then
    echo -e "\n${redColour}[!]${endColour}${grayColour} No ejecutes esta herramientas con permisos de administrador!${endColour}\n"; exit 1
fi

# Llama a la función "ctrl_c"
trap ctrl_c INT

# Funciones
helpPanel(){
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Uso:${endColour}"
  echo -e "\t${yellowColour}u)${endColour}${grayColour} Actualizar sistemas.${endColour}"
  echo -e "\t${yellowColour}i)${endColour}${grayColour} Información sobre la herramienta.${endColour}"
  echo -e "\t${yellowColour}h)${endColour}${grayColour} Mostrar panel de Ayuda.${endColour}\n"
}

updateSystem(){
  tput civis
  echo -e "\t\n${yellowColour}[+]${endColour}${grayColour} Actualizando sistema...${endColour}\n"
  sleep 1
  sudo apt update -y 
  echo -e "\t\n${yellowColour}[+]${endColour}${grayColour} Sistema actualizado${endColour}\n"
  sleep 1
  echo -e "\t\n${yellowColour}[+]${endColour}${grayColour} Upgradeando sistema...${endColour}\n"
  sleep 1
  sudo parrot-upgrade -y 
  echo -e "\t\n${yellowColour}[+]${endColour}${grayColour} Sistema upgradeado${endColour}\n"
  tput cnorm
}

infoParameters(){
  echo -e "\n\t${yellowColour}-u)${endColour}${grayColour} (updateSystem) Actualiza el sistema completamente y lo upgradea${endColour}"
  echo -e "\t${yellowColour}-i)${endColour}${grayColour} (infoParameters) Te da información sobre los parámetros${endColour}"
  echo -e "\t${yellowColour}-h)${endColour}${grayColour} (helpPanel) Te muestra el panel de ayuda${endColour}\n"
}

# indicadores
declare -i parameter_counter=0 

while getopts "uih" arg; do 
  case $arg in 
    u) let parameter_counter+=1;;
    i) let parameter_counter+=2;;
    h) ;;
  esac
done

if [ $parameter_counter -eq 1 ]; then
  updateSystem
elif [ $parameter_counter -eq 2 ]; then
  infoParameters
else 
  helpPanel
fi 

tput cnorm
