shared_script '@XeroShield/init.lua'


-- [[ Resource Info ]]

fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '1.0.0'
author 'BX Scripts'
description 'Script for K9 player searching'


-- [[ Client-Side Files ]]

client_scripts {
    'client/*.lua'
}

-- [[ Server Side Files ]]

server_scripts {
    'server/*.lua',
}

-- [[ Shared Files & Configs ]]

shared_scripts {
    '@ox_lib/init.lua',
    'configs/*.lua',
    '@es_extended/imports.lua',
}

files {
    'locales/*.json',
}



