local sounds = {
    hans = love.audio.newSource("assets/music/hanse.ogg", "stream"),
    bruder = love.audio.newSource("assets/music/bruder.ogg", "stream"),
    theo = love.audio.newSource("assets/music/theo.ogg", "stream"),
    katze = love.audio.newSource("assets/music/katze.mp3", "static"),
    einhorn = love.audio.newSource("assets/music/fartEinhorn.mp3", "static"),
    kohler = love.audio.newSource("assets/music/fartKöhler.mp3", "static")
}

sounds.hans:setLooping(true)
sounds.bruder:setLooping(true)

return sounds
