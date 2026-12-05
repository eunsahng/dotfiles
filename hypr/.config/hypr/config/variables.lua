terminal = "kitty"
fileManager = "ski"
menu = "fuzzel"

Mod = "SUPER" -- Sets "Windows" key as main modifier
moveWin = "SHIFT"
moveCol = "CTRL"
resizeWin = "CTRL + SHIFT"
resizeUnit = 30    -- 한 번 누를 때마다 조절될 픽셀 크기
dirs = {
  { vim = "H", arrow = "Left",  dir = "left",  rx = -resizeUnit, ry = 0           },
  { vim = "J", arrow = "Down",  dir = "down",  rx = 0,           ry =  resizeUnit },
  { vim = "K", arrow = "Up",    dir = "up",    rx = 0,           ry = -resizeUnit },
  { vim = "L", arrow = "Right", dir = "right", rx =  resizeUnit, ry = 0           },
}
