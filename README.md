# amSysML — Diagrammes SysML en LaTeX / SysML diagrams in LaTeX

![version](https://img.shields.io/badge/version-0.2.0-blue)
![license](https://img.shields.io/badge/license-LPPL%201.3c-green)
![LaTeX](https://img.shields.io/badge/LaTeX-TikZ-orange)
![modules](https://img.shields.io/badge/modules-stm%20%7C%20uc%20%7C%20ibd-lightgrey)
[![download](https://img.shields.io/badge/download-.sty%20v0.2.0-success)](https://github.com/ameurdefroid/amSysML/archive/refs/tags/v0.2.0.zip)

*TikZ-based LaTeX modules to draw **SysML diagrams** directly in your documents — explicit, coded, reproducible placement.*

*Des modules LaTeX basés sur TikZ pour tracer des **diagrammes SysML** directement dans vos documents — placement explicite, codé, reproductible.*

## Table of contents / Sommaire

- [Description](#description)
- [Features / Fonctionnalités](#features--fonctionnalités)
- [Gallery / Galerie](#gallery--galerie)
- [Technologies](#technologies)
- [Installation](#installation)
- [Usage / Utilisation](#usage--utilisation)
- [Documentation](#documentation)
- [Tests](#tests)
- [Roadmap](#roadmap)
- [License / Licence](#license--licence)

## Description

### English
`amSysML` is a collection of TikZ-based LaTeX modules for drawing **SysML diagrams**. Three modules are implemented: `stm` (state machine diagrams), `uc` (use case diagrams) and `ibd` (internal block diagrams). The architecture is designed to host more diagram types over time (`bdd`, `req`...). Everything is coded — placement is explicit and reproducible.

### Français
`amSysML` est une collection de modules LaTeX basés sur TikZ pour tracer des **diagrammes SysML**. Trois modules sont implémentés : `stm` (diagrammes d'états-transitions), `uc` (diagrammes de cas d'utilisation) et `ibd` (diagrammes de blocs internes). L'architecture est prévue pour accueillir d'autres types de diagrammes (`bdd`, `req`...). Tout est codé — le placement est explicite et reproductible.

## Features / Fonctionnalités

### Module `stm` — state machine diagrams / états-transitions

- États à compartiments `entry/do/exit` (`\etat`)
- Transitions `event [guard] / action` : `straight`, `curve`, `orthogonal`, `angle`, `loop`, `postit` (+ `mirror`, `detour`, `orthstart`...)
- Pseudo-états : initial, final, jonction, choix, fork/join, historiques, points d'entrée/sortie, terminate
- États composites (`\composite`) et orthogonaux (`\etatOrtho`)
- Post-its d'annotation, nœuds de transition auto-nommés `trans-<src>-<dst>`

### Module `uc` — use case diagrams / cas d'utilisation

- Acteurs : `bonhomme` (défaut), `cube` 3D, `boite` («actor») — nom sous la figure (`\acteur`)
- Ellipses de cas (`\cusage`) : `ucwidth`/`ucheight`, compartiment `ucxpoint` («extension points»)
- Frontière système (`\systeme`) : fit sur liste de nœuds, titre réservé
- Relations (`\rel`) : `assoc`, `include`, «extend», `generalise` — droites ou orthogonales (`ortho=h|v`), `mirror`, `labelpos`
- Labels de relation nommés `rel-<a>-<b>` : incluables dans le fit de la frontière
- Cartouches normalisés `stm [modèle] nom` / `uc [modèle] nom`

### Module `ibd` — internal block diagrams / blocs internes

- Blocs/parts (`\bloc`) : `nom : Type`, `ref` (pointillés), `ombre`, `titre` (bande-titre), `ibdwidth`/`ibdheight`
- Conteneurs (`fitlist`) : parts englobées, frontière sur le calque arrière, imbrication possible
- Ports (`\port`) : carrés à cheval sur un bord (`sur=`), `dir=in|out|inout`, ports du cadre (`sur=frame.*`) créés en fin de diagramme, label auto en diagonale
- Connecteurs (`\connect`) : droit ou orthogonal (`ortho=h|v`), item flows (`flow=`, triangle noir orienté), `flowtri` (triangle nu), `flowdir`, `flowpos`, multiplicités `multa`/`multb`, `mirror`, `labelpos`
- Points de dérivation (`\joint`), notes à coin replié (`\ibdnote` + `link=` pointillé)
- Labels de connecteur nommés `conn-<a>-<b>` ; labels de port réglables (`labelpos`, `labelsep`, `labelopts`)

## Gallery / Galerie

> [!TIP]
> Cliquez sur une image pour la voir en pleine résolution. Cliquez sur le lien pour voir le code source.
> Chaque module a sa galerie dans `modules/<module>/examples/`.

### `stm` — états-transitions

- [Sécurité alimentation chaudière](./modules/stm/examples/secu-alim.tex) — cartouche SysML `stm [modèle] nom`

[<img src="./modules/stm/examples/secu-alim-1.png" height="260"/>](./modules/stm/examples/secu-alim-1.png)

- [Distributeur de boisson](./modules/stm/examples/distributeur-boisson.tex) — régions orthogonales + fork/join

[<img src="./modules/stm/examples/distributeur-boisson-1.png" height="260"/>](./modules/stm/examples/distributeur-boisson-1.png)

- [Alimentation en bois](./modules/stm/examples/alim-bois.tex) — transitions orthogonales avec détour

[<img src="./modules/stm/examples/alim-bois-1.png" height="260"/>](./modules/stm/examples/alim-bois-1.png)

- [Radio](./modules/stm/examples/radio.tex) — état composite avec nœuds `trans-*` dans le fit

[<img src="./modules/stm/examples/radio-1.png" height="260"/>](./modules/stm/examples/radio-1.png)

- [Synthèse annotée](./modules/stm/examples/synthese.tex) — post-its reliés aux nœuds de transition

[<img src="./modules/stm/examples/synthese-1.png" height="300"/>](./modules/stm/examples/synthese-1.png)

- [Pseudo-états](./modules/stm/examples/pseudo-etats.tex) — catalogue complet des pseudo-états

[<img src="./modules/stm/examples/pseudo-etats-1.png" height="300"/>](./modules/stm/examples/pseudo-etats-1.png)

- [Barrage du Mont-Saint-Michel](./modules/stm/examples/barrage-msm.tex) — cas réel : deux colonnes, choix, gardes, retour détourné

[<img src="./modules/stm/examples/barrage-msm-1.png" height="300"/>](./modules/stm/examples/barrage-msm-1.png)

- → tous les exemples : [modules/stm/examples/](./modules/stm/examples/)

### `uc` — cas d'utilisation

- [Notation UC](./modules/uc/examples/uc-notation.tex) — les 3 formes d'acteur + «include»/«extend»/généralisation

[<img src="./modules/uc/examples/uc-notation-1.png" height="260"/>](./modules/uc/examples/uc-notation-1.png)

- [DAB](./modules/uc/examples/uc-dab.tex) — distributeur : include chaînés, extend, généralisation

[<img src="./modules/uc/examples/uc-dab-1.png" height="260"/>](./modules/uc/examples/uc-dab-1.png)

- [DCS](./modules/uc/examples/uc-dcs.tex) — réseau de froid : compartiment «extension points», acteurs secondaires

[<img src="./modules/uc/examples/uc-dcs-1.png" height="280"/>](./modules/uc/examples/uc-dcs-1.png)

- → tous les exemples : [modules/uc/examples/](./modules/uc/examples/)

### `ibd` — blocs internes

- [Anti-Lock Controller](./modules/ibd/examples/ibd-antilock.tex) — port du cadre, `\joint`, item flow

[<img src="./modules/ibd/examples/ibd-antilock-1.png" height="200"/>](./modules/ibd/examples/ibd-antilock-1.png)

- [Poste de mise en carton](./modules/ibd/examples/ibd-pmc.tex) — ombres, ports bidirectionnels, note liée

[<img src="./modules/ibd/examples/ibd-pmc-1.png" height="280"/>](./modules/ibd/examples/ibd-pmc-1.png)

- [Radio-Réveil](./modules/ibd/examples/ibd-radio.tex) — conteneur, traversées multi-bords

[<img src="./modules/ibd/examples/ibd-radio-1.png" height="260"/>](./modules/ibd/examples/ibd-radio-1.png)

- [Système à événements discrets](./modules/ibd/examples/ibd-sed.tex) — embranchements, boucle X1/X2/Xj, notes internes

[<img src="./modules/ibd/examples/ibd-sed-1.png" height="280"/>](./modules/ibd/examples/ibd-sed-1.png)

- [Slider](./modules/ibd/examples/ibd-slider.tex) — conteneurs imbriqués, traversées à 3 frontières

[<img src="./modules/ibd/examples/ibd-slider-1.png" height="150"/>](./modules/ibd/examples/ibd-slider-1.png)

- [Chaudière à bois](./modules/ibd/examples/ibd-chaudiere.tex) — gros conteneur `[System]`, 5 sous-systèmes

[<img src="./modules/ibd/examples/ibd-chaudiere-1.png" height="280"/>](./modules/ibd/examples/ibd-chaudiere-1.png)

- → tous les exemples : [modules/ibd/examples/](./modules/ibd/examples/)

## Technologies

- LaTeX + **TikZ** (bibliothèques `positioning`, `calc`, `arrows.meta`, `shapes.geometric`, `shapes.multipart`, `fit`, `backgrounds`)
- `xparse`, `etoolbox`, `siunitx`
- Distribution testée : MiKTeX (Windows)

## Installation

[![download](https://img.shields.io/badge/download-.sty%20v0.2.0-success)](https://github.com/ameurdefroid/amSysML/archive/refs/tags/v0.2.0.zip)

Copy `amSysML.sty` and the `modules/*/` `.sty` files into your local texmf tree (e.g. `<texmf>/tex/latex/amPackage/`), then refresh the file name database — or simply put them next to your `.tex` file.

Copier `amSysML.sty` et les `.sty` de `modules/*/` (`amSysML_STM.sty`, `amSysML_UC.sty`, `amSysML_IBD.sty`) dans votre arborescence texmf (par exemple `<texmf>/tex/latex/amPackage/`), puis rafraîchir la base des noms de fichiers — ou simplement les placer à côté de votre `.tex`.

## Usage / Utilisation

```latex
\usepackage{amSysML}

% --- diagramme d'etats ---
\begin{amSTM}[Bloc Distributeur][cycle nominal]
  \source[at={(0,0)}]{init}
  \etat[below=1cm of init]{run}{Exécution}[do=run()]
  \puits[below=2cm of run]{fin}
  \transition{init.south}{run.north}[]
  \transition{run.south}{fin.north}[event={when(done)}]
\end{amSTM}

% --- diagramme de cas d'utilisation ---
\begin{amUC}[Bloc DAB][distributeur]
  \acteur[at={(0,0)}]{cli}{Client}
  \cusage[right=4cm of cli]{ret}{Retirer de l'argent}
  \cusage[below=1.5cm of ret]{auth}{S'authentifier}
  \systeme{sys}{DAB}{(ret)(auth)}
  \rel{cli}{ret}
  \rel[style=include]{ret}{auth}
\end{amUC}

% --- diagramme de blocs internes ---
\begin{amIBD}[Anti-Lock Controller][Item Flow]
  \bloc[at={(4.2,0)}]{d1}{d1 : Traction Detector}
  \bloc[at={(4.2,-2.8)}]{m1}{m1 : Brake Modulator}
  \port[sur=d1.west,dir=out]{d1w}{}
  \port[sur=m1.north,dir=in]{m1p}{}
  \port[sur={frame.west |- d1w},dir=in]{c2}{}
  \joint[at={(2.2,0)}]{j}
  \connect{c2}{d1w}
  \connect[ortho=h]{j}{d1w}
  \connect[ortho=v,flow=activate : 5vdc,labelpos=right]{j}{m1p}
\end{amIBD}
```

## Documentation

Each module ships its own documentation — see `modules/*/doc/` :

- `stm` : [stm.pdf](./modules/stm/doc/stm.pdf) (fr) / [stm_english.pdf](./modules/stm/doc/stm_english.pdf) (en)
- `uc` : [uc.pdf](./modules/uc/doc/uc.pdf) (fr) / [uc_english.pdf](./modules/uc/doc/uc_english.pdf) (en)
- `ibd` : [ibd.pdf](./modules/ibd/doc/ibd.pdf) (fr) / [ibd_english.pdf](./modules/ibd/doc/ibd_english.pdf) (en)

## Tests

Feature tests live in `modules/*/tests/` — run `run-tests.bat` (Windows) to compile every test file and check for regressions.

Les tests par fonctionnalité sont dans `modules/*/tests/` — lancer `run-tests.bat` (Windows) pour compiler chaque fichier et vérifier l'absence de régressions.

## Roadmap

- [x] `stm` — state machine diagrams
- [x] `uc` — use case diagrams
- [x] `ibd` — internal block diagrams
- [ ] `bdd` — block definition diagrams
- [ ] `req` — requirements diagrams

## License / Licence

Distributed under the LaTeX Project Public License (LPPL) v1.3c. See LICENSE for more information.

Distribué sous la licence LaTeX Project Public License (LPPL) v1.3c. Voir LICENSE pour plus d'informations.
