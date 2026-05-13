shared_script "@ReaperV4/imports/bypass.js"
shared_script "@ReaperV4/imports/bypass.lua"
shared_script "@ReaperV4/imports/bypass_s.lua"
shared_script "@ReaperV4/imports/bypass_c.lua"
lua54 "yes" -- needed for Reaper


fx_version 'cerulean'
game 'gta5'
version '1.0.0'
author 'Iconic Scripts'

client_scripts {
	'config.lua',
	'client.lua',
}

server_scripts {
	'config.lua',
	'server.lua',
'@oxmysql/lib/MySQL.lua',
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'client/lib/.mocks.js',
}

ui_page {
	'html/index.html'
}
files {
	'html/index.html',
	'html/css/style.css',
	'html/js/fivem.js',
}

dependency 'es_extended'
lua54 'yes'

shared_scripts {
	'@es_extended/imports.lua',
    '@ox_lib/init.lua',
}

escrow_ignore {
	'client.lua',
	'server.lua',
	'config.lua'
}
dependency '/assetpacks'
