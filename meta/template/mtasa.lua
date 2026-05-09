---@meta

---@class element 
---@class vehicleElement : element
---@class resourceRoot : element
---@class playerElement : element

---@type resourceRoot @By default it is equal to getResourceRootElement()
resourceRoot = nil

---@class resource

---@alias priorityLevel
---| "high"
---| "normal"
---| "low"

---#MTADES_SHARED 'createVehicle'
---@param model integer @The vehicle ID of the vehicle being created.
---@param x number @A floating point number representing the X coordinate on the map.
---@param y number @A floating point number representing the Y coordinate on the map.
---@param z number @A floating point number representing the Z coordinate on the map.
---@param rx? number @A floating point number representing the rotation about the X axis in degrees.
---@param ry? number @A floating point number representing the rotation about the Y axis in degrees.
---@param rz? number @A floating point number representing the rotation about the Z axis in degrees.
---@param numberPlate? string @A string that will go on the number plate of the vehicle (max 8 characters).
---@param bDirection? any @[SERVER-SIDE ONLY ARGUMENT] Placeholder boolean which provides backward compatibility with some scripts. It never had any effect, but it is read by the code. It is recommended to ignore this argument, passing false or the variant1 argument in its place.
---@param variant1? integer @An integer for the first vehicle variant
---@param variant2? integer @An integer for the second vehicle variant.
---@param synced? boolean @[SERVER-SIDE ONLY ARGUMENT] A boolean value representing whether or not the vehicle will be synced. Disabling the sync might be useful for frozen or static vehicles to increase the server performance.
---@return vehicleElement @Returns the vehicle element that was created. Returns false if the arguments are incorrect, or if the vehicle limit of 65535 is exceeded. 
function createVehicle(model, x, y, z, rx, ry, rz, numberPlate, bDirection, variant1, variant2, synced) end

---#MTADES_SHARED 'getResourceRootElement'
---@param resource? resource @The resource whose root element we are getting. If not specified, assumes the current resource. (the resource returned from getThisResource)
---@return resourceRoot resourceRoot @Returns an element representing the resource's root, false if the specified resource doesn't exist. 
function getResourceRootElement(resource) end

---#MTADES_SHARED 'addEventHandler'
---@param eventName string @The name of the event you want to attach the handler function to. Note: The maximum allowed length is 100 ASCII characters (that is, English letters and numerals)
---@param attachedTo element @The element you wish to attach the handler to. The handler will only be called when the event it is attached to is triggered for this element, or one of its children. Often, this can be the root element (meaning the handler will be called when the event is triggered for any element).
---@param handlerFunction function @The handler function you wish to call when the event is triggered. This function will be passed all of the event's parameters as arguments, but it isn't required that it takes all of them.
---@param propagate? boolean @A boolean representing whether the handler will be triggered if the event was propagated down or up the element tree (starting from the source), and not triggered directly on attachedTo (that is, handlers attached with this argument set to false will only be triggered if source == this). In GUI events you will probably want to set this to false.
---@param priorityLevel? priorityLevel | string @A string representing the trigger order priority relative to other event handlers of the same name. Possible values are: "low", "normal", "high" It is also possible to add finer priority control by appending a positive or negative number to the priority string. For example (in priority order for reference): "high+4" "high" "high-1" "normal-6" "normal-7" "low+1" "low" "low-1"
---@return boolean success
function addEventHandler(eventName, attachedTo, handlerFunction, propagate, priorityLevel) end