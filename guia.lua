-- VISION TV | NCLua | interfaz academica, no es un receptor RF
local event = event or require('event')
local channels={'Noticias','Deportes','Educacion','Variedades'}
local colors={{40,111,184},{21,141,108},{124,93,192},{194,113,53}}
local catalog={
 {{{'Noticias','Actualidad','Resumen nacional e internacional.'},{'Actualidad','Analisis','Entrevistas y acontecimientos del dia.'},{'Documental','Naturaleza','Exploracion del planeta.'}},{{'Deportes','Competicion','Resultados y novedades deportivas.'},{'Tecnologia','Innovacion','Redes y telecomunicaciones.'},{'Entrevistas','Conversacion','Dialogo con especialistas.'}},{{'Educacion','Aprendizaje','Contenido educativo y familiar.'},{'Cultura','Patrimonio','Arte, historia y cultura.'},{'Ciencia','Investigacion','Avances de la ciencia.'}},{{'Musica','Espectaculo','Seleccion musical.'},{'Cine','Ficcion','Programacion cinematografica.'},{'Reportajes','Documental','Historias de interes general.'}}},
 {{{'En directo','Actualidad','Resumen informativo de la tarde.'},{'Economia','Analisis','Mercados y actividades productivas.'},{'Debate','Opinion','Dialogo sobre asuntos publicos.'}},{{'Futbol','Competicion','Jugada y analisis deportivo.'},{'Atletismo','Competicion','Atletas y disciplinas.'},{'Motor','Competicion','Deporte automovilistico.'}},{{'Matematica','Aprendizaje','Pensamiento logico y resolucion.'},{'Historia','Cultura','Patrimonio de la humanidad.'},{'Astronomia','Ciencia','Exploracion del universo.'}},{{'Series','Ficcion','Historias de ficcion televisiva.'},{'Concierto','Musica','Presentaciones musicales.'},{'Magazine','Variedades','Cultura y entretenimiento.'}}}}
local start={{'08:00','09:00','10:00'},{'14:00','15:00','16:00'}}
local finish={{'09:00','10:00','11:00'},{'15:00','16:00','17:00'}}
local C={bg={10,15,24},panel={20,29,42},card={29,42,58},line={48,64,83},white={241,247,252},muted={166,185,202},accent={68,220,211},sel={19,89,104},red={170,49,66},green={26,130,91},yellow={166,115,25},blue={43,91,168}}
local row,col,block=1,1,1
local mode,last,active,count='HOME','INICIO','',0
local status='Bienvenido. Seleccione un canal.'
local playing,previous,volume,muted,paused=0,1,60,false,false
local favorites={false,false,false,false}
local sx,sy,fs=1,1,1
local function px(x) return math.floor(x+0.5) end
local function rect(x,y,w,h,c) if w<=0 or h<=0 then return end; canvas:attrColor(c[1],c[2],c[3],255); canvas:drawRect('fill',px(x*sx),px(y*sy),math.max(1,px(w*sx)),math.max(1,px(h*sy))) end
local function box(x,y,w,h,c,b) rect(x,y,w,h,b or C.line); rect(x+2,y+2,w-4,h-4,c) end
local function text(x,y,w,h,t,size,c,align,bold)
 c=c or C.white; canvas:attrColor(c[1],c[2],c[3],255); canvas:attrFont('default',math.max(8,px(size*fs)),'normal',bold and 'bold' or 'normal'); canvas:drawTextRect(tostring(t),px(x*sx),px(y*sy),math.max(1,px(w*sx)),math.max(1,px(h*sy)),align or 'left','center')
end
local function btn(x,y,w,h,label,k,color)
 local on=active==k; box(x,y,w,h,on and C.sel or color or C.card,on and C.accent or C.line); text(x+2,y,w-4,h,label,20,C.white,'center',true)
end
local function remote()
 box(1232,117,340,713,C.panel)
 text(1246,127,312,30,'MANDO REMOTO',24,C.white,'center',true)
 text(1246,159,312,20,'TECLADO / CONTROL VISUAL',14,C.muted,'center')
 btn(1250,189,146,35,'POWER','POWER',C.red); btn(1405,189,148,35,'INPUT','INPUT')
 for i=1,9 do local x=1250+((i-1)%3)*103; local y=235+math.floor((i-1)/3)*37; btn(x,y,96,33,tostring(i),'NUM'..i) end
 btn(1250,346,96,33,'FAV','FAV'); btn(1353,346,96,33,'0','NUM0'); btn(1456,346,96,33,'LAST','LAST')
 btn(1250,392,96,35,'VOL+','VOLUP'); btn(1353,392,96,35,'MUTE','MUTE'); btn(1456,392,96,35,'CH+','CHUP')
 btn(1250,431,96,35,'VOL-','VOLDOWN'); btn(1353,431,96,35,'INFO','INFO'); btn(1456,431,96,35,'CH-','CHDOWN')
 btn(1250,479,96,34,'HOME','HOME'); btn(1353,479,96,34,'UP','UP'); btn(1456,479,96,34,'GUIDE','GUIDE')
 btn(1250,517,96,37,'LEFT','LEFT'); btn(1353,517,96,37,'OK','OK',C.sel); btn(1456,517,96,37,'RIGHT','RIGHT')
 btn(1250,558,96,34,'BACK','RED'); btn(1353,558,96,34,'DOWN','DOWN'); btn(1456,558,96,34,'MENU','MENU')
 btn(1250,604,72,35,'R','RED',C.red); btn(1327,604,72,35,'G','GREEN',C.green); btn(1404,604,72,35,'Y','YELLOW',C.yellow); btn(1481,604,72,35,'B','BLUE',C.blue)
 btn(1250,651,96,35,'PLAY','PLAY'); btn(1353,651,96,35,'PAUSE','PAUSE'); btn(1456,651,96,35,'STOP','STOP')
 btn(1250,690,96,35,'REPLAY','REPLAY'); btn(1353,690,96,35,'AM/PM','PERIOD'); btn(1456,690,96,35,'EXIT','EXIT')
 text(1250,745,300,25,'VOL '..(muted and 'MUTE' or volume..'%')..'   |   CH '..string.format('%02d',row),20,C.accent,'center',true)
 rect(1270,782,260,6,C.line); rect(1270,782,260*(muted and 0 or volume)/100,6,C.accent)
 text(1250,798,300,22,'H: inicio  /  E: EPG  /  B: ayuda',14,C.muted,'center')
end
local function artwork(x,y,w,h,i)
 local a=colors[i]; rect(x,y,w,h,a)
 for j=1,7 do local k=j/10; rect(x+w*(j-1)/7,y,w/7+1,h,{px(a[1]*(1-k*.45)),px(a[2]*(1-k*.45)),px(a[3]*(1-k*.45))}) end
 -- Original geometric channel illustrations; no third-party logos.
 if i==1 then for j=1,5 do rect(x+w*.56,y+h*(.13+j*.12),w*(.08+j*.035),h*.035,C.white) end; rect(x+w*.50,y+h*.25,w*.025,h*.58,C.white)
 elseif i==2 then rect(x+w*.52,y+h*.19,w*.38,h*.63,{18,91,76}); rect(x+w*.70,y+h*.19,w*.012,h*.63,C.white); box(x+w*.53,y+h*.20,w*.36,h*.61,{18,91,76},C.white); rect(x+w*.70,y+h*.21,w*.012,h*.58,C.white)
 elseif i==3 then for j=1,8 do rect(x+w*(.50+j*.045),y+h*(.78-(j%4)*.13),w*.025,h*(.12+(j%4)*.13),C.white) end
 else for j=1,6 do rect(x+w*(.51+j*.055),y+h*(.20+(j%3)*.09),w*.025,h*(.55-(j%3)*.17),C.white) end end
end
local function draw()
 local w,h=canvas:attrSize(); if not w or w<=0 then w=1600 end; if not h or h<=0 then h=900 end; sx=w/1600;sy=h/900;fs=math.min(sx,sy)
 canvas:clear(); rect(0,0,1600,900,C.bg)
 rect(0,0,1600,96,C.panel); rect(0,94,1600,2,C.line)
 text(32,12,350,42,'VISION  /  TV',34,C.white,'left',true); text(34,55,340,23,'TELEVISION DIGITAL INTERACTIVA',15,C.accent)
 local tabs={{'INICIO','HOME'},{'GUIA EPG','GUIDE'},{'TV','TV'},{'FAVORITOS','FAVORITES'},{'AJUSTES','MENU'}}
 for i,v in ipairs(tabs) do local x=390+(i-1)*155; if mode==v[2] then rect(x,23,147,48,C.sel) end; text(x,23,147,48,v[1],19,mode==v[2] and C.accent or C.muted,'center',true) end
 text(1232,20,340,50,'ISDB-Tb  /  DEMO',20,C.muted,'right',true)
 remote()
 rect(0,846,1600,54,C.panel); text(32,851,720,42,'EVENTO: '..last..'    |    PULSACIONES: '..count,18,C.accent,'left',true); text(770,851,795,42,status,17,C.muted,'right')
 local p=catalog[block][row][col]
 if mode=='OFF' then text(32,300,1175,100,'MODO DE ESPERA',50,C.white,'center',true); text(32,410,1175,55,'P: encender el servicio interactivo',26,C.muted,'center')
 elseif mode=='HOME' or mode=='FAVORITES' then
  artwork(32,116,1175,320,row); rect(32,116,575,320,{17,27,42}); text(56,136,535,38,'CANAL DESTACADO  /  0'..row,20,C.accent,'left',true); text(56,185,535,83,channels[row],60,C.white,'left',true); text(56,272,535,40,p[1]..'  |  '..p[2],26,C.white); text(56,318,535,40,'Programacion de demostracion',20,C.muted); box(56,375,310,42,C.sel,C.accent); text(56,375,310,42,'OK  /  VER CANAL',21,C.white,'center',true)
  text(32,448,1175,40,mode=='FAVORITES' and 'MIS FAVORITOS  /  F PARA MARCAR' or 'TUS CANALES  /  SELECCION RAPIDA',25,C.white,'left',true)
  for i=1,4 do local x=32+(i-1)*297; box(x,500,284,182,C.panel,i==row and C.accent or C.line); artwork(x+5,505,274,112,i); text(x+10,620,260,31,'0'..i..'  '..channels[i],23,C.white,'left',true); text(x+10,653,260,20,favorites[i] and 'FAVORITO' or 'CANAL DEMO',14,favorites[i] and C.accent or C.muted) end
  text(32,708,1175,40,'E: abrir guia   |   F: favoritos   |   OK: reproducir',22,C.muted)
  box(32,764,1175,66,C.panel); text(48,772,1135,45,'4 canales  /  24 programas  /  2 franjas  /  NCL + Lua',20,C.accent)
 elseif mode=='TV' then
  text(32,107,1175,40,'CANAL 0'..row..'  /  '..channels[row]..'  |  '..(paused and 'PAUSA SOLICITADA' or playing==0 and 'DETENIDO' or 'REPRODUCCION SOLICITADA'),24,C.accent,'left',true)
  -- NCL video rectangle: 2% left, 17% top, 73.4% width, 62% height.
  box(32,153,1174,558,C.panel,C.line)
  text(52,325,1130,65,'CONTENIDO AUDIOVISUAL',34,C.white,'center',true); text(52,402,1130,55,'Clip academico del canal. Si termino, pulse REPLAY.',23,C.muted,'center')
  text(32,724,1175,38,p[1]..'  |  '..start[block][col]..' - '..finish[block][col]..'  |  EPG simulada',25,C.white,'left',true)
  text(32,768,1175,45,'R: guia   /   K: pausa   /   J: play   /   T: stop   /   CH+/-: cambiar canal',18,C.muted)
 elseif mode=='MENU' or mode=='HELP' then
  box(32,116,1175,714,C.panel); text(55,138,1130,65,mode=='MENU' and 'AJUSTES DEL SERVICIO' or 'AYUDA / CONTROL REMOTO',40,C.accent,'left',true)
  local lines=mode=='MENU' and {'Volumen solicitado: '..volume..'%  |  Silencio: '..(muted and 'SI' or 'NO'),'U / D: subir y bajar volumen; M: silencio.','F: marcar o quitar favorito del canal seleccionado.','I: fuente de contenidos: MP4 de demostracion.','P: espera virtual; no apaga el equipo.','Volumen y transporte dependen del soporte del reproductor.'} or {'Flechas: navegar  |  ENTER: ver canal','H: inicio  |  E/R: guia  |  G/V: informacion  |  B: ayuda','1-4: canales  |  5/6: manana/tarde  |  0/L: ultimo canal','7/F: favorito  |  8/V: informacion  |  9/B: ayuda','C/X: CH+/CH-  |  U/D: VOL+/VOL-  |  M: silencio','J: play  |  K: pausa  |  T: stop  |  W: repetir','P: espera  |  I: fuente  |  S: ajustes  |  Q: salir a inicio'}
  for i,v in ipairs(lines) do text(56,225+(i-1)*70,1115,55,v,23,C.white) end
 else
  text(32,111,570,42,'GUIA DE PROGRAMACION',29,C.white,'left',true); btn(795,115,195,38,'5 / MANANA','AM',block==1 and C.sel or C.card); btn(1000,115,207,38,'6 / TARDE','PM',block==2 and C.sel or C.card)
  text(32,177,215,42,'SERVICIO',18,C.muted,'left',true)
  for j=1,3 do text(253+(j-1)*321,177,315,42,start[block][j]..' - '..finish[block][j],20,C.muted,'center',true) end
  for i=1,4 do local y=229+(i-1)*88; rect(32,y,214,80,C.panel); rect(32,y,5,80,row==i and C.accent or colors[i]); text(45,y+3,192,39,'0'..i..'  '..channels[i],23,C.white,'left',true); text(45,y+45,192,25,favorites[i] and 'FAVORITO' or 'SERVICIO DEMO',14,C.muted)
   for j=1,3 do local x=253+(j-1)*321; local sel=i==row and j==col; box(x,y,315,80,sel and C.sel or C.card,sel and C.accent or C.line); text(x+12,y+7,291,34,catalog[block][i][j][1],24,C.white,'left',sel); text(x+12,y+43,291,26,catalog[block][i][j][2],17,C.muted) end
  end
  box(32,593,1175,237,C.panel); rect(32,593,5,237,C.accent); text(52,610,1130,52,p[1],38,C.accent,'left',true); text(52,665,1130,34,'CANAL 0'..row..' / '..channels[row]..'  |  '..start[block][col]..' - '..finish[block][col]..'  |  60 MIN',20,C.muted); text(52,706,1130,40,p[3],24,C.white); text(52,765,1130,40,mode=='INFO' and ('GENERO: '..p[2]..' /  HORARIO Y CLIP DE DEMOSTRACION') or 'OK: ver canal  |  G: detalles  |  F: favorito',19,C.accent)
 end
 canvas:flush()
end
local function pulse(label)
 local ok=pcall(function() event.post('out',{class='ncl',type='presentation',action='start',label=label}); event.post('out',{class='ncl',type='presentation',action='stop',label=label}) end)
 if not ok then status='El motor rechazo el evento multimedia.' end
end
local function stopvideo() if playing~=0 then local n=playing; playing=0; pulse('stop'..n) end; paused=false end
local function volumeapply() if playing~=0 then pulse('vol'..playing..'_'..(muted and 0 or volume)) end end
local function openvideo() stopvideo(); mode='TV'; playing=row; paused=false; status='Solicitud de video del canal 0'..row; draw(); pulse('play'..row); volumeapply() end
local function change(n) if n~=row then previous=row; row=n end; if mode=='TV' then openvideo() else status='Canal seleccionado 0'..row end end
local function wrap(n) return ((n-1)%4)+1 end
local A={CURSOR_UP='UP',UP='UP',CURSOR_DOWN='DOWN',DOWN='DOWN',CURSOR_LEFT='LEFT',LEFT='LEFT',CURSOR_RIGHT='RIGHT',RIGHT='RIGHT',ENTER='OK',OK='OK',RETURN='OK',R='RED',RED='RED',BACK='RED',BACKSPACE='RED',ESCAPE='EXIT',EXIT='EXIT',G='GREEN',GREEN='GREEN',Y='YELLOW',YELLOW='YELLOW',B='BLUE',BLUE='BLUE',H='HOME',HOME='HOME',E='GUIDE',GUIDE='GUIDE',V='INFO',INFO='INFO',S='MENU',MENU='MENU',P='POWER',POWER='POWER',I='INPUT',INPUT='INPUT',Q='EXIT',F='FAV',L='LAST',C='CHUP',CHANNEL_UP='CHUP',CHANNEL_PLUS='CHUP',X='CHDOWN',CHANNEL_DOWN='CHDOWN',CHANNEL_MINUS='CHDOWN',U='VOLUP',VOLUME_UP='VOLUP',VOLUME_PLUS='VOLUP',D='VOLDOWN',VOLUME_DOWN='VOLDOWN',VOLUME_MINUS='VOLDOWN',M='MUTE',MUTE='MUTE',J='PLAY',PLAY='PLAY',K='PAUSE',PAUSE='PAUSE',T='STOP',STOP='STOP',W='REPLAY',N='PERIOD'}
for i=0,9 do A[tostring(i)]='NUM'..i end
local function go(m,s) stopvideo(); mode=m; status=s end
local function process(k)
 local a=A[k] or ''; last=k; active=a; count=count+1
 if a=='POWER' then if mode=='OFF' then go('HOME','Servicio encendido') else go('OFF','Espera virtual') end
 elseif mode=='OFF' then status='Pulse P para encender'
 elseif a=='OK' or a=='REPLAY' then openvideo(); return
 elseif a=='PLAY' then if playing~=0 and paused then pulse('resume'..playing); paused=false;status='Reanudacion solicitada' else openvideo();return end
 elseif a=='PAUSE' then if playing~=0 then if paused then pulse('resume'..playing);paused=false;status='Reanudacion solicitada' else pulse('pause'..playing);paused=true;status='Pausa solicitada' end else status='Abra primero un canal' end
 elseif a=='STOP' then stopvideo(); status='Reproduccion detenida'
 elseif a=='VOLUP' or a=='VOLDOWN' or a=='MUTE' then if a=='MUTE' then muted=not muted else volume=math.max(0,math.min(100,volume+(a=='VOLUP' and 10 or -10))); muted=false end; volumeapply(); status='Volumen solicitado: '..(muted and '0%' or volume..'%')
 elseif a=='HOME' or a=='EXIT' then go('HOME','Pantalla de inicio')
 elseif a=='RED' or a=='GUIDE' then go('GUIDE','Guia de programacion')
 elseif a=='GREEN' or a=='INFO' or a=='NUM8' then go('INFO','Informacion del programa')
 elseif a=='BLUE' or a=='NUM9' then go('HELP','Ayuda de navegacion')
 elseif a=='YELLOW' then go('HOME','Inicio restaurado');row,col,block=1,1,1
 elseif a=='MENU' or a=='INPUT' then go('MENU','Fuente: clips MP4 de demostracion')
 elseif a=='FAV' or a=='NUM7' then favorites[row]=not favorites[row];go('FAVORITES',favorites[row] and 'Favorito guardado en esta sesion' or 'Favorito eliminado')
 elseif a=='LAST' or a=='NUM0' then change(previous)
 elseif a=='CHUP' then change(wrap(row+1)) elseif a=='CHDOWN' then change(wrap(row-1))
 elseif a=='NUM1' or a=='NUM2' or a=='NUM3' or a=='NUM4' then change(tonumber(string.sub(a,4)))
 elseif a=='NUM5' or a=='NUM6' or a=='PERIOD' then go('GUIDE','Franja actualizada');block=a=='NUM5' and 1 or a=='NUM6' and 2 or 3-block;col=1
 elseif a=='UP' or a=='DOWN' or a=='LEFT' or a=='RIGHT' then
  if mode=='HOME' or mode=='FAVORITES' or mode=='TV' then change(wrap(row+((a=='UP' or a=='LEFT') and -1 or 1)))
  else mode='GUIDE'; if a=='UP' then change(math.max(1,row-1)) elseif a=='DOWN' then change(math.min(4,row+1)) elseif a=='LEFT' then col=math.max(1,col-1) else col=math.min(3,col+1) end; status='Seleccion actualizada' end
 else status='Tecla no asignada: '..k end
 draw()
end
event.register(function(e) if e.class=='key' and e.type=='press' then process(string.upper(tostring(e.key))) end end)
draw()
