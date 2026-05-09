---@meta

---@class soundElement : element @Element: sound

---@class gargleParameters
---@field rateHz integer @Rate of modulation. | Range: 1 to 1000 (Hz) | Default: 20
---@field waveform integer @Shape of the modulation waveform (0 = triangle, 1 = square). | Range: 0 to 1 | Default: 0

---@class compressorParameters
---@field gain number @Output gain of signal after compression. | Range: -60 to 60 (dB) | Default: 0
---@field attack number @Time before compression reaches its full value. | Range: 0.01 to 500 (ms) | Default: 10
---@field release number @Speed at which compression is stopped after input drops below threshold. | Range: 50 to 3000 (ms) | Default: 200
---@field threshold number @Point at which compression begins. | Range: -60 to 0 (dB) | Default: -20
---@field ratio number @Compression ratio. | Range: 1 to 100 | Default: 3
---@field predelay integer @Time after threshold is reached before attack phase is started. | Range: 0 to 4 (ms) | Default: 4

---@class chorusParameters
---@field wetDryMix number @Ratio of wet (processed) signal to dry (unprocessed) signal. | Range: 0 to 100 | Default: 50
---@field depth number @Percentage by which the delay time is modulated by the low-frequency oscillator (LFO). | Range: 0 to 100 | Default: 10
---@field feedback number @Percentage of output signal to feed back into the effect's input. | Range: -99 to 99 | Default: 25
---@field frequency number @Frequency of the LFO. | Range: 0 to 10 | Default: 1.1
---@field waveform integer @Waveform of the LFO (0 = triangle, 1 = sine). | Range: 0 to 1 | Default: 1
---@field delay number @Number of milliseconds the input is delayed before it is played back. | Range: 0 to 20 (ms) | Default: 16
---@field phase integer @Phase differential between left and right LFOs (0: -180, 1: -90, 2: 0, 3: 90, 4: 180). | Range: 0 to 4 | Default: 1

---@class echoParameters
---@field wetDryMix number @Ratio of wet (processed) signal to dry (unprocessed) signal. | Range: 0 to 100 | Default: 50
---@field feedback number @Percentage of output fed back into input. | Range: 0 to 100 | Default: 50
---@field leftDelay number @Delay for left channel. | Range: 1 to 2000 (ms) | Default: 500
---@field rightDelay number @Delay for right channel. | Range: 1 to 2000 (ms) | Default: 500
---@field panDelay boolean @Specifies whether to swap left and right delays with each successive echo. | Default: false

---@class distortionParameters
---@field gain number @Amount of signal change after distortion. | Range: -60 to 0 (dB) | Default: -18
---@field edge number @Percentage of distortion intensity. | Range: 0 to 100 | Default: 15
---@field postEQCenterFrequency number @Center frequency of harmonic content addition. | Range: 100 to 8000 (Hz) | Default: 2400
---@field postEQBandwidth number @Width of frequency band that determines range of harmonic content addition. | Range: 100 to 8000 (Hz) | Default: 2400
---@field preLowpassCutoff number @Filter cutoff for high-frequency harmonics attenuation. | Range: 100 to 8000 (Hz) | Default: 8000

---@class flangerParameters
---@field wetDryMix number @Ratio of wet (processed) signal to dry (unprocessed) signal. | Range: 0 to 100 | Default: 50
---@field depth number @Percentage by which the delay time is modulated by the low-frequency oscillator (LFO). | Range: 0 to 100 | Default: 100
---@field feedback number @Percentage of output signal to feed back into the effect's input. | Range: -99 to 99 | Default: -50
---@field frequency number @Frequency of the LFO. | Range: 0 to 10 | Default: 0.25
---@field waveform integer @Waveform of the LFO (0 = triangle, 1 = sine). | Range: 0 to 1 | Default: 1
---@field delay number @Number of milliseconds the input is delayed before it is played back. | Range: 0 to 4 (ms) | Default: 2
---@field phase integer @Phase differential between left and right LFOs (0: -180, 1: -90, 2: 0, 3: 90, 4: 180). | Range: 0 to 4 | Default: 2

---@class i3dl2reverbParameters
---@field room integer @Attenuation of room effect. | Range: -10000 to 0 (mB) | Default: -1000
---@field roomHF integer @Attenuation of high-frequency reflections. | Range: -10000 to 0 (mB) | Default: -100
---@field roomRolloffFactor number @Controls the way sound intensity attenuates over distance. | Range: 0 to 10 | Default: 0
---@field decayTime number @Time required for reflections to decay by 60 dB. | Range: 0.1 to 20 (s) | Default: 1.49
---@field decayHFRatio number @High-frequency decay time ratio relative to decayTime. | Range: 0.1 to 2 | Default: 0.83
---@field reflections integer @Initial reflection attenuation relative to room effect. | Range: -10000 to 1000 (mB) | Default: -2602
---@field reflectionsDelay number @Time delay of initial reflections. | Range: 0 to 0.3 (s) | Default: 0.007
---@field reverb integer @Late reverberation attenuation relative to room effect. | Range: -10000 to 2000 (mB) | Default: 200
---@field reverbDelay number @Time delay of late reverberation. | Range: 0 to 0.1 (s) | Default: 0.011
---@field diffusion number @Echo density in reverb decay. | Range: 0 to 100 | Default: 100
---@field density number @Modal density in reverb decay. | Range: 0 to 100 | Default: 100
---@field HFReference number @Reference high frequency. | Range: 20 to 20000 (Hz) | Default: 5000

---@class parameqParameters
---@field center number @Center frequency of equalization band. | Range: 80 to 16000 (Hz) | Default: 8000
---@field bandwidth number @Bandwidth of equalization band. | Range: 1 to 36 | Default: 12
---@field gain number @Gain adjustment. | Range: -15 to 15 (dB) | Default: 0

---@class reverbParameters
---@field inGain number @Input gain of signal into reverb effect. | Range: -96 to 0 (dB) | Default: 0
---@field reverbMix number @Output to reverb mix. | Range: -96 to 0 (dB) | Default: 0
---@field reverbTime number @Time required for reverberation decay. | Range: 0.001 to 3000 (ms) | Default: 1000
---@field highFreqRTRatio number @High-frequency reverb time ratio. | Range: 0.001 to 0.999 | Default: 0.001

---@class soundEffectStates
---@field gargle boolean
---@field compressor boolean
---@field echo boolean
---@field i3dl2reverb boolean
---@field distortion boolean
---@field parameq boolean
---@field reverb boolean
---@field flanger boolean
---@field chorus boolean

---@class soundMetaTags
---@field title string?
---@field artist string?
---@field album string?
---@field genre string?
---@field year string?
---@field comment string?
---@field track string?
---@field composer string?
---@field copyright string?
---@field subtitle string?
---@field album_artist string?
---@field stream_name string?
---@field stream_title string?

---@alias radioChannelID
---| 0
---| 1
---| 2
---| 3
---| 4
---| 5
---| 6
---| 7
---| 8
---| 9
---| 10
---| 11
---| 12

---@alias audioContainerName
---| "feet"
---| "genrl"
---| "pain_a"
---| "script"
---| "spc_ea"
---| "spc_fa"
---| "spc_ga"
---| "spc_na"
---| "spc_pa"

---@alias soundEffect
---| "gargle"
---| "compressor"
---| "echo"
---| "i3dl2reverb"
---| "distortion"
---| "parameq"
---| "reverb"
---| "flanger"
---| "chorus"

---@alias iSamples
---| 256
---| 512
---| 1024
---| 2048
---| 4096
---| 8192
---| 16384

---@alias audioMetaTagFormat
---| "title"
---| "artist"
---| "album" 
---| "genre" 
---| "year"
---| "comment"
---| "track"
---| "composer"
---| "copyright"
---| "subtitle"
---| "album_artist"
---| "stream_name"
---| "stream_title"

---@alias radioStation
---| "Adverts"
---| "Ambience"
---| "Police"
---| "Playback FM"
---| "K-Rose"
---| "K-DST"
---| "Cutscene"
---| "Beats"
---| "Bounce FM"
---| "SF-UR"
---| "Radio Los Santos"
---| "Radio X"
---| "CSR 103.9"
---| "K-Jah West"
---| "Master Sounds 98.3"
---| "WCTR"

---#MTADES_CLIENT 'getRadioChannel'
---@return radioChannelID id @Returns the ID of the radio channel. 
function getRadioChannel() end

---#MTADES_CLIENT 'getRadioChannelName'
---@param id radioChannelID @The ID of the radio station you want to get the name of. It is a `integer` from 0 to 12.
---@return string stationName @Returns a `string` containing the station name if successful, `false` otherwise. 
function getRadioChannelName(id) end

---#MTADES_CLIENT 'getSFXStatus'
---@param audioContainer audioContainerName @The container name.
---@return boolean containerStatus @Returns `true` if the sound container is available, `false` otherwise. 
function getSFXStatus(audioContainer) end

---#MTADES_CLIENT 'getSoundBPM'
---@param soundElement soundElement @a `sound element` that is created using `playSound` or `playSound3D`
---@return integer BPM @Returns the beats per minute of the given sound. 
function getSoundBPM(soundElement) end

---#MTADES_CLIENT 'getSoundBufferLength'
---@param soundElement soundElement @a `sound element` that is created using `playSound` or `playSound3D`
---@return number bufferPlaybackLength @A `float` value indicating the buffer playback length of the sound in seconds. | `false` if the sound is not a stream. | `nil` if the sound is invalid.
function getSoundBufferLength(soundElement) end

---#MTADES_CLIENT 'getSoundEffectParameters'
---@param soundElement soundElement @The `sound element` to get the sound effect parameters of.
---@overload fun(soundElement: soundElement, effectName: "chorus"): chorusParameters
---@overload fun(soundElement: soundElement, effectName: "gargle"): gargleParameters
---@overload fun(soundElement: soundElement, effectName: "compressor"): compressorParameters
---@overload fun(soundElement: soundElement, effectName: "echo"): echoParameters
---@overload fun(soundElement: soundElement, effectName: "i3dl2reverb"): i3dl2reverbParameters
---@overload fun(soundElement: soundElement, effectName: "distortion"): distortionParameters
---@overload fun(soundElement: soundElement, effectName: "parameq"): parameqParameters
---@overload fun(soundElement: soundElement, effectName: "reverb"): reverbParameters
---@overload fun(soundElement: soundElement, effectName: "flanger"): flangerParameters
function getSoundEffectParameters(soundElement, effectName) end

---#MTADES_CLIENT 'getSoundEffects'
---@param soundElement soundElement @a `sound element`.
---@return soundEffectStates table @Returns a `table` with the effect names as the keys, and their states as the values if successful. Otherwise, it returns `false`. 
function getSoundEffects(soundElement) end

---#MTADES_CLIENT 'getSoundFFTData'
---@param soundElement soundElement | playerElement @a `sound element` that is created using `playSound` or `playSound3D`. Streams are also supported
---@param iSamples iSamples @allowed samples are `256`, `512`, `1024`, `2048`, `4096`, `8192` and `16384`.
---@param iBands? integer @post processing option allows you to split the samples into the desired amount of bands or bars so if you only need 5 bars this saves a lot of cpu power compared to trying to do it in Lua.
---@return table table<integer, number> @Returns a `table` of iSamples/2 (or iBands if iBands is used) `floats` representing the current audio frame. Returns `false` if the sound is not playing yet or hasn't buffered in the case of streams. 
function getSoundFFTData(soundElement, iSamples, iBands) end

---#MTADES_CLIENT 'getSoundLength'
---@param soundElement soundElement | playerElement @the `sound element` which length you want to return.
---@return number soundLength @Returns an `float` value indicating the playback length of the `sound element` in seconds. 
function getSoundLength(soundElement) end

---#MTADES_CLIENT 'getSoundLevelData'
---@param soundElement soundElement | playerElement @the `sound element` which level data you want to return.
---@return number leftLevel, number rightLevel @Returns a two `integers` in range from 0 to 32768. 
function getSoundLevelData(soundElement) end

---#MTADES_CLIENT 'getSoundMaxDistance'
---@param soundElement soundElement @a `sound element`.
---@return number maxDistance @Returns an `integer` of the max distance, `false` if invalid arguments where passed. 
function getSoundMaxDistance(soundElement) end

---#MTADES_CLIENT 'getSoundMetaTags'
---@overload fun(soundElement: soundElement): soundMetaTags
---@param soundElement soundElement @`a sound element`.
---@param format audioMetaTagFormat @a filter `string` to get a specific meta tag.
---@return string @Returns a `string`, `false` otherwise. If any data is unavailable then the associated key is not written to the table. 
function getSoundMetaTags(soundElement, format) end

---#MTADES_CLIENT 'getSoundMinDistance'
---@param soundElement soundElement @a `sound element`.
---@return number minDistance @Returns an `integer` of the minimum distance, `false` if invalid arguments where passed. 
function getSoundMinDistance(soundElement) end

---#MTADES_CLIENT 'getSoundPan'
---@param soundElement soundElement @the `sound element` which pan you want to get.
---@return number pan @Returns `float` value with range from `-1.0` (left) to `1.0` (right), `false` otherwise. 
function getSoundPan(soundElement) end

---#MTADES_CLIENT 'getSoundPosition'
---@param soundElement soundElement | playerElement @The `sound element` which seek position you want to return.
---@return number seekPosition @Returns a `float` value indicating the seek position of the `sound element` in seconds. 
function getSoundPosition(soundElement) end

---#MTADES_CLIENT 'getSoundProperties'
---@param soundElement soundElement @a `sound element` that is created using `playSound` or `playSound3D`
---@return number sampleRate, number tempo, number pitch, boolean isReversed @This function returns 3 floats and a boolean value: the sample rate, tempo, pitch and whether the sound is reversed.
function getSoundProperties(soundElement) end

---#MTADES_CLIENT 'getSoundSpeed'
---@param soundElement soundElement @the `sound element` which playback speed you want to return.
---@return number playbackSpeed @Returns an `float` value indicating the playback speed of the `sound element`. Default sound playback speed is `1.0`. 
function getSoundSpeed(soundElement) end

---#MTADES_CLIENT 'getSoundVolume'
---@param soundElement soundElement | playerElement @the `sound element` which volume you want to return.
---@return number volumeLevel @Returns a `float` representing the volume level of the `sound element`, `false` if invalid arguments were passed. 
function getSoundVolume(soundElement) end

---#MTADES_CLIENT 'getSoundWaveData'
---@param soundElement soundElement | playerElement @a `sound element` that is created using `playSound` or `playSound3D`. Streams are also supported
---@param iSamples iSamples @allowed samples are `256`, `512`, `1024`, `2048`, `4096`, `8192` and `16384`.
---@return table table<integer, number>
function getSoundWaveData(soundElement, iSamples) end

---#MTADES_CLIENT 'isSoundLooped'
---@param soundElement soundElement @The `sound element` which you want to get the loop state.
---@return boolean isLooped @Returns `true` if the sound element is looped, `false` otherwise. 
function isSoundLooped(soundElement) end

---#MTADES_CLIENT 'isSoundPanningEnabled'
---@param soundElement soundElement @A valid `sound element`.
---@return boolean isPanningEnabled @Returns `true` if the sound is valid and it has panning enabled, `false` if it does not or is not valid. 
function isSoundPanningEnabled(soundElement) end

---#MTADES_CLIENT 'isSoundPaused'
---@param soundElement soundElement | playerElement @the `sound element` which pause state you want to return.
---@return boolean isPaused @Returns `true` if the sound element is paused, `false` if unpaused or invalid arguments were passed. 
function isSoundPaused(soundElement) end

---#MTADES_CLIENT 'playSFX3D'
---@overload fun(a: "radio", radioStation, integer, number, number, number, boolean?): soundElement
---@overload fun(audioContainerName, integer, integer, number, number, number, boolean?): soundElement
---@param a string @**containerName:** The name of the audio container. | **radio:** The string "radio" (used to differentiate to the first syntax)
---@param b any **bankId:** The audio bank id | **radioStation:** The radio station.
---@param c any **soundId:** The sound id within the audio bank | **trackId:** The radio track id within the radio station audio file
---@param x number @A `floating` point number representing the X coordinate on the map.
---@param y number @A `floating` point number representing the Y coordinate on the map. 
---@param z number @A `floating` point number representing the Z coordinate on the map.
---@param looped boolean? @A `boolean` representing whether the sound will be looped
---@return soundElement @Returns a `sound element` if the sound was successfully created, `false` otherwise. 
function playSFX3D(a, b, c, x, y, z, looped) end

---#MTADES_CLIENT 'playSFX'
---@overload fun(a: "radio", radioStation, integer, boolean?): soundElement
---@overload fun(audioContainerName, integer, integer, boolean?): soundElement
---@param a string @**containerName:** The name of the audio container. | **radio:** The string "radio" (used to differentiate to the first syntax)
---@param b any @**bankId:** The audio bank id | **radioStation:** The radio station.
---@param c any @**soundId:** The sound id within the audio bank | **trackId:** The radio track id within the radio station audio file
---@param looped boolean? @A `boolean` representing whether the sound will be looped
---@return soundElement @Returns a `sound element` if the sound was successfully created, `false` otherwise.
function playSFX(a, b, c, looped) end

---#MTADES_CLIENT 'playSound3D'
---@param soundPath string @raw data or filepath to the sound file you want to play. (**Note:** Playing sound files from other resources requires the target resource to be in the running state) | Could also be a URL (http://, https:// or ftp://) of the sound file you want to play. (In this version the file does not have to be predefined in the meta.xml)
---@param x number @A `floating` point number representing the X coordinate on the map.
---@param y number @A `floating` point number representing the Y coordinate on the map.
---@param z number @A `floating` point number representing the Z coordinate on the map.
---@param looped? boolean @A `boolean` representing whether the sound will be looped
---@param throttled? boolean @A `boolean` representing whether the sound will be throttled
---@return soundElement @Returns a `sound element` if the sound was successfully created, `false` otherwise.
function playSound3D(soundPath, x, y, z, looped, throttled) end

---#MTADES_CLIENT 'playSound'
---@param soundPath string @raw data or filepath to the sound file you want to play. (**Note:** Playing sound files from other resources requires the target resource to be in the running state) | Could also be a URL (http://, https:// or ftp://) of the sound file you want to play. (In this version the file does not have to be predefined in the meta.xml)
---@param looped? boolean @A `boolean` representing whether the sound will be looped
---@param throttled? boolean @A `boolean` representing whether the sound will be throttled
---@return soundElement @Returns a `sound element` if the sound was successfully created, `false` otherwise.
function playSound(soundPath, looped, throttled) end

---#MTADES_CLIENT 'setRadioChannel'
---@param id radioChannelID @The ID of the radio station you want to play.
---@return boolean success @Returns `true` if channel was set successfully, `false` otherwise. 
function setRadioChannel(id) end

---#MTADES_CLIENT 'setSoundEffectEnabled'
---@param soundElement soundElement | playerElement @a `sound element` or a `player element` which will affect the voice broadcast.
---@param effectName soundEffect @the effect you want to enable or disable
---@param enabled boolean @`true` if you want to enable the effect, `false` if you want to disable it.
---@return boolean success @Returns `true` if the effect was set successfully, `false` otherwise. 
function setSoundEffectEnabled(soundElement, effectName, enabled) end

---#MTADES_CLIENT 'setSoundEffectParameter'
---@param soundElement soundElement @The `sound element`.
---@param effectName soundEffect @The name of the effect whose parameter you want to change.
---@param effectParam string @The parameter name.
---@param paramValue number @The parameter value.
---@return boolean success @Returns `true` if effect have been set successfully, `false` otherwise. 
function setSoundEffectParameter(soundElement, effectName, effectParam, paramValue) end

---#MTADES_CLIENT 'setSoundLooped'
---@param soundElement soundElement @The `sound element` to set the loop.
---@param loop boolean @A `boolean` representing whether the sound will be looped.
---@return boolean success @Returns `true` if the sound element loop state was successfully changed, `false` otherwise. 
function setSoundLooped(soundElement, loop) end

---#MTADES_CLIENT 'setSoundMaxDistance'
---@param soundElement soundElement @a `sound element`.
---@param distance integer @the default value for this is `20`.
---@return boolean success @Returns a `true` if the max distance was set, `false` otherwise. 
function setSoundMaxDistance(soundElement, distance) end

---#MTADES_CLIENT 'setSoundMinDistance'
---@param soundElement soundElement @a `sound element`.
---@param distance integer @an `integer` representing the distance the sound stops getting louder. the default value for this is `5`.
---@return boolean success @Returns a `true` if the minimum distance was set, `false` otherwise. 
function setSoundMinDistance(soundElement, distance) end

---#MTADES_CLIENT 'setSoundPan'
---@param soundElement soundElement @The `sound element` which pan you want to modify.
---@param pan number @A `floating` point number representing the desired pan level. Range is from `-1.0` (left) to `1.0` (right)
---@return boolean success @Returns `true` if the sound element pan was successfully changed, `false` otherwise. 
function setSoundPan(soundElement, pan) end

---#MTADES_CLIENT 'setSoundPanningEnabled'
---@param soundElement soundElement @a `sound element` to change the panning of.
---@param enable boolean @`true` to enable the panning, `false` otherwise.
---@return boolean success @Returns `true` if the sound is valid and good arguments were passed, `false` if not. | If the sound is not 3D, this function will return `true` as well, but `isSoundPanningEnabled` will always return `true` after this (so it has no effect). 
function setSoundPanningEnabled(soundElement, enable) end

---#MTADES_CLIENT 'setSoundPaused'
---@param soundElement soundElement | playerElement @the `sound element` which you want to pause/unpause.
---@param paused boolean @a boolean value representing whether the sound should be paused or not. To pause the sound, use `true`.
---@return boolean success @Returns `true` if the sound element was successfully paused, `false` otherwise. 
function setSoundPaused(soundElement, paused) end

---#MTADES_CLIENT 'setSoundPosition'
---@param soundElement soundElement | playerElement @the `sound element` which seek position you want to modify.
---@param position number @a `float` value representing the new seek position of the `sound element` in seconds.
---@return boolean success @Returns `true` if the sound element's seek position was successfully changed, `false` otherwise. 
function setSoundPosition(soundElement, position) end

---#MTADES_CLIENT 'setSoundProperties'
---@param soundElement soundElement @a `sound element` that is created using `playSound` or `playSound3D`
---@param sampleRate number @a `float` that defines the new sound's sample rate
---@param tempo number @a `float` that defines the new sound tempo
---@param pitch number @a `float` that defines the new sound pitch
---@param reverse boolean @a `boolean` representing whether the sound will be reversed or not.
---@return boolean success @Returns `true` if the properties sucessfully set, `false` otherwise. 
function setSoundProperties(soundElement, sampleRate, tempo, pitch, reverse) end

---#MTADES_CLIENT 'setSoundSpeed'
---@param soundElement soundElement @the `sound element` which volume you want to modify.
---@param speed number @a `floating` point number representing the desired sound playback speed.
---@return boolean success @Returns `true` if the sound element playback speed was successfully changed, `false` otherwise. 
function setSoundSpeed(soundElement, speed) end

---#MTADES_CLIENT 'setSoundVolume'
---@param soundElement soundElement | playerElement @The `sound element` which volume you want to modify or a `player element` which voice volume you want to modify.
---@param volume number @A `floating` point number representing the desired volume level. Range is from `0.0` to `1.0`. This can go above `1.0` for amplification.
---@return boolean success @Returns `true` if the sound element volume was successfully changed, `false` otherwise. 
function setSoundVolume(soundElement, volume) end

---#MTADES_CLIENT 'stopSound'
---@param soundElement soundElement @the `sound element` you want to stop playing.
---@return boolean success @Returns `true` if the sound was successfully stopped, `false` otherwise. 
function stopSound(soundElement) end