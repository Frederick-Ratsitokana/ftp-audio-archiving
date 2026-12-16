# Automatisation des enregistrements audio sur FTP

Deux scripts qui organisent automatiquement les enregistrements
d'appels déposés sur un serveur FTP.

## 1. Tri par campagne (`tri-campagnes.sh`)
Identifie les trois types de campagne dans le répertoire global
des enregistrements et déplace chaque fichier audio dans le
répertoire de sa campagne.

## 2. Archivage mensuel (`archivage-mensuel.sh`)
Chaque 1er du mois, déplace les fichiers audio du mois précédent
dans un répertoire nommé d'après ce mois.

## Utilisation
[comment les lancer : tâche planifiée, cron, Planificateur de tâches…]

## Configuration
Les chemins et identifiants sont à définir dans les variables
en haut de chaque script.

Conçus, écrits et mis en production par Frédérick RATSITOKANA.