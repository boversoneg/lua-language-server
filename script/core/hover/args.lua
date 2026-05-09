local guide = require 'parser.guide'
local vm    = require 'vm'

local function asFunction(source, callingUri)
    local args = {}
    local methodDef
    local parent = source.parent
    if parent and parent.type == 'setmethod' then
        methodDef = true
    end
    if methodDef then
        args[#args+1] = ('self: %s'):format(vm.getInfer(parent.node):view(guide.getUri(source), 'any'))
    end
    if source.args then
        for i = 1, #source.args do
            local arg = source.args[i]
            if arg.type == 'self' then
                goto CONTINUE
            end
            if arg.type == '...' then
                -- Lua 5.5: check for named vararg (...args)
                if arg.name then
                    local varargName = guide.getKeyName(arg.name)
                    args[#args+1] = ('%s%s: %s'):format(
                        '...',
                        varargName,
                        vm.getInfer(arg):view(guide.getUri(source), 'any')
                    )
                else
                    args[#args+1] = ('%s%s'):format(
                        '...',
                        vm.getInfer(arg):view(guide.getUri(source), 'any')
                    )
                end
            else
                local name = arg.name or guide.getKeyName(arg)
                
                -- Check for MTA side tags --
                if name and callingUri then
                    local filename = callingUri:match("([^/]+)%.lua$") or ""
                    local isClientFile = filename:sub(1, 2) == "c_"
                    local isServerFile = filename:sub(1, 2) == "s_"
                    
                    if isClientFile or isServerFile then
                        local skip = false
                        if source.bindDocs then
                            for _, doc in ipairs(source.bindDocs) do
                                if doc.type == 'doc.param' and doc.param and doc.param[1] == name then
                                    if doc.comment and doc.comment.text then
                                        if isClientFile and doc.comment.text:find("%[SERVER%-SIDE%]") then
                                            skip = true
                                        elseif isServerFile and doc.comment.text:find("%[CLIENT%-SIDE%]") then
                                            skip = true
                                        end
                                    end
                                end
                            end
                        end
                        if skip then goto CONTINUE end
                    end
                end
                
                if name then
                    local argNode = vm.compileNode(arg)
                    local optional
                    if argNode:isOptional() then
                        optional = true
                        argNode = argNode:copy()
                        argNode:removeOptional()
                    end
                    args[#args+1] = ('%s%s: %s'):format(
                        name,
                        optional and '?' or '',
                        vm.getInfer(argNode):view(guide.getUri(source), 'any')
                    )
                else
                    args[#args+1] = ('%s'):format(vm.getInfer(arg):view(guide.getUri(source), 'any'))
                end
            end
            ::CONTINUE::
        end
    end
    return args
end

local function asDocFunction(source, callingUri)
    local args = {}
    if not source.args then
        return args
    end
    for i = 1, #source.args do
        local arg = source.args[i]
        local name = arg.name[1]
        
        -- Check for MTA side tags --
        if callingUri then
            local filename = callingUri:match("([^/]+)%.lua$") or ""
            local isClientFile = filename:sub(1, 2) == "c_"
            local isServerFile = filename:sub(1, 2) == "s_"
            
            if isClientFile or isServerFile then
                local skip = false
                if source.bindDocs then
                    for _, doc in ipairs(source.bindDocs) do
                        if doc.type == 'doc.param' and doc.param and doc.param[1] == name then
                            if doc.comment and doc.comment.text then
                                if isClientFile and doc.comment.text:find("%[SERVER%-SIDE%]") then
                                    skip = true
                                elseif isServerFile and doc.comment.text:find("%[CLIENT%-SIDE%]") then
                                    skip = true
                                end
                            end
                        end
                    end
                end
                if skip then goto CONTINUE end
            end
        end
        
        args[i] = ('%s%s: %s'):format(
            name,
            arg.optional and '?' or '',
            arg.extends and vm.getInfer(arg.extends):view(guide.getUri(source), 'any') or 'any'
        )
        ::CONTINUE::
    end
    return args
end

return function (source, callingUri)
    if source.type == 'function' then
        return asFunction(source, callingUri)
    end
    if source.type == 'doc.type.function' then
        return asDocFunction(source, callingUri)
    end
    return {}
end
