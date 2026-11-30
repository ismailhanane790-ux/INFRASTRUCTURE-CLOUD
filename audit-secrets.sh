#!/bin/bash
# Script d'audit local avant commit - Vérification de l'absence de secrets exposés

echo "🔍 Lancement de l'audit de sécurité sur les fichiers modifiés..."

# Recherche de motifs sensibles (mots de passe, clés API, tokens, clés privées)
PATTERNS="(password|passwd|secret|api_key|token|BEGIN RSA PRIVATE KEY|AWS_SECRET)"

if git diff --cached | grep -iE "$PATTERNS" > /dev/null; then
    echo "❌ ALERTE SÉCURITÉ : Un potentiel secret a été détecté dans vos fichiers indexés !"
    echo "Veuillez retirer toute donnée sensible avant de faire votre commit."
    exit 1
else
    echo "✅ Aucun secret détecté. Le code est propre pour le commit."
    exit 0
fi
