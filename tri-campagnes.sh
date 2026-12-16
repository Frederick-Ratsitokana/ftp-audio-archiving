#!/bin/bash
#Création du répertoire et de la date
DATE=$( date "+%Y%m%d" -d "-2 days" )
mkdir -p /home/vicidial/MP3/$DATE/{PAP,CORNER,DISTRIB}

#Declaration du fichier soucrce & cible
SOURCEFICHIER=/home/engie.txt
SOURCEMP3=/home/vicidial/MP3/
CIBLE1=/home/vicidial/MP3/$DATE/PAP
CIBLE2=/home/vicidial/MP3/$DATE/CORNER
CIBLE3=/home/vicidial/MP3/$DATE/DISTRIB

echo $CIBLE1
wait 20

#Recherche du fichier audio dans le fichier engie
for line in $(cat $SOURCEFICHIER)

do
 List=$(echo $SOURCEMP3$line)
 ls $List
 ls $CIBLE1
done
