---@meta

---@alias RadioChannelID 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12

---#MTADES_CLIENT 'getRadioChannel'
---@return RadioChannelID id
function getRadioChannel() end

---#MTADES_CLIENT 'getRadioChannelName'
---@param id RadioChannelID
---@return string stationName
function getRadioChannelName(id) end

---@alias audioContainerName "feet" | "genrl" | "pain_a" | "script" | "spc_ea" | "spc_fa" | "spc_ga" | "spc_na" | "spc_pa"

---#MTADES_CLIENT 'getSFXStatus'
---@param audioContainer audioContainerName
---@return bool containerStatus
function getSFXStatus(audioContainer) end

---#MTADES_CLIENT 'getSoundBPM'
---@param sound element
---@return integer BPM
function getSoundBPM(sound) end

---#MTADES_CLIENT 'getSoundBufferLength'
---@param sound element
---@return float | false | nil bufferPlaybackLength
function getSoundBufferLength(sound) end