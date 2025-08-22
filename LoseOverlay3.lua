local composer = require("composer")
local scene = composer.newScene()

function scene:create(event)
    local sceneGroup = self.view

    local background = display.newRect(sceneGroup, display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
    background:setFillColor(0, 0, 0, 0.5)

    local message = display.newText({
        parent = sceneGroup,
        text = "Неправильно, попробуйте еще раз",
        x = display.contentCenterX,
        y = display.contentCenterY - 50,
        font = native.systemFontBold,
        fontSize = 24
    })

    local function restartLevel()
        composer.hideOverlay("fade", 500)
        local scene2 = composer.getScene("Scene4")
        if scene2 then
            scene2:reset()
        end
    end

    local restartButton = display.newText({
        parent = sceneGroup,
        text = "Начать заново",
        x = display.contentCenterX,
        y = display.contentCenterY + 50,
        font = native.systemFontBold,
        fontSize = 24
    })
    restartButton:setFillColor(1, 0, 0)
    restartButton:addEventListener("tap", restartLevel)
end

scene:addEventListener("create", scene)

return scene
