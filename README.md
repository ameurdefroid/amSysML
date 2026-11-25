# amSysML — Diagrammes d'états-transitions SysML en LaTeX / SysML state machine diagrams in LaTeX

## Description

### English
`amSysML` is a collection of TikZ-based LaTeX modules to draw **SysML diagrams** directly in your documents. Currently only the `stm` module (`amSysML_STM`) is implemented — **state machine diagrams**: states with `entry/do/exit` compartments, `event [guard] / action` transition labels, pseudo-states (initial, final, junction, choice, fork/join, history, entry/exit points, terminate), composite and orthogonal states, and annotation post-its. The architecture is meant to host other diagram types over time (`bdd`, `ibd`, `req`, `uc`...). Everything is coded — placement is explicit and reproducible.

### Français
`amSysML` est une collection de modules LaTeX basés sur TikZ pour tracer des **diagrammes SysML** directement dans vos documents. Seul le module `stm` (`amSysML_STM`) est implémenté à ce jour — **diagrammes d'états-transitions** : états à compartiments `entry/do/exit`, labels de transition `event [guard] / action`, pseudo-états (initial, final, jonction, choix, fork/join, historiques, points d'entrée/sortie, terminate), états composites et orthogonaux, et post-its d'annotation. L'architecture est prévue pour accueillir d'autres types de diagrammes (`bdd`, `ibd`, `req`, `uc`...). Tout est codé — le placement est explicite et reproductible.

## Quick Gallery
> [!TIP]
> Cliquez sur une image pour la voir en pleine résolution. Cliquez sur le lien pour voir le code source.

- [Sécurité alimentation chaudière](./examples/secu-alim.tex) — cartouche SysML `stm [modèle] nom`

[<img src="./examples/secu-alim-1.png" height="260"/>](./examples/secu-alim-1.png)

- [Distributeur de boisson](./examples/distributeur-boisson.tex) — régions orthogonales + fork/join

[<img src="./examples/distributeur-boisson-1.png" height="260"/>](./examples/distributeur-boisson-1.png)

- [Alimentation en bois](./examples/alim-bois.tex) — transitions orthogonales avec détour

[<img src="./examples/alim-bois-1.png" height="260"/>](./examples/alim-bois-1.png)

- [Radio](./examples/radio.tex) — état composite avec nœuds `trans-*` dans le fit

[<img src="./examples/radio-1.png" height="260"/>](./examples/radio-1.png)

- [Synthèse annotée](./examples/synthese.tex) — post-its reliés aux nœuds de transition

[<img src="./examples/synthese-1.png" height="300"/>](./examples/synthese-1.png)

- [Pseudo-états](./examples/pseudo-etats.tex) — catalogue complet des pseudo-états

[<img src="./examples/pseudo-etats-1.png" height="300"/>](./examples/pseudo-etats-1.png)

- [Barrage du Mont-Saint-Michel](./examples/barrage-msm.tex) — cas réel : deux colonnes, choix, gardes, retour détourné

[<img src="./examples/barrage-msm-1.png" height="300"/>](./examples/barrage-msm-1.png)

- et d'autres dans le dossier [examples](./examples/).

## Installation / Installation

### English
Copy `amSysML.sty` and `amSysML_STM.sty` into your local texmf tree (e.g. `<texmf>/tex/latex/amPackage/`) and refresh the file name database, or simply put them next to your `.tex` file. Then:

```latex
\usepackage{amSysML}

\begin{amSTM}[Machine à État][nom du diagramme]
  \source[at={(0,0)}]{init}
  \etat[below=1cm of init]{run}{Exécution}[do=run()]
  \puits[below=2cm of run]{fin}
  \transition{init.south}{run.north}[]
  \transition{run.south}{fin.north}[event={when(done)}]
\end{amSTM}
```

### Français
Copier `amSysML.sty` et `amSysML_STM.sty` dans votre arborescence texmf (par exemple `<texmf>/tex/latex/amPackage/`) puis rafraîchir la base des noms de fichiers — ou simplement les placer à côté de votre `.tex`. Dépendances : `tikz`, `xparse`, `etoolbox`, `siunitx`.

## Documentation

### English
Each module has its own documentation — for the `stm` module, see [stm_english.pdf](./documentation/stm_english.pdf): full command reference, `/stm` key dictionary, methodology, and a gallery of compilable examples.

### Français
Chaque module dispose de sa propre documentation — pour le module `stm`, voir [stm.pdf](./documentation/stm.pdf) : référence complète des commandes, dictionnaire des clés `/stm`, méthodologie et galerie d'exemples compilables.

## Tests

### English
Feature tests live in [tests](./tests/) — run `run-tests.bat` (Windows) to compile every test file and check for regressions.

### Français
Les tests par fonctionnalité sont dans [tests](./tests/) — lancer `run-tests.bat` (Windows) pour compiler chaque fichier et vérifier l'absence de régressions.

## License / Licence

### English
Distributed under the LaTeX Project Public License (LPPL) v1.3c. See LICENSE for more information.

### Français
Distribué sous la licence LaTeX Project Public License (LPPL) v1.3c. Voir LICENSE pour plus d'informations.
