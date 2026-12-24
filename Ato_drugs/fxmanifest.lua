fx_version 'cerulean'
game 'gta5'

author 'Ato Scripts'
description 'Systeme de drogue 100% configurable en jeu (points, items, recolte/traitement/vente) via panel NUI'
version '1.0.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'data/points.json',
    'data/items.json',
    'data/animations.json',
    'data/police-alert.json',
    'data/market.json',
    'data/props.json',
    'data/webhooks.json'
}

dependency 'ox_lib'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/functions.lua',
    'server/main.lua'
}

lua54 'yes'
