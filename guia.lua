-- GUIA ELECTRONICA DE PROGRAMACION
-- Proyecto de Television Digital Interactiva
-- Middleware Ginga - NCLua

local fila = 1
local columna = 1
local detalle = false
local ayuda = false
local ultimaTecla = "INICIO"

local canales = {
    "01 | Noticias TV",
    "02 | Deportes TV",
    "03 | Educacion TV",
    "04 | Entretenimiento"
}

local horarios = {
    "08:00 - 09:00",
    "09:00 - 10:00",
    "10:00 - 11:00"
}

local programas = {
    {"Noticias", "Actualidad", "Documental"},
    {"Deportes", "Tecnologia", "Entrevistas"},
    {"Educacion", "Cultura", "Ciencia"},
    {"Musica", "Cine", "Reportajes"}
}

local informacion = {
    {
        "Informacion nacional e internacional.",
        "Analisis de acontecimientos actuales.",
        "Exploracion de la naturaleza y el planeta."
    },
    {
        "Resultados y novedades deportivas.",
        "Innovacion y telecomunicaciones.",
        "Conversaciones con especialistas."
    },
    {
        "Contenido para el aprendizaje.",
        "Arte, historia y patrimonio cultural.",
        "Investigacion y avances cientificos."
    },
    {
        "Seleccion de contenidos musicales.",
        "Programacion cinematografica.",
        "Investigaciones y reportajes especiales."
    }
}

local function rect(x, y, w, h, r, g, b)
    canvas:attrColor(r, g, b, 255)
    canvas:drawRect("fill", x, y, w, h)
end

local function texto(x, y, contenido, tam, r, g, b)
    canvas:attrColor(r, g, b, 255)
    canvas:attrFont("sans", tam, "normal")
    canvas:drawText(x, y, contenido)
end

local function dibujar()

    -- Dimensiones de la pantalla
    local w, h = canvas:attrSize()

    if not w or w < 640 then w = 1280 end
    if not h or h < 360 then h = 720 end

    local margen = math.floor(w * 0.04)
    local anchoCanal = math.floor(w * 0.22)
    local anchoCelda = math.floor(
        (w - 2 * margen - anchoCanal) / 3
    )
    local altoFila = math.floor(h * 0.075)
    local inicioY = math.floor(h * 0.25)

    -- Fondo principal
    rect(0, 0, w, h, 12, 23, 40)

    -- Cabecera
    rect(0, 0, w, 85, 20, 38, 60)

    texto(margen, 15,
        "TV DIGITAL | EPG", 32, 255, 255, 255)

    texto(margen, 52,
        "GUIA INTERACTIVA DE PROGRAMACION",
        18, 80, 210, 230)

    texto(w - 160, 25,
        "ISDB-Tb", 24, 80, 210, 230)

    -- Encabezado de la tabla
    texto(margen, inicioY - 35,
        "CANALES", 20, 160, 190, 210)

    for j = 1, 3 do
        local x = margen + anchoCanal
                  + (j - 1) * anchoCelda

        texto(x + 12, inicioY - 35,
            horarios[j], 18, 160, 190, 210)
    end

    -- Canales y programas
    for i = 1, 4 do

        local y = inicioY + (i - 1) * altoFila

        rect(margen, y,
            anchoCanal - 6, altoFila - 6,
            32, 52, 75)

        texto(margen + 12, y + 12,
            canales[i], 20, 255, 255, 255)

        for j = 1, 3 do

            local x = margen + anchoCanal
                      + (j - 1) * anchoCelda

            if fila == i and columna == j then

                rect(x, y, anchoCelda - 6,
                    altoFila - 6, 65, 220, 230)

                rect(x + 3, y + 3,
                    anchoCelda - 12,
                    altoFila - 12, 15, 115, 140)

            else

                rect(x, y, anchoCelda - 6,
                    altoFila - 6, 40, 59, 80)

            end

            texto(x + 15, y + 12,
                programas[i][j],
                20, 255, 255, 255)

        end
    end

    -- Panel de informacion
    local panelY = math.floor(h * 0.60)

    rect(margen, panelY,
        w - 2 * margen,
        math.floor(h * 0.24),
        24, 43, 63)

    texto(margen + 20, panelY + 12,
        programas[fila][columna],
        28, 80, 220, 230)

    texto(margen + 20, panelY + 48,
        canales[fila] .. " | " .. horarios[columna],
        18, 200, 215, 230)

    if ayuda then

        texto(margen + 20, panelY + 80,
            "Flechas: navegar | ENTER: seleccionar",
            18, 255, 255, 255)

    elseif detalle then

        texto(margen + 20, panelY + 80,
            informacion[fila][columna],
            20, 255, 255, 255)

    else

        texto(margen + 20, panelY + 80,
            "Presione OK para consultar el programa.",
            18, 255, 255, 255)

    end

    -- Botones del mando remoto
    local pie = math.floor(h * 0.88)
    local paso = math.floor(w * 0.22)

    rect(margen, pie, 15, 15, 235, 65, 65)
    texto(margen + 23, pie,
        "Volver", 17, 255, 255, 255)

    rect(margen + paso, pie,
        15, 15, 40, 200, 100)
    texto(margen + paso + 23, pie,
        "Informacion", 17, 255, 255, 255)

    rect(margen + 2 * paso, pie,
        15, 15, 245, 200, 40)
    texto(margen + 2 * paso + 23, pie,
        "Inicio", 17, 255, 255, 255)

    rect(margen + 3 * paso, pie,
        15, 15, 50, 130, 245)
    texto(margen + 3 * paso + 23, pie,
        "Ayuda", 17, 255, 255, 255)

    -- Indicador de eventos
    texto(margen, panelY + 115,
        "Ultima tecla: " .. ultimaTecla,
        16, 150, 185, 205)

    canvas:flush()
end

-- Eventos del mando remoto
local function controlar(evt)

    if evt.class == "ncl"
       and evt.type == "presentation"
       and evt.action == "start" then
        dibujar()
        return
    end

    if evt.class ~= "key"
       or evt.type ~= "press" then
        return
    end

    local tecla = string.upper(tostring(evt.key))
    ultimaTecla = tecla

    if tecla == "UP" or tecla == "CURSOR_UP" then
        fila = math.max(1, fila - 1)
        detalle = false
        ayuda = false

    elseif tecla == "DOWN" or tecla == "CURSOR_DOWN" then
        fila = math.min(4, fila + 1)
        detalle = false
        ayuda = false

    elseif tecla == "LEFT" or tecla == "CURSOR_LEFT" then
        columna = math.max(1, columna - 1)
        detalle = false
        ayuda = false

    elseif tecla == "RIGHT" or tecla == "CURSOR_RIGHT" then
        columna = math.min(3, columna + 1)
        detalle = false
        ayuda = false

    elseif tecla == "ENTER"
        or tecla == "OK"
        or tecla == "GREEN"
        or tecla == "G" then

        detalle = true
        ayuda = false

    elseif tecla == "RED"
        or tecla == "BACK"
        or tecla == "BACKSPACE"
        or tecla == "R" then

        detalle = false
        ayuda = false

    elseif tecla == "YELLOW"
        or tecla == "Y" then

        fila = 1
        columna = 1
        detalle = false
        ayuda = false

    elseif tecla == "BLUE"
        or tecla == "B" then

        ayuda = true
        detalle = false

    end

    dibujar()
end

event.register(controlar)

dibujar()