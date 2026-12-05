# NetComply Labs

Environnements de TP NetComply, lancés dans GitHub Codespaces depuis le site du cours.

## Structure

```
.devcontainer/tp-NN/devcontainer.json   environnement d'un TP (un par TP)
labs/NN-nom/                            fichiers, consignes et scripts de vérification du TP
```

## Lancer un TP

Depuis la page du TP sur le site, bouton « Lancer le lab ». Le lien a la forme :

```
https://codespaces.new/Zulzig/netcomply-labs?quickstart=1&devcontainer_path=.devcontainer%2Ftp-00%2Fdevcontainer.json
```

`quickstart=1` propose de reprendre son Codespace existant plutôt que d'en créer un nouveau.

## Ajouter un TP

1. Créer `.devcontainer/tp-NN/devcontainer.json` et `labs/NN-nom/`.
2. Dans le site du cours, ajouter `lab: tp-NN` dans le frontmatter du TP.

## Coût

Chaque étudiant utilise le quota Codespaces gratuit de son propre compte GitHub
(machine à 2 cœurs par défaut). Les Codespaces s'arrêtent automatiquement après une période d'inactivité.
