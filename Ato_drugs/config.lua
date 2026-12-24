Config = {}

-- =========================================================
--  ACCES AU PANEL ADMIN
-- =========================================================

-- Commande pour ouvrir le panel en jeu (ex: /drugpanel)
Config.OpenCommand = 'drugpanel'

-- Liste des identifiants autorises a ouvrir le panel (license:, discord:, steam:, fivem:...)
-- Recupere ton identifiant avec la commande "/getidentifiers" (F8) ou dans tes logs serveur.
Config.Admins = {
    'license:dc0c3296d31526eba544945a5e34c773ad1c1af8',
}

-- Si tu preferes gerer les permissions via ACE (add_ace group.admin drugs.admin allow dans server.cfg)
Config.UseAce = false
Config.AcePermission = 'drugs.admin'

-- =========================================================
--  FRAMEWORK / INVENTAIRE
-- =========================================================
-- Adapte les vraies fonctions dans server/functions.lua selon ton inventaire (ox_inventory par defaut)
Config.Framework = 'esx' -- 'esx', 'qbcore' ou 'standalone'

-- =========================================================
--  GAMEPLAY
-- =========================================================

Config.MarkerDistance   = 20.0   -- distance a laquelle le marker/blip devient visible
Config.InteractDistance = 2.0    -- distance a laquelle on peut appuyer sur E
Config.ShowGroundMarker = false  -- true = garde le marker 3D colore au sol, false = uniquement le prompt NUI [E]
Config.InteractKey      = 38     -- 38 = E

-- Couleurs des markers en fonction du type de point
Config.Colors = {
    harvest = { r = 46,  g = 204, b = 113 }, -- vert : recolte
    process = { r = 241, g = 196, b = 15 },  -- jaune : traitement
    sell    = { r = 231, g = 76,  b = 60 },  -- rouge : vente
}

-- Scenario d'animation joue pendant l'action, par type de point.
-- Valeurs par defaut/de secours uniquement : modifiable en jeu depuis l'onglet "Animations" du panel
-- (sauvegarde dans data/animations.json, qui prend le dessus sur ces valeurs une fois enregistre).
Config.Scenarios = {
    harvest = 'WORLD_HUMAN_GARDENER_PLANT',
    process = 'WORLD_HUMAN_HANG_OUT_STREET',
    sell    = 'WORLD_HUMAN_STAND_MOBILE',
}

-- =========================================================
--  ALERTE POLICE ALEATOIRE
-- =========================================================
-- Valeurs par defaut/de secours : modifiable en jeu depuis l'onglet "Settings" du panel
-- (sauvegarde dans data/police-alert.json, qui prend le dessus sur ces valeurs une fois enregistre).
Config.PoliceAlert = {
    Enabled = true,
    Chance = { harvest = 8, process = 15, sell = 25 }, -- % de chance de declencher une alerte, par type de point
    Jobs = { 'police', 'sheriff' }, -- noms de job (GetPlayerJob) qui recoivent l'alerte
    BlipSprite = 161,
    BlipColor = 1,
    BlipDuration = 45000, -- duree d'affichage (ms) du blip cote policiers
    Label = 'Activite suspecte signalee',
}

-- =========================================================
--  MARCHE DYNAMIQUE (prix de vente fluctuant)
-- =========================================================
-- Chaque item vendable a un multiplicateur de prix qui derive au fil du temps.
-- Prix final applique = point.price * point.requiredAmount * Market[item].
Config.Market = {
    Enabled = true,
    IntervalMinutes = 15,  -- frequence de fluctuation automatique
    MinMultiplier = 0.7,
    MaxMultiplier = 1.4,
    MaxStepPercent = 12,   -- variation max (%) appliquee a chaque fluctuation
}

-- =========================================================
--  WEBHOOK DISCORD (LOGS)
-- =========================================================
-- L'URL du webhook est configurable directement depuis l'onglet "Settings" du panel
-- (elle est sauvegardee dans data/webhook.json, pas besoin de toucher a ce fichier).
-- Les valeurs ci-dessous ne servent qu'a personnaliser l'apparence des embeds envoyes.
Config.WebhookName   = 'Ato // Drug Logs'
Config.WebhookAvatar = '' -- URL d'une image, laisse vide pour l'avatar par defaut

-- Couleurs (decimales) des embeds Discord par type d'action
Config.WebhookColors = {
    harvest = 3066993,  -- vert
    process = 15844367, -- jaune
    sell    = 15158332, -- rouge
}
