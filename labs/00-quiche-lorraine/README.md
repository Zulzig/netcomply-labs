# TP 00 - Quiche lorraine (lab de test)

Ce lab sert à vérifier la chaîne **page du cours → Codespace → CLI du TP**.
La leçon complète est sur le site NetComply Academy.

## 1. Vérifier l'environnement

```bash
./labs/00-quiche-lorraine/env-check.sh
```

Le script confirme que Docker fonctionne dans le Codespace : c'est ce qui permettra
de lancer Oxidized et NetBox dans les prochains TP.

## 2. Faire le lab

Créez `labs/00-quiche-lorraine/ma-quiche.txt` avec vos ingrédients, un par ligne.

## 3. Vérifier

```bash
./labs/00-quiche-lorraine/check.sh
```

## Repartir de zéro

```bash
rm -f labs/00-quiche-lorraine/ma-quiche.txt
```
