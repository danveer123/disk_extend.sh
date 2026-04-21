#!/bin/bash
echo -e "Available Disk\n"
lsblk
echo  -e "\n"
read -p "Please enter you disk name:  " raw_disk

if [[ -z $raw_disk ]];
then 
	echo "No disk"
	exit 1
else
	sudo pvcreate /dev/$raw_disk
	echo -e "Please select VG\n"
        sudo vgs
read -p "Please enter your VG : " vg
         sudo  vgextend $vg /dev/$raw_disk
         echo "Please select partation for extend"
	 df -Th
read -p "Please enter the partation name: " lv
         sudo lvextend -r -l +100%FREE /dev/mapper/$lv
         
	 echo -e "Partation has been extended sucessfully"

fi
