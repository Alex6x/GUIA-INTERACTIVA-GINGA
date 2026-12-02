<?xml version="1.0" encoding="UTF-8"?>
<ncl id="GuiaInteractiva" xmlns="http://www.ncl.org.br/NCL3.0/EDTVProfile">
    <head>
        <regionBase>
            <region id="pantalla" left="0%" top="0%" width="100%" height="100%"/>
        </regionBase>
        <descriptorBase>
            <descriptor id="dGuia" region="pantalla" focusIndex="1"/>
        </descriptorBase>
    </head>
    <body>
        <port id="inicio" component="guia"/>
        <media id="configuracion" type="application/x-ginga-settings">
            <property name="service.currentFocus" value="1"/>
            <property name="service.currentKeyMaster" value="guia"/>
        </media>
        <media id="guia" src="guia.lua" type="application/x-ginga-NCLua" descriptor="dGuia"/>
    </body>
</ncl>
