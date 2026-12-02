<?xml version='1.0' encoding='utf-8'?>
<ncl xmlns="http://www.ncl.org.br/NCL3.0/EDTVProfile" id="VisionTV">
  <head>
    <regionBase>
      <region id="screen" left="0%" top="0%" width="100%" height="100%" zIndex="1" />
      <region id="video" left="2%" top="17%" width="73.4%" height="62%" zIndex="2" />
    </regionBase>
    <descriptorBase>
      <descriptor id="dGuia" region="screen" focusIndex="1" focusBorderWidth="0" />
      <descriptor id="dVideo" region="video" />
    </descriptorBase>
    <connectorBase>
      <causalConnector id="begin_start">
        <simpleCondition role="onBegin" />
        <simpleAction role="start" />
      </causalConnector>
      <causalConnector id="begin_stop">
        <simpleCondition role="onBegin" />
        <simpleAction role="stop" />
      </causalConnector>
      <causalConnector id="begin_pause">
        <simpleCondition role="onBegin" />
        <simpleAction role="pause" />
      </causalConnector>
      <causalConnector id="begin_resume">
        <simpleCondition role="onBegin" />
        <simpleAction role="resume" />
      </causalConnector>
      <causalConnector id="begin_set">
        <connectorParam name="level" />
        <simpleCondition role="onBegin" />
        <simpleAction role="set" value="$level" />
      </causalConnector>
    </connectorBase>
  </head>
  <body>
    <port id="inicio" component="guia" />
    <media id="configuracion" type="application/x-ginga-settings">
      <property name="service.currentFocus" value="1" />
      <property name="service.currentKeyMaster" value="guia" />
    </media>
    <media id="guia" src="guia.lua" type="application/x-ginga-NCLua" descriptor="dGuia">
      <area id="play1" />
      <area id="stop1" />
      <area id="pause1" />
      <area id="resume1" />
      <area id="vol1_0" />
      <area id="vol1_10" />
      <area id="vol1_20" />
      <area id="vol1_30" />
      <area id="vol1_40" />
      <area id="vol1_50" />
      <area id="vol1_60" />
      <area id="vol1_70" />
      <area id="vol1_80" />
      <area id="vol1_90" />
      <area id="vol1_100" />
      <area id="play2" />
      <area id="stop2" />
      <area id="pause2" />
      <area id="resume2" />
      <area id="vol2_0" />
      <area id="vol2_10" />
      <area id="vol2_20" />
      <area id="vol2_30" />
      <area id="vol2_40" />
      <area id="vol2_50" />
      <area id="vol2_60" />
      <area id="vol2_70" />
      <area id="vol2_80" />
      <area id="vol2_90" />
      <area id="vol2_100" />
      <area id="play3" />
      <area id="stop3" />
      <area id="pause3" />
      <area id="resume3" />
      <area id="vol3_0" />
      <area id="vol3_10" />
      <area id="vol3_20" />
      <area id="vol3_30" />
      <area id="vol3_40" />
      <area id="vol3_50" />
      <area id="vol3_60" />
      <area id="vol3_70" />
      <area id="vol3_80" />
      <area id="vol3_90" />
      <area id="vol3_100" />
      <area id="play4" />
      <area id="stop4" />
      <area id="pause4" />
      <area id="resume4" />
      <area id="vol4_0" />
      <area id="vol4_10" />
      <area id="vol4_20" />
      <area id="vol4_30" />
      <area id="vol4_40" />
      <area id="vol4_50" />
      <area id="vol4_60" />
      <area id="vol4_70" />
      <area id="vol4_80" />
      <area id="vol4_90" />
      <area id="vol4_100" />
    </media>
    <media id="video1" src="canal1.mp4" type="video/mp4" descriptor="dVideo">
      <property name="soundLevel" value="60%" />
    </media>
    <media id="video2" src="canal2.mp4" type="video/mp4" descriptor="dVideo">
      <property name="soundLevel" value="60%" />
    </media>
    <media id="video3" src="canal3.mp4" type="video/mp4" descriptor="dVideo">
      <property name="soundLevel" value="60%" />
    </media>
    <media id="video4" src="canal4.mp4" type="video/mp4" descriptor="dVideo">
      <property name="soundLevel" value="60%" />
    </media>
    <link id="l_play1" xconnector="begin_start">
      <bind role="onBegin" component="guia" interface="play1" />
      <bind role="start" component="video1" />
    </link>
    <link id="l_stop1" xconnector="begin_stop">
      <bind role="onBegin" component="guia" interface="stop1" />
      <bind role="stop" component="video1" />
    </link>
    <link id="l_pause1" xconnector="begin_pause">
      <bind role="onBegin" component="guia" interface="pause1" />
      <bind role="pause" component="video1" />
    </link>
    <link id="l_resume1" xconnector="begin_resume">
      <bind role="onBegin" component="guia" interface="resume1" />
      <bind role="resume" component="video1" />
    </link>
    <link id="l_vol1_0" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_0" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="0%" />
      </bind>
    </link>
    <link id="l_vol1_10" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_10" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="10%" />
      </bind>
    </link>
    <link id="l_vol1_20" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_20" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="20%" />
      </bind>
    </link>
    <link id="l_vol1_30" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_30" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="30%" />
      </bind>
    </link>
    <link id="l_vol1_40" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_40" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="40%" />
      </bind>
    </link>
    <link id="l_vol1_50" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_50" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="50%" />
      </bind>
    </link>
    <link id="l_vol1_60" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_60" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="60%" />
      </bind>
    </link>
    <link id="l_vol1_70" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_70" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="70%" />
      </bind>
    </link>
    <link id="l_vol1_80" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_80" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="80%" />
      </bind>
    </link>
    <link id="l_vol1_90" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_90" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="90%" />
      </bind>
    </link>
    <link id="l_vol1_100" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol1_100" />
      <bind role="set" component="video1" interface="soundLevel">
        <bindParam name="level" value="100%" />
      </bind>
    </link>
    <link id="l_play2" xconnector="begin_start">
      <bind role="onBegin" component="guia" interface="play2" />
      <bind role="start" component="video2" />
    </link>
    <link id="l_stop2" xconnector="begin_stop">
      <bind role="onBegin" component="guia" interface="stop2" />
      <bind role="stop" component="video2" />
    </link>
    <link id="l_pause2" xconnector="begin_pause">
      <bind role="onBegin" component="guia" interface="pause2" />
      <bind role="pause" component="video2" />
    </link>
    <link id="l_resume2" xconnector="begin_resume">
      <bind role="onBegin" component="guia" interface="resume2" />
      <bind role="resume" component="video2" />
    </link>
    <link id="l_vol2_0" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_0" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="0%" />
      </bind>
    </link>
    <link id="l_vol2_10" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_10" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="10%" />
      </bind>
    </link>
    <link id="l_vol2_20" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_20" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="20%" />
      </bind>
    </link>
    <link id="l_vol2_30" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_30" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="30%" />
      </bind>
    </link>
    <link id="l_vol2_40" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_40" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="40%" />
      </bind>
    </link>
    <link id="l_vol2_50" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_50" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="50%" />
      </bind>
    </link>
    <link id="l_vol2_60" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_60" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="60%" />
      </bind>
    </link>
    <link id="l_vol2_70" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_70" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="70%" />
      </bind>
    </link>
    <link id="l_vol2_80" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_80" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="80%" />
      </bind>
    </link>
    <link id="l_vol2_90" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_90" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="90%" />
      </bind>
    </link>
    <link id="l_vol2_100" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol2_100" />
      <bind role="set" component="video2" interface="soundLevel">
        <bindParam name="level" value="100%" />
      </bind>
    </link>
    <link id="l_play3" xconnector="begin_start">
      <bind role="onBegin" component="guia" interface="play3" />
      <bind role="start" component="video3" />
    </link>
    <link id="l_stop3" xconnector="begin_stop">
      <bind role="onBegin" component="guia" interface="stop3" />
      <bind role="stop" component="video3" />
    </link>
    <link id="l_pause3" xconnector="begin_pause">
      <bind role="onBegin" component="guia" interface="pause3" />
      <bind role="pause" component="video3" />
    </link>
    <link id="l_resume3" xconnector="begin_resume">
      <bind role="onBegin" component="guia" interface="resume3" />
      <bind role="resume" component="video3" />
    </link>
    <link id="l_vol3_0" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_0" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="0%" />
      </bind>
    </link>
    <link id="l_vol3_10" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_10" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="10%" />
      </bind>
    </link>
    <link id="l_vol3_20" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_20" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="20%" />
      </bind>
    </link>
    <link id="l_vol3_30" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_30" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="30%" />
      </bind>
    </link>
    <link id="l_vol3_40" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_40" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="40%" />
      </bind>
    </link>
    <link id="l_vol3_50" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_50" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="50%" />
      </bind>
    </link>
    <link id="l_vol3_60" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_60" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="60%" />
      </bind>
    </link>
    <link id="l_vol3_70" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_70" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="70%" />
      </bind>
    </link>
    <link id="l_vol3_80" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_80" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="80%" />
      </bind>
    </link>
    <link id="l_vol3_90" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_90" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="90%" />
      </bind>
    </link>
    <link id="l_vol3_100" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol3_100" />
      <bind role="set" component="video3" interface="soundLevel">
        <bindParam name="level" value="100%" />
      </bind>
    </link>
    <link id="l_play4" xconnector="begin_start">
      <bind role="onBegin" component="guia" interface="play4" />
      <bind role="start" component="video4" />
    </link>
    <link id="l_stop4" xconnector="begin_stop">
      <bind role="onBegin" component="guia" interface="stop4" />
      <bind role="stop" component="video4" />
    </link>
    <link id="l_pause4" xconnector="begin_pause">
      <bind role="onBegin" component="guia" interface="pause4" />
      <bind role="pause" component="video4" />
    </link>
    <link id="l_resume4" xconnector="begin_resume">
      <bind role="onBegin" component="guia" interface="resume4" />
      <bind role="resume" component="video4" />
    </link>
    <link id="l_vol4_0" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_0" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="0%" />
      </bind>
    </link>
    <link id="l_vol4_10" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_10" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="10%" />
      </bind>
    </link>
    <link id="l_vol4_20" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_20" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="20%" />
      </bind>
    </link>
    <link id="l_vol4_30" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_30" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="30%" />
      </bind>
    </link>
    <link id="l_vol4_40" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_40" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="40%" />
      </bind>
    </link>
    <link id="l_vol4_50" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_50" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="50%" />
      </bind>
    </link>
    <link id="l_vol4_60" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_60" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="60%" />
      </bind>
    </link>
    <link id="l_vol4_70" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_70" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="70%" />
      </bind>
    </link>
    <link id="l_vol4_80" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_80" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="80%" />
      </bind>
    </link>
    <link id="l_vol4_90" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_90" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="90%" />
      </bind>
    </link>
    <link id="l_vol4_100" xconnector="begin_set">
      <bind role="onBegin" component="guia" interface="vol4_100" />
      <bind role="set" component="video4" interface="soundLevel">
        <bindParam name="level" value="100%" />
      </bind>
    </link>
  </body>
</ncl>