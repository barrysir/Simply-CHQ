-- simply love default music
local audio_file = "fold.ogg"

local style = ThemePrefs.Get("VisualStyle")
if style == "SRPG10" then
	audio_file = "SRPG10-GameOver.ogg"
end

-- get a listing of available GameOver music
local GameOverMusicDirectory = THEME:GetCurrentThemeDirectory().."/Sounds/GameOver music/"
SongList = FILEMAN:GetDirListing(GameOverMusicDirectory, false, false)

-- if no audio files exist in GameOver music, use the default simply love music
-- otherwise, pick a random one
NumSongs = #SongList
if NumSongs < 1 then
    return THEME:GetPathS("", audio_file)
else
    audio_file = GameOverMusicDirectory..SongList[math.random(NumSongs)]
    return THEME:GetPathS("", audio_file)
end