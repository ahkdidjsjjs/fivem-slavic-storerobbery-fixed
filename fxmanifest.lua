fx_version 'cerulean'
game 'gta5'

name 'slavic-storerobbery'
author 'Slavic Resources'
description 'Advanced Store Robbery System'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_script 'client.lua'
server_script 'server.lua'
server_script 'server/event_proxy.lua'

dependencies {
    'ox_lib',
    'ox_inventory'
}