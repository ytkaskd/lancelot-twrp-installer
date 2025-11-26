#!/bin/bash
clear

printf "   TWRP installer for Redmi9 lancelot \n\n"
echo -e "######################################"
echo -e "# Enter your deivce in Fastboot mode #"
echo -e "# 1) Turn off your phone.            #"
echo -e "# 2) Hold down VolumeDown + Power    #"
echo -e "######################################"

printf "\n\n"

declare -a devices

echo "Select device: "

a=0
for f in $(fastboot devices | sed 's/ .*//')       #sed 's/[^[:alnum:]]/\n/g' | sed -n '/[0-9]/p') #or sed 's/ .*//'
do
	((a++))
	echo "$a: $f"
	devices[a]=$f
done
if [ $a -eq 0 ]; then  
	echo "Devices in fastboot not found"
	read 
	exit 
fi
read -p "number of device: " device_number 
read -p "Selected device: ${devices[device_number]} [y/n]: " answer
if [[ $answer == "n" ]]; then
	echo "Restart script and select again"
	exit
fi

##clear

printf "   Select TWRP img \n\n"

declare -a twrp_images
a=0
for f in $(find $pwd -iname "%~dp0twrp" -print) 
do 
	echo "$a : $f"
	twrp_images[a]=$f
	((a++))
done
read -p "number of img: " img_number 
read -p "Selected img: ${twrp_images[img_number]} [y/n]" answer
if [[ $answer == "n" ]]; then 
	exit 
fi
