local composer = require("composer")
local scene = composer.newScene()

local physics

local function push1()
    composer.gotoScene("Scene1")
end

local widget = require("widget")

local function gotoLevel1()
    composer.gotoScene("Scene2")
end

local function gotoLevel2()
    composer.gotoScene("Scene3")
end

local function gotoLevel3()
    composer.gotoScene("Scene4")
end

local function gotoLevel4()
    composer.gotoScene("Scene5")
end

local function gotoLevel5()
    composer.gotoScene("Scene6")
end

function scene:create(event)
    local sceneGroup = self.view

    physics = require("physics")
    physics.start()
    local back = display.newImageRect( "bg_start.png", 720, 390 )
    back.x = 235
    back.y = 125
    display.setDefault( "background", 0, 0, 0 )

    local ButtonGoHome = widget.newButton{
        defaultFile = "gohome.png",
        width = 70,
        height = 50,
        x = -70,
        y = 35,
        onEvent = push1
    }

    local ButtonLevel1 = widget.newButton{
        defaultFile = "1.png",
        width = 100,
        height = 65,
        x = display.contentCenterX - 270,
        y = display.contentCenterY,
        onEvent = gotoLevel1
    }

    local ButtonLevel2 = widget.newButton{
        defaultFile = "2.png",
        width = 100,
        height = 65,
        x = display.contentCenterX - 150,
        y = display.contentCenterY,
        onEvent = gotoLevel2
    }

    local ButtonLevel3 = widget.newButton{
        defaultFile = "3.png",
        width = 100,
        height = 65,
        x = display.contentCenterX + 0,
        y = display.contentCenterY,
        onEvent = gotoLevel3
    }

    local ButtonLevel4 = widget.newButton{
        defaultFile = "4.png",
        width = 100,
        height = 65,
        x = display.contentCenterX + 150,
        y = display.contentCenterY,
        onEvent = gotoLevel4
    }

    local ButtonLevel5 = widget.newButton{
        defaultFile = "5.png",
        width = 100,
        height = 65,
        x = display.contentCenterX + 270,
        y = display.contentCenterY,
        onEvent = gotoLevel5
    }

    sceneGroup:insert(back)
    sceneGroup:insert(ButtonGoHome)
    sceneGroup:insert(ButtonLevel1)
    sceneGroup:insert(ButtonLevel2)
    sceneGroup:insert(ButtonLevel3)
    sceneGroup:insert(ButtonLevel4)
    sceneGroup:insert(ButtonLevel5)
end

scene:addEventListener("create", scene)

return scene
