# Mode chantier pour Excel

Un volet à droite du classeur : quatre curseurs de couleur (**Formules**, **Données**,
**Libellés**, **Mise en forme**) se déplacent sur une mini-grille et allument une case à
chaque modification du classeur, qu'elle vienne de Claude dans Excel ou de vous.

| Curseur | Réagit à |
|---|---|
| Formules (bleu) | une formule saisie ou modifiée |
| Données (vert) | des nombres, dates ou booléens |
| Libellés (ocre) | du texte |
| Mise en forme (violet) | un changement de format |

Chaque curseur va vers la case qui reflète l'adresse modifiée : la colonne est ramenée
de A à L et la ligne de 1 à 8. La légende affiche l'adresse réelle, par exemple
`Feuil1!C14`. Au bout de 6 secondes sans modification, les curseurs s'arrêtent et
affichent « Terminé ».

Le volet **lit** les modifications, mais n'écrit jamais rien dans le classeur. Le
manifeste demande l'autorisation « lecture et écriture », car Excel l'exige pour suivre
les modifications. Le code ne fait que lire. Il suit
le thème d'Office, clair ou sombre.

## Animation sur la feuille

Activée par défaut (case **Animer sur la feuille**). Quand Claude écrit un bloc de
cellules, le volet le masque aussitôt, puis des petits curseurs de couleur
(« ↖ Formules », « ↖ Données »…) glissent sur la feuille et révèlent chaque cellule à
leur arrivée.

Comment ça marche, et ce que ça implique :

- le masquage passe par le format d'affichage `;;;` ; les valeurs et formules ne sont
  jamais modifiées. Le format d'origine est remis à l'arrivée du curseur, sauf si Claude
  l'a changé entre-temps ;
- aucune cellule ne reste masquée plus de 10 secondes. À l'ouverture du volet et avec
  le bouton **Tout rétablir**, les cellules encore masquées et les curseurs restants
  (formes nommées `MC_…`) sont nettoyés ;
- les curseurs sont de vraies formes Excel, posées puis supprimées. L'animation avance
  par petits sauts ;
- évitez d'enregistrer pendant une animation. L'historique d'annulation (Ctrl+Z) peut
  être perturbé. Décochez l'option pour travailler normalement.

## Limites

- Seules les modifications sont visibles. Une lecture ou une réflexion de Claude ne fait
  rien bouger.
- Excel ne signale pas quand Claude a terminé : « Terminé » est déduit d'un silence
  de 6 secondes.
- Il faut Excel 2019, 2021 ou Microsoft 365 (ExcelApi 1.9).

## Installation sur Excel de bureau

Le fichier à ajouter est `manifest.xml`. Téléchargez-le depuis ce dépôt avec **Raw**,
puis clic droit et **Enregistrer sous**.

### Le plus simple (Microsoft 365, si l'option existe chez vous)

**Accueil → Compléments → Plus de compléments → Mes compléments → Charger mon
complément**, puis choisissez `manifest.xml`.

### Mac

1. Dans le Finder, **Aller → Aller au dossier…** puis collez :
   `~/Library/Containers/com.microsoft.Excel/Data/Documents/wef`
   Si le dossier `wef` n'existe pas, créez-le.
2. Copiez `manifest.xml` dans ce dossier.
3. Quittez puis relancez Excel. Ouvrez un classeur, puis **Insertion → Mes compléments**
   (la petite flèche) : « Mode chantier » apparaît dans la liste.

### Windows, si « Charger mon complément » n'existe pas

Ouvrez **PowerShell** (touche Windows, tapez `powershell`, puis Entrée), collez cette
ligne et appuyez sur Entrée :

```powershell
irm https://raw.githubusercontent.com/Shako73/chantier-excel/main/installer-windows.ps1 | iex
```

Elle télécharge `manifest.xml` dans `%LOCALAPPDATA%\ModeChantier` et indique son
emplacement à Office, pour votre compte Windows uniquement. Fermez complètement Excel,
puis rouvrez-le. Pour désinstaller :

```powershell
irm https://raw.githubusercontent.com/Shako73/chantier-excel/main/desinstaller-windows.ps1 | iex
```

### Windows (dossier partagé)

1. Créez un dossier, par exemple `C:\Complements`, et mettez-y `manifest.xml`.
2. Clic droit sur le dossier → **Propriétés → Partage → Partager…**, puis notez
   le chemin réseau (par exemple `\\MON-PC\Complements`).
3. Dans Excel : **Fichier → Options → Centre de gestion de la confidentialité →
   Paramètres du Centre de gestion de la confidentialité → Catalogues de compléments
   approuvés**. Collez le chemin réseau, cliquez sur **Ajouter un catalogue**,
   cochez **Afficher dans le menu**, puis faites OK.
4. Relancez Excel, puis **Insertion → Mes compléments → Dossier partagé →
   Mode chantier**.

Une fois installé, le bouton **Mode chantier** apparaît dans l'onglet **Accueil**.

## Aperçu sans Excel

Ouvrez `taskpane.html` dans un navigateur, puis cliquez sur **Simuler**.

