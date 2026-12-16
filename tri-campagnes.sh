#!/bin/bash
#Création du répertoire et de la date
DATE=$( date "+%Y%m%d" -d "-2 days" )
mkdir -p /home/srvvoip/MP3/$DATE/{CAMPAGNEX,CAMPAGNEY,CAMPAGNEZ}

#Declaration du fichier soucrce & cible
SOURCEFICHIER=/home/CAMPAGNE.txt
SOURCEMP3=/home/srvvoip/MP3/
CIBLE1=/home/srvvoip/MP3/$DATE/CAMPAGNEX
CIBLE2=/home/srvvoip/MP3/$DATE/CAMPAGNEY
CIBLE3=/home/srvvoip/MP3/$DATE/CAMPAGNEZ

echo $CIBLE1
wait 20

#Recherche du fichier audio dans le fichier CAMPAGNE
for line in $(cat $SOURCEFICHIER)

do
 List=$(echo $SOURCEMP3$line)
 ls $List
 ls $CIBLE1
done
