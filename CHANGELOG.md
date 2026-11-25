# Changelog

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
