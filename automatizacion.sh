#!/bin/bash

while true; do
	echo "---------------Menu---------------"
	echo "1. Crear directorios masivos"
	echo "2. Crear archivos masivos"
	echo "3. Descargar archivo con wget"
	echo "4. Matar procesos de un usuario"
	echo "5. Instalar y ejecutar servidores Web"
	echo "6. Monitorear puertos"
	echo "7. Gestion de usuarios"
	echo "8. Mostrar caracteristicas del sistema"
	echo "9. Instalar navegador LYNX"
	echo "10. Desinstalar paquetes"
	echo "11. Instalar y ejecutar SSH"
	echo "0. Salir"
	echo "----------------------------------"
	read -p "Seleccione una opcion: " op

	case $op in
		1)
		read -p "Cuantos directorios quieres crear?: " n
		read -p "Nombre base: " base

		for ((i=1;i<=n;i++)); do
			mkdir "${base}_${i}"
		done

		echo "----------Directorios creados----------"
		;;

		2)
		read -p "Cuantos archivos quieres crear?: " n
		read -p "Nombre base: " base

		for ((i=1;i<=n;i++)); do
			touch "${base}_${i}.txt"
		done

		echo "----------Archivos creados----------"
		;;

		3)
		read -p "URL del archivo a descargar: " url
		read -p "Directorio destino: " ruta

		if [ -d "$ruta"  ]; then
			wget -P "$ruta" "$url"
			echo "----------Descarga completada----------"
		else
			echo "----------La ruta no existe----------"
		fi
		;;

		4)
		read -p "Usuario de los procesos: " u
		ps -u "$u"
		read -p "PID del proceso a matar: " pid
		kill "$pid"
		echo "----------Proceso terminado----------"
		;;

		5)
		sudo apt-get update -y
		sudo apt-get install apache2 -y

		echo "El servicio esta disponible!" | sudo tee /var/www/html/index.h
		sudo systemctl restart apache2
		echo "Servidor Web instalado y funcionando!"
		;;

		6)
		echo "----------Puertos----------"
		echo "1. Puerto 22"
		echo "2. Puerto 80"
		echo "3. Puerto 3306"
		echo "4. Todos los puertos"
		echo "--------------------------"
		read -p "Seleccione: " pm

		case $pm in
			1) nc -zv localhost 22 ;;
			2) nc -zv localhost 80 ;;
			3) nc -zv localhost 3306 ;;
			4) nc -zv localhost 22 80 3306 ;;
		esac
		;;

		7)
		echo "----------Usuarios----------"
		echo "1. Crear usuarios"
		echo "2. Eliminar usuarios"
		echo "----------------------------"
		read -p "Seleccione: " um

		case $um in
			1)
			read -p "Cuantos usuarios quieres crear?: " n

			for ((i=1;i<=n;i++)); do
				read -p "Nombre del usuario $i: " u
				sudo useradd "$u"
			done
			;;

			2)
			read -p "Cuantos usuarios quieres eliminar?: " n

			for ((i=1;i<=n;i++)); do
				read -p "Usuario a eliminar $i: " u
				sudo deluser "$u"
			done
			;;
		esac
		;;

		8)
		echo "---------------RAM---------------"
		free -h
		echo "---------------CPU---------------"
		lscpu | grep "Model name"
		echo "----------Tarjeta madre----------"
		sudo dmidecode -t baseboard | grep "Product\|Manufacturer"
		echo "----------ALmacenamiento----------"
		df -h
		;;

		9)
		sudo apt-get install lynx -y
		echo "----------Lynx instalado!----------"
		;;

		10)
		apt list --installed
		read -p "Paquete a eliminar: " p
		sudo apt-get remove "$p" -y
		;;

		11)
		sudo apt-get install openssh-server -y
		sudo systemctl enable ssh
		sudo systemctl start ssh
		echo "SSH instalado y ejecutandose!"
		;;

		0)
		exit 0
		;;

		*)
		echo "Escoge otra opcion!"
		;;
	esac
done
