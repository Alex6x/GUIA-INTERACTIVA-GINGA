<?xml version="1.0" ?>
<ncl xmlns="http://www.ncl.org.br/NCL3.0/EDTVProfile" id="EPGStudio">
  <head>
    <regionBase>
      <region id="screen" left="0%" top="0%" width="100%" height="100%" zIndex="1"/>
      <region id="video" left="2.35%" top="20%" width="70.9%" height="57.6%" zIndex="2"/>
    </regionBase>
    <descriptorBase>
      <descriptor id="dGuia" region="screen" focusIndex="1"/>
      <descriptor id="dVideo" region="video"/>
    </descriptorBase>
    <connectorBase>
      <causalConnector id="onBeginStart">
        <simpleCondition role="onBegin"/>
        <simpleAction role="start"/>
      </causalConnector>
      <causalConnector id="onEndStop">
        <simpleCondition role="onEnd"/>
        <simpleAction role="stop"/>
      </causalConnector>
    </connectorBase>
  </head>
  <body>
    <port id="inicio" component="guia"/>
    <media id="configuracion" type="application/x-ginga-settings">
      <property name="service.currentFocus" value="1"/>
      <property name="service.currentKeyMaster" value="guia"/>
    </media>
    <media id="guia" src="guia.lua" type="application/x-ginga-NCLua" descriptor="dGuia">
      <area id="watch1"/>
      <area id="watch2"/>
      <area id="watch3"/>
      <area id="watch4"/>
    </media>
    <media id="video1" src="canal1.mp4" type="video/mp4" descriptor="dVideo"/>
    <media id="video2" src="canal2.mp4" type="video/mp4" descriptor="dVideo"/>
    <media id="video3" src="canal3.mp4" type="video/mp4" descriptor="dVideo"/>
    <media id="video4" src="canal4.mp4" type="video/mp4" descriptor="dVideo"/>
    <link id="start1" xconnector="onBeginStart">
      <bind role="onBegin" component="guia" interface="watch1"/>
      <bind role="start" component="video1"/>
    </link>
    <link id="stop1" xconnector="onEndStop">
      <bind role="onEnd" component="guia" interface="watch1"/>
      <bind role="stop" component="video1"/>
    </link>
    <link id="start2" xconnector="onBeginStart">
      <bind role="onBegin" component="guia" interface="watch2"/>
      <bind role="start" component="video2"/>
    </link>
    <link id="stop2" xconnector="onEndStop">
      <bind role="onEnd" component="guia" interface="watch2"/>
      <bind role="stop" component="video2"/>
    </link>
    <link id="start3" xconnector="onBeginStart">
      <bind role="onBegin" component="guia" interface="watch3"/>
      <bind role="start" component="video3"/>
    </link>
    <link id="stop3" xconnector="onEndStop">
      <bind role="onEnd" component="guia" interface="watch3"/>
      <bind role="stop" component="video3"/>
    </link>
    <link id="start4" xconnector="onBeginStart">
      <bind role="onBegin" component="guia" interface="watch4"/>
      <bind role="start" component="video4"/>
    </link>
    <link id="stop4" xconnector="onEndStop">
      <bind role="onEnd" component="guia" interface="watch4"/>
      <bind role="stop" component="video4"/>
    </link>
  </body>
</ncl>
