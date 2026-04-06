server_script '@UKCN-CUSTOM-CARS/src/include/server.lua'
client_script '@UKCN-CUSTOM-CARS/src/include/client.lua'
fx_version 'cerulean'
game 'gta5'

author 'Assistant'
description 'Detailed PvP Event Script'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'config_1v1.lua'
}

client_scripts {
    'client/main.lua',
    'client/1v1.lua'
}

server_scripts {
    'server/main.lua',
    'server/1v1.lua'
}

ui_page 'ui/index.html'

files {
    'ui/index.html',
    'ui/style.css',
    'ui/script.js'
}

lua54 'yes'
