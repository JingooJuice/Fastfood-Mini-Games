local composer = require("composer");
local scene = composer.newScene()

local myRec, physics
local widget = require("widget")

local function push()
        composer.gotoScene("Scene2");
end

local function exit(event)
        if (event.phase == "began") then
                os.exit()
        end
    end

local function goToLevelSelect()
        composer.gotoScene("LevelSelect")
end
---------------------------------------------------------------------------------
-- BEGINNING OF YOUR IMPLEMENTATION
---------------------------------------------------------------------------------

-- Called when the scene's view does not exist:
function scene:create( event )--сюда все подключается
        local sceneGroup = self.view

        
        local back = display.newImageRect( "bg_start.png", 720, 390 )
        back.x = 235
        back.y = 125
        display.setDefault( "background", 0, 0, 0 )

        --создаем кнопку
        ButtonUp = widget.newButton{
        defaultFile = "gameup.png",
        overFile = "gamedown.png",
        width = 130,
        height = 40,
        x = 235,
        y = 170,
        onEvent = push
    }

        ButtonLvl = widget.newButton{
        defaultFile = "Vibor.png",
        overFile = "Vibor1.png",
        width = 170,
        height = 50,
        x = 235,
        y = 230,
        onEvent = goToLevelSelect
    }

        ButtonEx = widget.newButton{
        defaultFile = "exit.png",
        overFile = "exit1.png",
        width = 100,
        height = 30,
        x = 235,
        y = 290,
        onEvent = exit --функцию надо прописывать до того как исп-ем
    }
        sceneGroup:insert(back)
        sceneGroup:insert(ButtonUp)
        sceneGroup:insert(ButtonLvl)
        sceneGroup:insert(ButtonEx)
        

end

function scene:show(event)--здесь уже все визуализируется
        local phase = event.phase
        if (phase == "will") then
                --еще не визуализировано но подгрузилось
        end
        if (phase == "did") then
                --визуализация
                composer.removeScene("Scene2")
                ButtonUp:addEventListener("tap", push)
        end
end

function scene:hide(event)
        local phase = event.phase
        if (phase == "will") then
                --перед тем как закрыть сцену
                ButtonUp:removeEventListener("tap", push)
                ButtonUp = nil
        end
        if (phase == "did") then
                --обычно удаляем сцену которая была запущена
                composer.removeScene("Scene1")
        end
end

function scene:destroy(event)
        --здесь можно поставить проверку закрытия файлов, целостности после закрытия файлов и тд
end

  ---------------------------------------------------------------------------------
  -- END OF YOUR IMPLEMENTATION
  ---------------------------------------------------------------------------------

 -- "createScene" event is dispatched if scene's view does not exist
  scene:addEventListener( "create", scene )
  scene:addEventListener( "show", scene )
  scene:addEventListener( "hide", scene )
  scene:addEventListener( "destroy", scene )

  ---------------------------------------------------------------------------------

  return scene