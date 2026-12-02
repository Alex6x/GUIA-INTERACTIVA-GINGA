-- EPG Studio v3 | NCLua | catalogo de demostracion
local event = event or require('event')
local canales = {
    {'01','Noticias','INFORMACION'}, {'02','Deportes','DEPORTES'},
    {'03','Educacion','CULTURA'}, {'04','Variedades','ENTRETENIMIENTO'}
}
local bloques = {
    {nombre='MANANA', horas={'08:00','09:00','10:00'}, fin={'09:00','10:00','11:00'}, datos={
        {{'Noticias','Actualidad','Resumen de noticias nacionales e internacionales.'}, {'Actualidad','Analisis','Entrevistas y analisis de los acontecimientos del dia.'}, {'Documental','Documental','Naturaleza, biodiversidad y exploracion del planeta.'}},
        {{'Deportes','Deportes','Resultados, competencias y novedades deportivas.'}, {'Tecnologia','Innovacion','Innovacion digital, redes y telecomunicaciones.'}, {'Entrevistas','Conversacion','Conversaciones con especialistas y protagonistas.'}},
        {{'Educacion','Aprendizaje','Contenido educativo para estudiantes y familias.'}, {'Cultura','Cultura','Arte, historia y patrimonio cultural.'}, {'Ciencia','Ciencia','Investigacion y avances cientificos.'}},
        {{'Musica','Musica','Seleccion de artistas y contenidos musicales.'}, {'Cine','Cine','Programacion cinematografica de la manana.'}, {'Reportajes','Reportaje','Historias y reportajes de interes general.'}}
    }},
    {nombre='TARDE', horas={'14:00','15:00','16:00'}, fin={'15:00','16:00','17:00'}, datos={
        {{'En directo','Actualidad','Resumen informativo de media tarde.'}, {'Economia','Analisis','Mercados, economia y actividades productivas.'}, {'Debate','Opinion','Dialogo sobre temas de interes publico.'}},
        {{'Futbol','Deportes','Analisis de partidos y competencias de futbol.'}, {'Atletismo','Deportes','Disciplinas, atletas y competencias.'}, {'Motor','Deportes','Actualidad del deporte automovilistico.'}},
        {{'Matematica','Aprendizaje','Resolucion de problemas y pensamiento logico.'}, {'Historia','Cultura','Hechos historicos y patrimonio de la humanidad.'}, {'Astronomia','Ciencia','Exploracion espacial y fenomenos astronomicos.'}},
        {{'Series','Ficcion','Seleccion de historias de ficcion televisiva.'}, {'Concierto','Musica','Presentaciones y espectaculos musicales.'}, {'Magazine','Variedades','Conversaciones, cultura y entretenimiento.'}}
    }}
}
local row,col,block=1,1,1
local mode,last,active,count='GUIDE','INICIO','',0
local status='Seleccione un programa'
local C={bg={10,18,29},panel={19,32,46},cell={25,43,59},line={51,72,88},white={243,249,251},muted={155,180,197},accent={54,221,208},sel={16,86,94},red={190,55,67},green={27,145,100},yellow={170,122,26},blue={49,94,187}}
local sx,sy,fs=1,1,1
local function px(v) return math.floor(v+0.5) end
local function color(c) canvas:attrColor(c[1],c[2],c[3],255) end
local function rect(x,y,w,h,c) color(c); canvas:drawRect('fill',px(x*sx),px(y*sy),px(w*sx),px(h*sy)) end
local function box(x,y,w,h,c,b) rect(x,y,w,h,b or C.line); rect(x+2,y+2,w-4,h-4,c) end
local function text(x,y,w,h,t,size,c,align,bold)
 color(c or C.white); canvas:attrFont('default',math.max(8,px(size*fs)),'normal',bold and 'bold' or 'normal')
 canvas:drawTextRect(t,px(x*sx),px(y*sy),px(w*sx),px(h*sy),align or 'left','center')
end
local function btn(x,y,w,h,t,k,c)
 local selected=active==k
 box(x,y,w,h,selected and C.sel or (c or C.cell),selected and C.accent or C.line)
 if t~='' then text(x+3,y,w-6,h,t,19,C.white,'center',true) end
end
local function arrow(x,y,d)
 btn(x,y,72,49,'',d)
 local cx,cy=x+36,y+24
 for i=0,7 do
  if d=='UP' then rect(cx-i,cy-7+i,2*i+2,2,C.white)
  elseif d=='DOWN' then rect(cx-i,cy+7-i,2*i+2,2,C.white)
  elseif d=='LEFT' then rect(cx-7+i,cy-i,2,2*i+2,C.white)
  else rect(cx+7-i,cy-i,2,2*i+2,C.white) end
 end
end
local function remote()
 box(966,102,288,534,C.panel)
 text(980,114,260,29,'MANDO REMOTO',21,C.white,'center',true)
 text(980,145,260,22,'Teclado / control visual',14,C.muted,'center')
 arrow(1074,185,'UP'); arrow(997,240,'LEFT'); btn(1074,240,72,49,'OK','OK',C.sel); arrow(1151,240,'RIGHT'); arrow(1074,295,'DOWN')
 text(980,356,260,22,'FUNCIONES',14,C.muted,'center',true)
 btn(983,385,60,35,'R','RED',C.red); btn(1046,385,60,35,'G','GREEN',C.green); btn(1109,385,60,35,'Y','YELLOW',C.yellow); btn(1172,385,60,35,'B','BLUE',C.blue)
 text(983,420,60,20,'Guia',13,C.muted,'center'); text(1046,420,60,20,'Info',13,C.muted,'center'); text(1109,420,60,20,'Inicio',13,C.muted,'center'); text(1172,420,60,20,'Ayuda',13,C.muted,'center')
 text(980,456,260,21,'CANALES / ACCESO DIRECTO',14,C.muted,'center',true)
 for i=1,4 do btn(983+(i-1)*63,483,60,36,tostring(i),'CH'..i) end
 btn(983,538,123,36,'5 AM','AM'); btn(1110,538,122,36,'6 PM','PM')
 text(980,591,260,26,'ENTER = VER CANAL',15,C.accent,'center',true)
end
local function draw()
 local w,h=canvas:attrSize(); if not w or w<=0 then w=1280 end; if not h or h<=0 then h=720 end
 sx=w/1280; sy=h/720; fs=math.min(sx,sy)
 canvas:clear(); rect(0,0,1280,720,C.bg)
 rect(0,0,1280,88,C.panel); rect(0,86,1280,2,C.accent)
 text(26,14,720,35,'EPG STUDIO  /  TV DIGITAL',30,C.white,'left',true)
 text(28,50,900,24,'GINGA-NCL    /    TELEVISION INTERACTIVA',15,C.accent)
 box(1030,21,224,40,C.cell); text(1030,21,224,40,'ISDB-Tb  |  DEMO',17,C.white,'center',true)
 local b=bloques[block]; local p=b.datos[row][col]
 -- Always draw the controls before optional programme information.
 remote()
 rect(0,650,1280,70,C.panel); rect(0,650,1280,1,C.line)
 text(28,659,525,40,'EVENTO: '..last,16,C.accent,'left',true)
 text(550,659,265,40,'PULSACIONES: '..count,16,C.white,'center',true)
 text(826,659,425,40,'CANAL '..canales[row][1]..'  |  '..mode,16,C.muted,'right')
 if mode=='TV' then
  text(28,101,905,30,'CANAL '..canales[row][1]..' / '..canales[row][2],23,C.white,'left',true)
  -- Region reserved for MP4 media declared in NCL (zIndex 2).
  box(28,142,912,420,C.panel,C.accent)
  text(48,260,870,45,'CONTENIDO AUDIOVISUAL DE DEMOSTRACION',22,C.muted,'center',true)
  text(48,312,870,28,'Si no aparece el video, pruebe prueba_video.ncl.',16,C.muted,'center')
  text(28,570,912,28,'Clip del canal  |  EPG: '..p[1]..'  '..b.horas[col]..' - '..b.fin[col],21,C.accent,'left',true)
  text(28,602,912,31,'R: volver a la guia   |   OK: repetir clip   |   1-4: cambiar canal',16,C.white)
 else
  text(28,103,405,30,'PROGRAMACION DEL DIA',23,C.white,'left',true)
  btn(510,105,143,34,'5 MANANA','AM',block==1 and C.sel or C.cell)
  btn(662,105,143,34,'6 TARDE','PM',block==2 and C.sel or C.cell)
  text(810,105,130,34,'24 PROGRAMAS',13,C.muted,'right')
  text(28,151,187,28,'SERVICIO',15,C.muted,'left',true)
  for j=1,3 do text(222+(j-1)*242,151,236,28,b.horas[j]..' - '..b.fin[j],16,C.muted,'center',true) end
  for i=1,4 do
   local y=189+(i-1)*59
   rect(28,y,186,53,C.panel); rect(28,y,4,53,row==i and C.accent or C.line)
   text(40,y,36,53,canales[i][1],19,C.accent,'center',true); text(82,y,128,53,canales[i][2],18,C.white,'left',true)
   for j=1,3 do
    local x=222+(j-1)*242; local selected=i==row and j==col
    if selected then box(x,y,236,53,C.sel,C.accent) else rect(x,y,236,53,C.cell) end
    text(x+10,y+3,216,26,b.datos[i][j][1],19,C.white,'left',selected)
    text(x+10,y+28,216,20,b.datos[i][j][2],13,C.muted)
   end
  end
  box(28,438,912,198,C.panel); rect(28,438,4,198,C.accent)
  if mode=='HELP' then
   text(45,450,880,32,'AYUDA / CONTROLES',25,C.accent,'left',true)
   text(45,490,880,27,'Flechas: navegar   |   OK: ver canal   |   G: sinopsis',18,C.white)
   text(45,523,880,27,'R: volver   |   Y: inicio   |   B: ayuda   |   5/6: horario',18,C.white)
  else
   text(45,450,880,35,p[1],27,C.accent,'left',true)
   text(45,487,880,27,'CANAL '..canales[row][1]..' / '..canales[row][2]..'  |  '..b.horas[col]..' - '..b.fin[col]..'  |  60 MIN',16,C.muted)
   text(45,520,880,45,p[3],18,C.white)
   text(45,565,880,25,mode=='INFO' and ('Categoria: '..p[2]..'  |  Programacion simulada') or 'OK: abrir canal   /   G: mas informacion',16,C.accent)
  end
  text(45,602,880,24,status,14,C.muted)
 end
 canvas:flush()
end
local alias={CURSOR_UP='UP',UP='UP',CURSOR_DOWN='DOWN',DOWN='DOWN',CURSOR_LEFT='LEFT',LEFT='LEFT',CURSOR_RIGHT='RIGHT',RIGHT='RIGHT',ENTER='OK',OK='OK',RETURN='OK',RED='RED',R='RED',BACK='RED',BACKSPACE='RED',ESCAPE='RED',GREEN='GREEN',G='GREEN',YELLOW='YELLOW',Y='YELLOW',BLUE='BLUE',B='BLUE',['1']='CH1',['2']='CH2',['3']='CH3',['4']='CH4',['5']='AM',['6']='PM'}
local playing=0
local function post(label,action)
 -- NCLua standard outgoing presentation event. The receiver links are in main.ncl.
 if event.post then
  local ok=pcall(function() event.post('out',{class='ncl',type='presentation',action=action,label=label}) end)
  if not ok then status='Motor: evento multimedia no disponible' end
 else status='Motor: event.post no disponible' end
end
local function stopvideo()
 if playing~=0 then local old=playing; playing=0; post('watch'..old,'stop') end
end
local function openvideo()
 stopvideo(); mode='TV'; playing=row; status='Solicitud de reproduccion'; draw(); post('watch'..row,'start')
end
local function process(k)
 last=k; count=count+1; active=alias[k] or ''; local a=active
 if a=='OK' then openvideo(); return end
 if a=='RED' then stopvideo(); mode='GUIDE'; status='Regreso a la guia'
 elseif a=='YELLOW' then stopvideo(); row,col,block=1,1,1; mode='GUIDE'; status='Inicio restaurado'
 elseif a=='GREEN' then stopvideo(); mode='INFO'; status='Informacion del programa'
 elseif a=='BLUE' then stopvideo(); mode='HELP'; status='Ayuda de navegacion'
 elseif a=='AM' or a=='PM' then stopvideo(); block=a=='AM' and 1 or 2; col=1; mode='GUIDE'; status='Franja actualizada'
 elseif a=='CH1' or a=='CH2' or a=='CH3' or a=='CH4' then
  row=tonumber(string.sub(a,3)); if mode=='TV' then openvideo(); return end; mode='GUIDE'; status='Canal seleccionado'
 elseif a=='UP' or a=='DOWN' or a=='LEFT' or a=='RIGHT' then
  local wasTV=mode=='TV'; if a=='UP' then row=math.max(1,row-1) elseif a=='DOWN' then row=math.min(4,row+1) elseif a=='LEFT' then col=math.max(1,col-1) else col=math.min(3,col+1) end
  if wasTV then openvideo(); return end; mode='GUIDE'; status='Seleccion actualizada'
 end
 draw()
end
event.register(function(e) if e.class=='key' and e.type=='press' then process(string.upper(tostring(e.key))) end end)
draw()
