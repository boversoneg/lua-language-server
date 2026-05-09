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
---@return radioChannelID id
function getRadioChannel() end

---#MTADES_CLIENT 'getRadioChannelName'
---@overload fun(id: radioChannelID)
---@return string stationName
function getRadioChannelName(id) end

---#MTADES_CLIENT 'getSFXStatus'
---@overload fun(audioContainer: audioContainerName)
---@return boolean containerStatus
function getSFXStatus(audioContainer) end

---#MTADES_CLIENT 'getSoundBPM'
---@param soundElement soundElement
---@return integer BPM
function getSoundBPM(soundElement) end

---#MTADES_CLIENT 'getSoundBufferLength'
---@param soundElement soundElement
---@return number bufferPlaybackLength
function getSoundBufferLength(soundElement) end

---#MTADES_CLIENT 'getSoundEffectParameters'
---@param soundElement soundElement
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
---@param soundElement soundElement
---@return soundEffectStates table
function getSoundEffects(soundElement) end

---#MTADES_CLIENT 'getSoundFFTData'
---@param soundElement soundElement
---@param iSamples iSamples
---@param iBands? integer
---@return table table<integer, number>
function getSoundFFTData(soundElement, iSamples, iBands) end

---#MTADES_CLIENT 'getSoundLength'
---@param soundElement soundElement
---@return number soundLength
function getSoundLength(soundElement) end

---#MTADES_CLIENT 'getSoundLevelData'
---@param soundElement soundElement
---@return number leftLevel, number rightLevel
function getSoundLevelData(soundElement) end

---#MTADES_CLIENT 'getSoundMaxDistance'
---@param soundElement soundElement
---@return number maxDistance
function getSoundMaxDistance(soundElement) end

---#MTADES_CLIENT 'getSoundMetaTags'
---@overload fun(soundElement: soundElement): soundMetaTags
---@param soundElement soundElement
---@param format audioMetaTagFormat
---@return string
function getSoundMetaTags(soundElement, format) end

---#MTADES_CLIENT 'getSoundMinDistance'
---@param soundElement soundElement
---@return number minDistance
function getSoundMinDistance(soundElement) end

---#MTADES_CLIENT 'getSoundPan'
---@param soundElement soundElement
---@return number pan @Range -1.0 (left) to 1.0 (right)
function getSoundPan(soundElement) end

---#MTADES_CLIENT 'getSoundPosition'
---@param soundElement soundElement
---@return number seekPosition
function getSoundPosition(soundElement) end

---#MTADES_CLIENT 'getSoundProperties'
---@param soundElement soundElement
---@return number sampleRate, number tempo, number pitch, boolean isReversed
function getSoundProperties(soundElement) end

---#MTADES_CLIENT 'getSoundSpeed'
---@param soundElement soundElement
---@return number playbackSpeed @Default 1.0
function getSoundSpeed(soundElement) end

---#MTADES_CLIENT 'getSoundVolume'
---@param soundElement soundElement
---@return number volumeLevel
function getSoundVolume(soundElement) end

---#MTADES_CLIENT 'getSoundWaveData'
---@param soundElement soundElement
---@param iSamples iSamples
---@return table table<integer, number>
function getSoundWaveData(soundElement, iSamples) end

---#MTADES_CLIENT 'isSoundLooped'
---@param soundElement soundElement
---@return boolean isLooped
function isSoundLooped(soundElement) end

---#MTADES_CLIENT 'isSoundPanningEnabled'
---@param soundElement soundElement
---@return boolean isPanningEnabled
function isSoundPanningEnabled(soundElement) end

---#MTADES_CLIENT 'isSoundPaused'
---@param soundElement soundElement
---@return boolean isPaused
function isSoundPaused(soundElement) end

---#MTADES_CLIENT 'playSFX3D'
---@overload fun(a: "radio", radioStation, integer, number, number, number, boolean?): soundElement
---@overload fun(audioContainerName, integer, integer, number, number, number, boolean?): soundElement
---@param a string
---@param b any
---@param c any
---@param x number
---@param y number
---@param z number
---@param looped boolean?
---@return soundElement
function playSFX3D(a, b, c, x, y, z, looped) end

---#MTADES_CLIENT 'playSFX'
---@overload fun(a: "radio", radioStation, integer, boolean?): soundElement
---@overload fun(audioContainerName, integer, integer, boolean?): soundElement
---@param a string
---@param b any
---@param c any
---@param looped boolean?
---@return soundElement
function playSFX(a, b, c, looped) end

---#MTADES_CLIENT 'playSound3D'
---@param soundPath string
---@param x number
---@param y number
---@param z number
---@param looped? boolean
---@param throttled? boolean
---@return soundElement
function playSound3D(soundPath, x, y, z, looped, throttled) end

---#MTADES_CLIENT 'playSound'
---@param soundPath string
---@param looped? boolean
---@param throttled? boolean
---@return soundElement
function playSound(soundPath, looped, throttled) end

---#MTADES_CLIENT 'setRadioChannel'
---@overload fun(id: radioChannelID)
---@return boolean success
function setRadioChannel(id) end

---#MTADES_CLIENT 'setSoundEffectEnabled'
---@param soundElement soundElement | playerElement
---@param effectName soundEffect
---@param enabled boolean
---@return boolean success
function setSoundEffectEnabled(soundElement, effectName, enabled) end

---#MTADES_CLIENT 'setSoundEffectParameter'
---@param soundElement soundElement
---@param effectName soundEffect
---@param effectParam string
---@param paramValue number
---@return boolean success
function setSoundEffectParameter(soundElement, effectName, effectParam, paramValue) end

---#MTADES_CLIENT 'setSoundLooped'
---@param soundElement soundElement
---@param loop boolean
---@return boolean success
function setSoundLooped(soundElement, loop) end

---#MTADES_CLIENT 'setSoundMaxDistance'
---@param soundElement soundElement
---@param distance integer
---@return boolean success
function setSoundMaxDistance(soundElement, distance) end

---#MTADES_CLIENT 'setSoundMinDistance'
---@param soundElement soundElement
---@param distance integer
---@return boolean success
function setSoundMinDistance(soundElement, distance) end

---#MTADES_CLIENT 'setSoundPan'
---@param soundElement soundElement
---@param pan number
---@return boolean success
function setSoundPan(soundElement, pan) end

---#MTADES_CLIENT 'setSoundPanningEnabled'
---@param soundElement soundElement
---@param enable boolean
---@return boolean success
function setSoundPanningEnabled(soundElement, enable) end

---#MTADES_CLIENT 'setSoundPaused'
---@param soundElement soundElement
---@param paused boolean
---@return boolean success
function setSoundPaused(soundElement, paused) end

---#MTADES_CLIENT 'setSoundPosition'
---@param soundElement soundElement
---@param position number
---@return boolean success
function setSoundPosition(soundElement, position) end

---#MTADES_CLIENT 'setSoundProperties'
---@param soundElement soundElement
---@param sampleRate number
---@param tempo number
---@param pitch number
---@param reverse boolean
---@return boolean success
function setSoundProperties(soundElement, sampleRate, tempo, pitch, reverse) end

---#MTADES_CLIENT 'setSoundSpeed'
---@param soundElement soundElement
---@param speed number
---@return boolean success
function setSoundSpeed(soundElement, speed) end

---#MTADES_CLIENT 'setSoundVolume'
---@param soundElement soundElement | playerElement
---@param volume number
---@return boolean success
function setSoundVolume(soundElement, volume) end

---#MTADES_CLIENT 'stopSound'
---@param soundElement soundElement
---@return boolean success
function stopSound(soundElement) end