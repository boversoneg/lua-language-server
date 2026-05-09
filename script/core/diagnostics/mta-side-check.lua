local files = require 'files'
local guide = require 'parser.guide'
local vm    = require 'vm'
local await = require 'await'

-- We check anywhere a function or variable could be accessed
local types = {'getglobal', 'getfield', 'getindex', 'getmethod', 'call'}

return function (uri, callback)
    local ast = files.getState(uri)
    if not ast then return end

    -- Extract filename and check its prefix
    local filename = uri:match("([^/]+)%.lua$") or ""
    local isClientFile = filename:sub(1, 2) == "c_"
    local isServerFile = filename:sub(1, 2) == "s_"
    
    -- If it doesn't match c_ or s_ (like sh_), we don't enforce restriction rules
    if not (isClientFile or isServerFile) then
        return
    end

    guide.eachSourceTypes(ast.ast, types, function (src)
        await.delay()
        
        -- Get the definition of what is being accessed to read its docs
        local defs = vm.getDefs(src)
        if not defs or #defs == 0 then return end
        
        for _, def in ipairs(defs) do
            if def.bindDocs then
                for _, doc in ipairs(def.bindDocs) do
                    -- Search through the doc strings for MTADES side indicators
                    if doc.type == 'doc.comment' and doc.comment and doc.comment.text then
                        local text = doc.comment.text
                        if isClientFile and text:find("%[SERVER%-SIDE%]") then
                            callback {
                                start   = src.start,
                                finish  = src.finish,
                                message = "Cannot use a server-side function in a client-side script (c_).",
                            }
                            return
                        elseif isServerFile and text:find("%[CLIENT%-SIDE%]") then
                            callback {
                                start   = src.start,
                                finish  = src.finish,
                                message = "Cannot use a client-side function in a server-side script (s_).",
                            }
                            return
                        end
                    end
                end
            end
        end
    end)
end