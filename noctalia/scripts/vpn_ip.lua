barWidget.setUpdateInterval(barWidget.getConfig("interval", 5000))

local function trim(s) return (s or ""):gsub("%s+$", "") end

function update()
  -- 1) ¿Hay túnel de HTB (tun0)? -> mostrar esa IP
  local _, tun = noctalia.runSync([[ip -4 -o addr show tun0 2>/dev/null | awk '{print $4}' | cut -d/ -f1]])
  tun = trim(tun)
  if tun ~= "" then
    barWidget.setGlyph("lock")
    barWidget.setText(tun)
  else
    -- 2) Si no, la IP local de la red (la del interfaz con salida a internet)
    local _, lan = noctalia.runSync([[ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src"){print $(i+1); exit}}']])
    lan = trim(lan)
    barWidget.setGlyph("world")
    barWidget.setText(lan ~= "" and lan or "sin red")
  end
end
