local composer = require("composer")
local scene = composer.newScene()

local widget = require("widget")
local physics = require("physics")

local elements = {}
local tarelka
local tarelkaOccupied = false
local GAP = -20 -- Отрицательный зазор между элементами для наложения

local function push1()
    physics.start()
    -- Останавливаем физику перед переходом на другую сцену
    physics.stop()
    -- Переключаемся на сцену "Scene1" с эффектом "fade" и временем 500 мс
    composer.gotoScene("Scene1", {effect = "fade", time = 500})
end


local function resetScene()
    for _, element in pairs(elements) do
        element.x = element.originalX
        element.y = element.originalY
        if not element.isBodyActive then
            physics.addBody(element, "dynamic", {isSensor = true})
        end
        element:addEventListener("touch", element.touchListener)
    end
    tarelkaOccupied = false
end

local function createDraggable(item)
    local function onDrag(event)
        if (event.phase == "began") then
            display.currentStage:setFocus(item)
            item.touchOffsetX = event.x - item.x
            item.touchOffsetY = event.y - item.y
        elseif (event.phase == "moved") then
            if item.touchOffsetX and item.touchOffsetY then
                item.x = event.x - item.touchOffsetX
                item.y = event.y - item.touchOffsetY
            end
        elseif (event.phase == "ended" or event.phase == "cancelled") then
            display.currentStage:setFocus(nil)

            local function checkOverlap(target)
                return math.abs(item.x - target.x) < target.contentWidth / 2 and
                       math.abs(item.y - target.y) < target.contentHeight / 2
            end

            local fixed = false

            if checkOverlap(tarelka) and not tarelkaOccupied then
                item.x = tarelka.x
                item.y = tarelka.y - (tarelka.contentHeight / 2.5 + item.contentHeight / 2 + -23)
                item:removeEventListener("touch", onDrag)
                if item.isBodyActive then
                    physics.removeBody(item)
                end
                tarelkaOccupied = true
                fixed = true
            else
                for _, target in pairs(elements) do
                    if target ~= item and checkOverlap(target) then
                        item.x = target.x
                        item.y = target.y - (target.contentHeight / 2 + item.contentHeight / 2 + GAP)
                        item:removeEventListener("touch", onDrag)
                        if item.isBodyActive then
                            physics.removeBody(item)
                        end
                        fixed = true
                        break
                    end
                end
            end

            if not fixed then
                item.x = event.xStart - item.touchOffsetX
                item.y = event.yStart - item.touchOffsetY
            end
        end
        return true
    end
    item.touchListener = onDrag
    item:addEventListener("touch", onDrag)
end

local function checkBurger()
    local correctOrder = {"bulkadown", "leaf", "pikles", "kotleta", "tomato", "bulkaup"}
    local yValues = {}

    for _, element in pairs(elements) do
        table.insert(yValues, {id = element.id, y = element.y})
    end
    table.sort(yValues, function(a, b) return a.y > b.y end) -- Сортировка от нижнего к верхнему

    for i, v in ipairs(yValues) do
        if v.id ~= correctOrder[i] then
            return false
        end
    end

    return #yValues == #correctOrder
end

local function checkBurgerCompletion()
    local allElementsPlaced = true
    for _, element in pairs(elements) do
        if element.x == element.originalX and element.y == element.originalY then
            allElementsPlaced = false
            break
        end
    end

    if not allElementsPlaced then
        local message = display.newText("Сначала разместите все ингредиенты", display.contentCenterX, display.contentCenterY, native.systemFontBold, 24)
        timer.performWithDelay(2000, function() message:removeSelf() end)
    elseif checkBurger() then
        composer.showOverlay("WinOverlay2", {isModal = true, effect = "fade", time = 500})
    else
        composer.showOverlay("LoseOverlay2", {isModal = true, effect = "fade", time = 500})
    end
end

function scene:create(event)
    local sceneGroup = self.view

    -- Перемещаем physics.start() в самое начало
    physics.start()
    physics.setGravity(0, 0)

    display.setDefault("background", 0.6, 0.6, 0.6)

    local ButtonGoHome = widget.newButton{
        defaultFile = "gohome.png",
        width = 70,
        height = 50,
        x = -70,
        y = 35,
        onEvent = push1
    }

    local ButtonCheck = widget.newButton{
        defaultFile = "done.png",
        width = 70,
        height = 50,
        x = 550,
        y = 35,
        onPress = checkBurgerCompletion
    }

    local bg = display.newImageRect("bg2.png", 720, 320)
    bg.x = 245
    bg.y = 160

    tarelka = display.newImageRect("tarelka.png", 160, 50)
    tarelka.x = 240
    tarelka.y = 250
    physics.addBody(tarelka, "static")
    tarelka.isSensor = true

    local bulkadown = display.newImageRect("bulka.png", 100, 35)
    bulkadown.x = 400
    bulkadown.y = 180
    bulkadown.originalX = bulkadown.x
    bulkadown.originalY = bulkadown.y
    physics.addBody(bulkadown, "dynamic", {isSensor = true})
    bulkadown.id = "bulkadown"
    createDraggable(bulkadown)

    local kotleta = display.newImageRect("kotleta.png", 100, 35)
    kotleta.x = 295
    kotleta.y = 180
    kotleta.originalX = kotleta.x
    kotleta.originalY = kotleta.y
    physics.addBody(kotleta, "dynamic", {isSensor = true})
    kotleta.id = "kotleta"
    createDraggable(kotleta)

    local bulkaup = display.newImageRect("bulkaup.png", 100, 35)
    bulkaup.x = 510
    bulkaup.y = 180
    bulkaup.originalX = bulkaup.x
    bulkaup.originalY = bulkaup.y
    physics.addBody(bulkaup, "dynamic", {isSensor = true})
    bulkaup.id = "bulkaup"
    createDraggable(bulkaup)

    local pikles = display.newImageRect("pikles.png", 70, 20)
    pikles.x = -20
    pikles.y = 180
    pikles.originalX = pikles.x
    pikles.originalY = pikles.y
    physics.addBody(pikles, "dynamic", {isSensor = true})
    pikles.id = "pikles"
    createDraggable(pikles)

    local tomato = display.newImageRect("tomato.png", 70, 20)
    tomato.x = 60
    tomato.y = 180
    tomato.originalX = tomato.x
    tomato.originalY = tomato.y
    physics.addBody(tomato, "dynamic", {isSensor = true})
    tomato.id = "tomato"
    createDraggable(tomato)

    local leaf = display.newImageRect("leaf.png", 130, 35)
    leaf.x = 170
    leaf.y = 180
    leaf.originalX = leaf.x
    leaf.originalY = leaf.y
    physics.addBody(leaf, "dynamic", {isSensor = true})
    leaf.id = "leaf"
    createDraggable(leaf)

    sceneGroup:insert(bg)
    sceneGroup:insert(ButtonGoHome)
    sceneGroup:insert(ButtonCheck)
    sceneGroup:insert(tarelka)
    sceneGroup:insert(bulkadown)
    sceneGroup:insert(leaf)
    sceneGroup:insert(pikles)
    sceneGroup:insert(kotleta)
    sceneGroup:insert(tomato)
    sceneGroup:insert(bulkaup)

    -- Add elements to the elements table
    table.insert(elements, bulkadown)
    table.insert(elements, leaf)
    table.insert(elements, pikles)
    table.insert(elements, kotleta)
    table.insert(elements, tomato)
    table.insert(elements, bulkaup)
end

function scene:show(event)
    local phase = event.phase
    if (phase == "did") then
        composer.removeScene("Scene2")
        -- Показать оверлей-сцену
        composer.showOverlay("Overlay2", {isModal = true, effect = "fade", time = 500})
    end
end

function scene:hide(event)
    local phase = event.phase
    if (phase == "will") then
        physics.start()
        physics.stop()
    end
end

function scene:destroy(event)
    -- Cleanup code here
end

function scene:reset()
    resetScene()
    composer.removeScene("Scene3")
    composer.gotoScene("Scene3", {effect = "fade", time = 500})
end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene
