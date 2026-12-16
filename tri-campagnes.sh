#!/bin/bash
#Création du répertoire et de la date
DATE=$( date "+%Y%m%d" -d "-2 days" )
mkdir -p /home/ftptest/$DATE/{PAP,CORNER,DISTRIB}

#Declaration du fichier soucrce & cible
#SOURCEDOSSIER=/home/ftptest/test1/
SOURCEFICHIER=/home/engie.txt
SOURCEMP3=/home/vicidial/MP3/
CIBLE1=/home/ftptest/$Date/PAP
CIBLE2=/home/ftptest/$DATE/CORNER
CIBLE3=/home/ftptest/$DATE/DISTRIB

#Declaration de la variable audio
#MP3="-all.mp3"

echo $CIBLE1
wait 20

#Recherche du fichier audio dans le fichier engie
#find $SOURCE -type f -name "$AUDIO1" -exec cp  {} $CIBLE1 \;

for line in $(cat $SOURCEFICHIER)
# echo $CIBLE1 | xargs -r cp $line
do
 List=$(echo $SOURCEMP3$line)
 ls $List
 ls $CIBLE1
done