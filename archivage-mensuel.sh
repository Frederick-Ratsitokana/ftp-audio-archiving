#!/bin/bash
#Création du répertoire
MYDATE=$(date "+%Y%m" -d "-30 days")
REPSOURCE=/home/vicidial/MP3/ #declaration du variable rep qui est le repertoire creer
REPCIBLE=/home/vicidial/MP3/$MYDATE #declaration du variable rep qui est le repertoire creer
REC1=*_$MYDATE*.mp3 #declaration du variable rec qui est la condition du fichier a rechercher
REC2=$MYDATE*.mp3 #declaration du variable rec qui est la condition du fichier a rechercher
DEBUG=1

if [ $DEBUG -eq 1 ]
then
        echo $MYDATE
        echo $REPSOURCE
        echo $REPCIBLE
        echo $REC1
        echo $REC2
        echo find $REPSOURCE -type f -name "$REC1" -exec mv {} $REPCIBLE \; #lancement de la recherche et deplacement des resultats vers le variable REP
        echo find $REPSOURCE -type f -name "$REC2" -exec mv {} $REPCIBLE \; #lancement de la recherche et deplacement des resultats vers le variable REP
fi

if [ -d  $REPCIBLE ] ; then
        echo $REPCIBLE exite
else
        mkdir /home/vicidial/MP3/$MYDATE
fi

echo repsource $REPSOURCE
echo rec2 $REC2
#Recherche des fichiers et deplacement des fichiers trouves
find $REPSOURCE -type f -name "$REC1" -exec mv {} $REPCIBLE \; #lancement de la recherche et deplacement des resultats vers le variable REP
find $REPSOURCE -type f -name "$REC2" -exec mv {} $REPCIBLE \; #lancement de la recherche et deplacement des resultats vers le variable REP
