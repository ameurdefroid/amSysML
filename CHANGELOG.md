# Changelog

## [v0.2.1] - 2026-11-30
### Changed
- **`ibd` : rupture de compatibilite sur `\connect` — semantique des transitions `stm`** :
  - `labelpos` devient une **fraction 0..1** le long du segment porteur (les positions cardinales `above`/`below`/... sont supprimees sur `\connect` — elles restent valides sur `\port`)
  - nouvelle cle `labelseg=auto/1/2/3` : segment porteur du label et du triangle (milieu pour les escaliers, plus long pour les angles)
  - `mirror=true` inverse le cote du label, comme `stm`
  - `ortho=vh` / `ortho=hv` : angles simples `|-` / `-|` (le `style=angle` de stm)
  - `flowpos` supprime (utiliser `labelpos`)
  - labels flottants perpendiculaires hors du trait, sans fond blanc — logique `stm` (`auto` TikZ)
- `\bloc[hcenter=<y>]` : centrage horizontal automatique dans le cadre (creation differee en fin d'environnement, cascade ports/connecteurs)
- `\connect[joint=<nom>, jointpos=0..1]` : point de jonction cree dans le connecteur, reutilisable comme extremite (deferral automatique)
- nouvelle cle `bloc/text-sep` (defaut `10pt`) : retrait horizontal du texte dans les blocs pour degager les ports
- cartouche : le cadre s'elargit si le titre depasse le contenu
- tous les exemples et tests `ibd` reecrits avec la nouvelle syntaxe

## [v0.2.0] - 2026-11-30
### Added
- nouveau module `ibd` : diagrammes de blocs internes SysML
- `\bloc` : part SysML `nom : Type`, `ref` (bord pointillé), `ombre` (porte), `titre` (bande-titre), `ibdwidth`/`ibdheight` locaux, `fitlist=(n1)(n2)` pour les conteneurs (frontière sur le calque `background`, imbrication possible)
- `\port` : carré de port à cheval sur une ancre (`sur=<bloc>.<ancre>`), `dir=in|out|inout|none`, `portangle` ; ports du cadre (`sur=frame.*`) différés en fin de diagramme avec label diagonal automatique ; `labelpos` cardinaux + diagonales, `labelsep`, `labelopts` (style TikZ brut)
- `\connect` : tracé droit ou orthogonal (`ortho=h|v`), item flows (`flow=` + triangle noir orienté `flowdir=forward|backward`, position `flowpos`), `flowtri` (triangle sans label), multiplicités `multa`/`multb`, `mirror`, `labelpos`, `font`, `opts` ; connecteurs vers ports du cadre reportés automatiquement ; label nommé `conn-<a>-<b>`
- `\joint` : point de dérivation pour les embranchements de flux
- `\ibdnote` : note à coin replié + `link=` (trait pointillé vers l'élément commenté)
- environnement `amIBD` + cartouche `ibd [type] bloc [titre]` (3e argument optionnel pour le type : `Block`/`System`)
- `\ibdset` : dictionnaire global `/ibd` (`bloc/*`, `port/*`, `joint/*`, `conn/*`, `note/*`, `diagram/*`)
- 9 exemples standalone `ibd-*` (antilock, pmc, tapis, radio, sed, slider, chaudiere, portail, notation)
- 8 tests par feature + `run-tests.bat` (convention stm)
- documentation `ibd.tex` (fr) + `ibd_english.tex` (en)

## [v0.1.1] - 2026-11-25
### Added
- nouveau module `uc` : diagrammes de cas d'utilisation SysML
- `\acteur` : formes `bonhomme` (défaut), `cube` (perspective cavalière) et `boite` («actor») ; nom sous la figure ; bloc `fit` symétrique pour ancres et relations horizontales/verticales
- `\cusage` : ellipse, `ucwidth`/`ucheight` locaux, compartiment `ucxpoint` («extension points» + corde calculée)
- `\rel` : styles `assoc` (défaut), `include`, `extend`, `generalise` ; `ortho=h|v` (escaliers type `orthstart`), `mirror`, `labelpos` ; labels nommés `rel-<a>-<b>` (incluables dans le `fit` de `\systeme`)
- `\systeme` : frontière `fit` avec hauteur de titre réservée
- environnement `amUC` + cartouche `uc [modèle] nom`
- `\ucset` : dictionnaire global `/uc` (`actor/*`, `ucase/*`, `boundary/*`, `rel/*`, `diagram/*`)
- 6 exemples standalone `uc-*` (notation, DAB, HSUV, on grid, paramètres, DCS)

### Changed
- arborescence en `modules/<module>/` : chaque module autonome (sty + doc + exemples + tests)

## [v0.1.0] - 2026-11-24
### Added
- premier release publique : diagrammes d'états-transitions SysML (`stm`) en TikZ
- environnement `amSTM` avec cadre SysML et cartouche (`stm [modèle] nom` via le 2e argument optionnel)
- `\etat` : compartiments entry/do/exit, `populate`, `symbole`, `width` local
- `\transition` : label `event [guard] / action`, styles `straight`, `curve`, `orthogonal`, `angle`, `loop`, `postit`
- clés de transition : `mirror`, `labelseg`, `labelpos`, `detour`, `orthstart`, `anglekind`, `loopdir`, `loopsize`, `font`
- pseudo-états : `\source`, `\puits`, `\junction`, `\terminate`, `\entrypoint`, `\exitpoint`, `\shallowhistory`, `\deephistory`, `\choice`, `\fork`, `\join`
- `\composite` (fit + symbole) et `\etatOrtho` (régions concurrentes, `barre=vertical|horizontal`)
- `\postit` (coin replié) + connecteur `style=postit`
- `\stmset` : dictionnaire global `/stm` des valeurs par défaut
- `\stmlt` / `\stmgt` : alias `<` et `>` compatibles babel french
- nœuds de transition auto-nommés `trans-<src>-<dst>` (ancres pour post-its et fit composites)
- documentation complète (format biblioLiaisons3D2D : signatures encadrées, index des commandes)
- 9 exemples standalone + suite de tests de non-régression
