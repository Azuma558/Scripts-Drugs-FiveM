# Ato_drugs — Script de drogue 100% configurable en jeu

Systeme de points (recolte / traitement / vente) que tu crees et parametres
entierement depuis un panel NUI en jeu, sans toucher au code — a la maniere
de Lunar Drugs.

## Installation

1. Copie le dossier `Ato_drugs` dans ton dossier `resources`.
2. Ajoute dans ton `server.cfg` :
   ```
   ensure Ato_drugs
   ```
3. Ouvre `config.lua` et ajoute ton identifiant dans `Config.Admins` :
   ```lua
   Config.Admins = {
       'license:TON_IDENTIFIANT_ICI',
   }
   ```
   (Recupere-le en jeu avec F8 -> `/getidentifiers`, ou dans tes logs serveur a la connexion.)
4. Adapte `server/functions.lua` a ton inventaire. Par defaut le script est
   compatible **ox_inventory** automatiquement. Pour QBCore ou ESX, decommente
   le bloc correspondant dans chaque fonction (`AddItem`, `RemoveItem`,
   `HasItem`, `AddMoney`).
5. **`ox_lib` est requis** (utilise pour la barre de progression pendant les
   actions). Assure-toi qu'il est demarre avant `Ato_drugs` dans ton
   `server.cfg` :
   ```
   ensure ox_lib
   ensure Ato_drugs
   ```

## Utilisation

- En jeu, tape `/drugpanel` (modifiable via `Config.OpenCommand`) pour ouvrir
  le panel.
- Onglet **Items** : declare d'abord les items que tu veux utiliser (nom
  technique = nom exact de l'item dans ton inventaire, + un nom affiche).
- Onglet **Points** :
  - Deplace-toi a l'endroit voulu en jeu, clique sur **"+ Nouveau point ici"**.
  - Choisis le type :
    - **Recolte** : le joueur obtient X a Y unites d'un item en interagissant.
    - **Traitement** : le joueur doit avoir un item requis (ex: feuille brute),
      il est consomme et transforme en un autre item.
    - **Vente** : le joueur doit avoir un item requis, il est consomme contre
      de l'argent.
  - Regle la duree de l'action, le temps de recharge, les quantites/prix.
  - **Enregistrer**. Le point apparait immediatement en jeu pour tous les
    joueurs connectes (marker colore + blip), sans redemarrer la resource.
- Tous les points/items sont sauvegardes automatiquement dans
  `data/points.json` et `data/items.json` : ils persistent apres un
  redemarrage du serveur.
- Onglet **Webhooks** : colle une URL de webhook Discord par categorie de logs
  (**Parametres**, **Drogues**, **Items**, **Props illegaux**, **Actions
  joueurs**) puis clique sur **Enregistrer les webhooks**. Chaque categorie
  est independante : laisse un champ vide pour desactiver ses logs. Des
  qu'une URL est configuree, chaque evenement correspondant envoie
  automatiquement un embed dans le salon Discord associe :
  - **Parametres** : modification des webhooks eux-memes, des animations,
    de l'alerte police, ou recalcul manuel du marche.
  - **Drogues** : creation / modification / suppression d'un point de
    recolte, traitement ou vente.
  - **Items** : creation / modification / suppression d'un item.
  - **Props illegaux** : placement / modification / suppression d'un prop.
  - **Actions joueurs** : recolte, traitement et vente effectuees par les
    joueurs (joueur, point, item(s), montant, position).

  Les URLs sont sauvegardees dans `data/webhooks.json` et persistent apres
  un redemarrage. (L'ancien fichier mono-webhook `data/webhook.json` est
  automatiquement migre vers la categorie **Actions joueurs** au premier
  demarrage si `data/webhooks.json` n'existe pas encore.)

## En jeu

- Un marker colore (vert = recolte, jaune = traitement, rouge = vente)
  apparait a chaque point, visible a `Config.MarkerDistance`.
- A `Config.InteractDistance`, un texte `[E] Nom du point` s'affiche.
- Appuyer sur `E` declenche une **barre de progression ox_inventory (ox_lib)**
  pendant la duree configuree, avec l'animation du point jouee en meme temps.
  Le joueur peut l'annuler (mouvement/desequip). Une fois la barre terminee,
  l'action s'applique (donne l'item, transforme, ou vend) et un log est
  envoye sur le webhook Discord de la categorie **Actions joueurs** si
  celui-ci est configure.

## Personnalisation rapide (config.lua)

- `Config.OpenCommand` : commande pour ouvrir le panel.
- `Config.Admins` / `Config.UseAce` : qui peut ouvrir le panel.
- `Config.MarkerDistance` / `Config.InteractDistance` / `Config.InteractKey`.
- `Config.Colors` : couleurs des markers par type.
- `Config.Scenarios` : animation par defaut par type de point (utilisee tant
  qu'aucune animation n'a ete enregistree depuis le panel).

## Onglet Animations (panel)

- Nouvel onglet "Animations" dans la barre laterale du panel : une carte par
  type d'action (recolte / traitement / vente).
- Choix parmi une liste de scenarios GTA V predefinis, ou saisie libre du nom
  exact d'un scenario ("Personnalise").
- Bouton "Tester sur moi" pour previsualiser l'animation en jeu (3 secondes)
  avant de l'enregistrer.
- Les animations enregistrees sont sauvegardees dans `data/animations.json`
  et s'appliquent immediatement a tous les joueurs connectes, sans avoir
  besoin de redemarrer la ressource.

## Alerte police aleatoire

- Parametrable depuis l'onglet Settings du panel : activer/desactiver, une
  chance (%) independante pour la recolte, le traitement et la vente, et la
  **liste des jobs qui recoivent l'alerte** (ex: `police`, `sheriff`, ou
  n'importe quel autre nom de job) directement ajoutables/supprimables
  depuis le panel, sans toucher au code.
- Quand elle se declenche, un blip clignotant apparait sur la carte
  (pendant `Config.PoliceAlert.BlipDuration`) et une notification s'affiche
  **uniquement pour les joueurs dont le job actuel figure dans cette liste**.
- La lecture du job du joueur passe par `GetPlayerJob(source)` dans
  `server/functions.lua` : standalone par defaut (aucun job detecte, donc
  personne ne recoit d'alerte tant que ce n'est pas adapte), blocs
  QBCore/ESX commentes fournis a decommenter selon ton framework.
- Sauvegarde dans `data/police-alert.json` (dont la liste de jobs par
  defaut, modifiable dans `Config.PoliceAlert.Jobs`), appliquee en direct
  sans redemarrage.

## Marche dynamique (prix de vente fluctuant)

- Chaque item vendable a un multiplicateur de prix (x1.00 par defaut) qui
  derive automatiquement toutes les `Config.Market.IntervalMinutes` minutes,
  dans les bornes `Config.Market.MinMultiplier` / `MaxMultiplier`.
- Le prix reellement paye au joueur = `point.price * point.requiredAmount * multiplicateur`.
- Visible et modifiable manuellement (bouton "Forcer une fluctuation")
  depuis l'onglet Items du panel, avec le multiplicateur actuel et sa
  variation par rapport au prix de base pour chaque item.
- Les zones de vente affichent le prix effectif a jour a cote du prix de
  base.
- Sauvegarde dans `data/market.json`, mise a jour en direct pour tous les
  joueurs connectes.

## Notes

- Le script est standalone au niveau framework : seule la couche
  `server/functions.lua` doit etre adaptee a ton inventaire si tu n'utilises
  pas ox_inventory.
- Les notifications (`drugs:client:notify`) utilisent le systeme natif GTA
  par defaut : remplace le contenu de l'event dans `client/main.lua` par ta
  propre lib de notif si tu en as une (ox_lib, esx, qb...).
