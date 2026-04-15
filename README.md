Ce repos a pour but de présenter une liste non exhaustive des différents projets informatico-mathématiques réalisés durant cette dernière année.

Pour chaque projet, vous trouverez :
- un binaire exécutable dans le dossier `bin`.
- le code source dans `source`.
- sa documentation ci-dessous.


## Jeu:
Un jeu est actuellement en cours de développemment. Comme c'est un projet relativemment conséquant, j'ai pris la peine de faire un court clip vidéo de présentationque vous trouverez dans la racine. Si vous souhaitez tout de même consulter le code source vous le trouverez dans `source`.

## Beltmatic Solver :
[Beltmatic](https://beltmatic.fandom.com/wiki/Beltmatic_Wiki) est un jeu vidéo. Le but est de créer des chaînes de production qui fabriquent des nombres à l'aide de chiffres élémentaires et d'opérateurs mathématiques. BeltmaticSolver est un algorithme permettant de trouver la façon la plus rapide de générer le nombre souhaité, en fonction des nombres élémentaires et opérateurs que nous avons déjà débloqué dans le jeu.

**Utilisation :**
```bash
beltmaticSolver [opérateurs] [plus grand nombre débloqué] [cible]
```


Les opérateurs peuvent être les suivant :

| symbole  |  opération |
| :------------: | :------------: |
| +  | addition  |
| -  |  soustraction |
| *  |  multiplication |
| /  | quotient de la division euclidienne  |
| %  | reste de la division euclidienne  |
| ^  | exposant  |

Exemple : la commande `beltmaticSolver -^ 4 137` indique comment réaliser le plus rapidement possible le nombre 137 avec seulement les nombres de 1 à 4, des exposants et des soustractions.


## Dobble :
Dobble est un programme qui génère les cartes d'un jeu de [dobble](https://fr.wikipedia.org/wiki/Dobble). C'est à dire un jeu dans lequel deux cartes prises au hasard ont exactement un symbole en commun.

**Utilisation :**
```bash
dobble [n]
```

`n`  représente le nombre de symbole visible sur chaque carte. Si `n-1` n'est pas premier, la validité du jeu de dobble n'est pas assuré.


## Fractale Reader:

"fractalReader" est un programme qui génère la représentation graphique d'une fractale [L-système](https://fr.wikipedia.org/wiki/L-Syst%C3%A8me) à angles droits.

Pour cela, il lit des fichiers construits comme ceci :
- La première ligne représente l'alphabet du L-système.
- Le premier caractère de la première ligne représente l'axiome de départ.
- Toutes les autres lignes représentent les différentes règles de substitution qui se construisent comme ceci :
	- Toutes les informations sont séparées par des points.
	- Le premier caractère représente la lettre à remplacer.
	- Le mot suivant représente l'approximation graphique de cette lettre.
	- Le dernier mot représente ce par quoi va être substituée la lettre.

Il existe aussi des actions élémentaires qui peuvent vous aider à construire vos fractales :

| lettre  | signification  |
| :------------: | :------------: |
| L  | tourner à gauche (left)  |
| R  | tourner à droite (right)  |
| M  | avancer (sans dessiner)  |
| P  | dessiner un pixel (sans avancer)  |
| F  | avancer et dessiner  |


Exemple : dans la fractale suivante, on utilise qu'une seule lettre (A). De manière approximative, celle-ci représente un segment, et à chaque génération, elle sera remplacée par `ALARARALA`.

```
A
A.F.ALARARALA
```


**Utilisation :**
```bash
fractalReader [fichier fractale] [nombre de génération]
```



## Path Finder Demo:
"pathFinderDemo" est un programme capable de trouver le chemin le plus court entre deux points sur la carte "pathFinderMapp".
Elle doit-être construite comme ceci :
- Chaque ligne du fichier représente une route.
- Toutes les informations doivent être espacées par des espaces.
- Si la ligne commence par `= `, c'est une route à double sens.
- Si la ligne commence par `~ `, c'est une route à sens unique.
- On place ensuite les deux points qui forme les extrémités de la route.
- On ajoute la longueur de la route.

Exemple : la ligne suivante signifie que AA est relié à AB par une route à sens unique qui va de AA à AB et qui est de longueur 9,5.
```
~ AA AB 9.5
```

**Utilisation :**
```bash
pathFinderDemo [point de départ] [point d'arrivée]
```
