#!/bin/bash

# Script: admin_systeme.sh
# Description: Administration automatisée

# Créer un utilisateur
creer_utilisate0ur() {
    echo "Création de l'utilisateur: $1"
    useradd -m -s /bin/bash $1
    echo "Utilisateur $1 créé avec succès!"
}

# Gérer les permissions
gerer_permissions() {
    echo "Configuration des permissions pour: $1"
    chmod 755 $1
    chown root:root $1
    echo "Permissions configurées!"
}

# Menu principal
echo "   Administration Système"
echo "1. Créer un utilisateur"
echo "2. Gérer les permissions"
echo "3. Quitter"
read -p "Votre choix: " choix

case $choix in
    1) read -p "Nom d'utilisateur: " nom
       creer_utilisateur $nom ;;
    2) read -p "Fichier: " fichier
       gerer_permissions $fichier ;;
    3) exit 0 ;;
esac