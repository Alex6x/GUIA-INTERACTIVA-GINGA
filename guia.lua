-- EPG / Television digital interactiva - Ginga NCLua
-- Version 2.0 | Programacion de demostracion (no datos de una emisora).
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
local fila,columna,bloque = 1,1,1
local modo,ultima,accion,activa = 'GUIA','INICIO','Navegacion preparada',''
local eventos = 0
local C={bg={10,18,31},head={15,27,43},panel={18,32,49},cell={25,43,62},alt={21,37,55},line={49,70,91},white={239,247,252},muted={159,182,203},accent={74,218,227},selected={16,91,111},green={54,211,153},red={230,73,86},yellow={246,192,62},blue={64,137,242},dark={10,20,34}}
local W,H,sx,sy,fs=1280,720,1,1,1
local function n(v) return math.floor(v+0.5) end
local function color(c) canvas:attrColor(c[1],c[2],c[3],255) end
local function rect(x,y,w,h,c)
    color(c); canvas:drawRect('fill',n(x*sx),n(y*sy),math.max(1,n(w*sx)),math.max(1,n(h*sy)))
end
local function box(x,y,w,h,c,b)
    rect(x,y,w,h,b or C.line); rect(x+1.5,y+1.5,w-3,h-3,c)
end
local function text(x,y,w,h,t,size,c,align,bold)
    color(c or C.white)
    local f=math.max(8,n(size*fs))
    canvas:attrFont('default',f,'normal',bold and 'bold' or 'normal')
    local xx,yy,ww,hh=n(x*sx),n(y*sy),math.max(1,n(w*sx)),math.max(1,n(h*sy))
    local ok=pcall(function() canvas:drawTextRect(t,xx,yy,ww,hh,align or 'left','center') end)
    if not ok then canvas:drawText(xx,yy,t) end
end
local function pill(x,y,w,h,t,active)
    box(x,y,w,h,active and C.selected or C.alt,active and C.accent or C.line)
    text(x+3,y,w-6,h,t,15,active and C.white or C.muted,'center',active)
end
local function button(x,y,w,h,label,key,base)
    local on=activa==key
    box(x,y,w,h,on and C.selected or (base or C.cell),on and C.accent or C.line)
    text(x+1,y,w-2,h,label,18,C.white,'center',true)
end
local function arrow(x,y,w,h,dir)
    button(x,y,w,h,'',dir)
    local cx,cy=x+w/2,y+h/2
    -- Flechas dibujadas con rectangulos: sin dependencia de fuentes Unicode.
    local col=C.white
    for i=0,5 do
        if dir=='UP' then rect(cx-i,cy-6+i,2*i+2,2,col)
        elseif dir=='DOWN' then rect(cx-i,cy+6-i,2*i+2,2,col)
        elseif dir=='LEFT' then rect(cx-6+i,cy-i,2,2*i+2,col)
        elseif dir=='RIGHT' then rect(cx+6-i,cy-i,2,2*i+2,col) end
    end
    if dir=='UP' or dir=='DOWN' then rect(cx-1,cy-1,3,8,col) else rect(cx-1,cy-1,8,3,col) end
end
local function wrap(t,limit)
    local lines,line={},''
    for word in t:gmatch('%S+') do
        if #line>0 and #line+1+#word>limit then lines[#lines+1]=line; line=word
        else line=line=='' and word or line..' '..word end
    end
    if #line>0 then lines[#lines+1]=line end
    return lines
end
local function draw()
    local aw,ah=canvas:attrSize()
    W=(type(aw)=='number' and aw>0) and aw or 1280
    H=(type(ah)=='number' and ah>0) and ah or 720
    sx,sy=W/1280,H/720; fs=math.min(sx,sy)
    canvas:clear()
    rect(0,0,1280,720,C.bg)
    -- Encabezado
    rect(0,0,1280,91,C.head); rect(0,89,1280,2,C.line)
    box(26,23,52,45,C.selected,C.accent); rect(36,33,32,21,C.dark); rect(47,56,10,3,C.accent)
    text(92,16,670,35,'TV DIGITAL  /  EPG',29,C.white,'left',true)
    text(94,54,675,24,'GUIA ELECTRONICA DE PROGRAMACION',16,C.accent,'left')
    pill(944,23,134,35,'ISDB-Tb',false); pill(1090,23,164,35,'MODO DEMO',true)
    -- Franja de navegacion
    text(28,105,365,32,'PROGRAMACION',21,C.white,'left',true)
    pill(404,106,137,32,'5  MANANA',bloque==1); pill(550,106,137,32,'6  TARDE',bloque==2)
    text(700,106,233,32,'4 CANALES  /  24 PROGRAMAS',13,C.muted,'right')
    local b=bloques[bloque]
    local gx,gy,cw,pw,rh,gap=28,190,190,228,56,6
    text(gx,151,cw,30,'CANAL / SERVICIO',15,C.muted,'left',true)
    for j=1,3 do
        local x=gx+cw+gap+(j-1)*(pw+gap)
        text(x+8,151,pw-16,30,b.horas[j]..' - '..b.fin[j],16,C.muted,'center',true)
    end
    for i=1,4 do
        local y=gy+(i-1)*(rh+gap)
        rect(gx,y,cw,rh,C.alt)
        rect(gx,y,4,rh,fila==i and C.accent or C.line)
        text(gx+10,y+4,35,rh-8,canales[i][1],19,C.accent,'center',true)
        text(gx+51,y+3,cw-58,rh-6,canales[i][2],19,C.white,'left',true)
        for j=1,3 do
            local x=gx+cw+gap+(j-1)*(pw+gap)
            local sel=i==fila and j==columna
            if sel then box(x,y,pw,rh,C.selected,C.accent); rect(x,y,4,rh,C.accent)
            else rect(x,y,pw,rh,C.cell) end
            text(x+12,y+4,pw-24,27,b.datos[i][j][1],20,C.white,'left',sel)
            text(x+12,y+31,pw-24,18,b.datos[i][j][2],13,sel and C.white or C.muted)
        end
    end
    -- Panel de detalle
    local p=b.datos[fila][columna]
    box(28,450,892,180,C.panel,C.line); rect(28,450,4,180,C.accent)
    if modo=='AYUDA' then
        text(45,462,845,26,'AYUDA DE NAVEGACION',23,C.accent,'left',true)
        text(45,497,845,24,'Flechas: mover seleccion   |   ENTER / G: ver informacion',18,C.white)
        text(45,524,845,24,'R: volver   |   Y: inicio   |   B: ayuda   |   5 / 6: franja',18,C.white)
        text(45,551,845,24,'1 - 4: seleccionar canal. Mando visual sincronizado con teclado.',16,C.muted)
    else
        text(45,462,690,32,p[1],27,C.accent,'left',true)
        pill(748,464,154,29,p[2],false)
        text(45,502,845,24,'CANAL '..canales[fila][1]..' / '..canales[fila][2]..'    |    '..b.horas[columna]..' - '..b.fin[columna]..'    |    60 MIN',16,C.muted)
        local msg=modo=='DETALLE' and p[3] or 'Pulsa OK / ENTER o G para consultar la sinopsis del programa.'
        local lines=wrap(msg,83)
        for i,line in ipairs(lines) do text(45,534+(i-1)*22,845,23,line,18,C.white) end
    end
    rect(45,587,858,1,C.line)
    text(45,596,855,22,'ESTADO: '..accion,15,C.green,'left',true)
    -- Mando virtual: representa y resalta las teclas realmente recibidas.
    box(944,103,310,527,C.panel,C.line)
    text(963,115,272,27,'MANDO REMOTO',21,C.white,'center',true)
    text(963,144,272,21,'Control mediante teclado',14,C.muted,'center')
    rect(965,174,268,1,C.line)
    local bx,by,bw,bh=1059,192,80,52
    arrow(bx,by,bw,bh,'UP'); arrow(bx-84,by+56,bw,bh,'LEFT')
    button(bx,by+56,bw,bh,'OK','OK',C.selected); arrow(bx+84,by+56,bw,bh,'RIGHT')
    arrow(bx,by+112,bw,bh,'DOWN')
    text(967,362,264,20,'TECLAS DE FUNCION',13,C.muted,'center',true)
    local colors={C.red,C.green,C.yellow,C.blue}
    local keys={'RED','GREEN','YELLOW','BLUE'}; local labels={'R','G','Y','B'}
    local names={'Volver','Info','Inicio','Ayuda'}
    for i=1,4 do
        local x=966+(i-1)*68
        button(x,389,62,35,labels[i],keys[i],colors[i])
        text(x,426,62,21,names[i],13,C.muted,'center')
    end
    text(966,458,265,22,'ACCESO DIRECTO A CANALES',13,C.muted,'center',true)
    for i=1,4 do button(966+(i-1)*68,483,62,34,tostring(i),'CH'..i) end
    button(966,534,129,35,'5  AM','AM'); button(1102,534,129,35,'6  PM','PM')
    text(963,583,272,28,'OK = ENTER',15,C.accent,'center',true)
    -- Telemetria inferior
    rect(0,650,1280,70,C.head); rect(0,650,1280,1,C.line)
    rect(28,672,9,9,C.green)
    text(45,661,395,30,'NCLua  /  ULTIMA TECLA: '..ultima,15,C.white,'left',true)
    text(460,661,300,30,'EVENTOS RECIBIDOS: '..eventos,15,C.accent,'center',true)
    text(790,661,462,30,'CANAL '..canales[fila][1]..'  |  POS '..fila..':'..columna..'  |  '..b.nombre,15,C.muted,'right')
    canvas:flush()
end
local aliases={CURSOR_UP='UP',UP='UP',CURSOR_DOWN='DOWN',DOWN='DOWN',CURSOR_LEFT='LEFT',LEFT='LEFT',CURSOR_RIGHT='RIGHT',RIGHT='RIGHT',ENTER='OK',OK='OK',RETURN='OK',RED='RED',R='RED',BACK='RED',BACKSPACE='RED',GREEN='GREEN',G='GREEN',YELLOW='YELLOW',Y='YELLOW',BLUE='BLUE',B='BLUE',['1']='CH1',['2']='CH2',['3']='CH3',['4']='CH4',['5']='AM',['6']='PM'}
local function process(key)
    ultima=key; eventos=eventos+1; activa=aliases[key] or ''
    local a=activa
    if a=='UP' or a=='DOWN' or a=='LEFT' or a=='RIGHT' then
        if a=='UP' then fila=math.max(1,fila-1) elseif a=='DOWN' then fila=math.min(4,fila+1)
        elseif a=='LEFT' then columna=math.max(1,columna-1) else columna=math.min(3,columna+1) end
        modo='GUIA'; accion='Seleccion de programa'
    elseif a=='OK' or a=='GREEN' then modo='DETALLE'; accion='Informacion consultada'
    elseif a=='RED' then modo='GUIA'; accion='Regreso a la guia'
    elseif a=='YELLOW' then fila,columna,bloque=1,1,1; modo='GUIA'; accion='Inicio restaurado'
    elseif a=='BLUE' then modo='AYUDA'; accion='Ayuda abierta'
    elseif a=='AM' or a=='PM' then bloque=a=='AM' and 1 or 2; columna=1; modo='GUIA'; accion='Franja actualizada'
    elseif a:match('^CH[1-4]$') then fila=tonumber(a:sub(3)); modo='GUIA'; accion='Canal seleccionado'
    else accion='Tecla recibida sin funcion asignada' end
    draw()
end
local function handler(e)
    if e.class=='key' and e.type=='press' then process(string.upper(tostring(e.key)))
    elseif e.class=='ncl' and e.type=='presentation' and e.action=='start' then draw() end
end
event.register(handler)
draw()
