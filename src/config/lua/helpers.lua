--- Declare sources in project root.
---@param ... Path|Path[]
---@return Source[]
function sources(...)
    local sources = {}
    for _, v in ipairs({ ... }) do
        if type(v) == "table" then
            for _, path in ipairs(v) do
                table.insert(sources, fab.resolve_source(path))
            end
        else
            table.insert(sources, fab.resolve_source(v))
        end
    end

    return sources
end

--- Get an artifact name for a given source file.
--- @param source Source
--- @return string
function generator_artifact_name(source)
    return "gen_" .. source.path:gsub("_", "__"):gsub("[^A-Za-z0-9._-]", "_")
end

--- Generate artifacts from sources based on their file extension.
--- The artifacts are grouped by extension, sorted by extension.
--- @param sources Source[]
--- @param generators { [string]: fun(sources: Source[]): Artifact[] }
--- @return Artifact[]
function generate(sources, generators)
    local extensions = table.keys(generators)
    table.sort(extensions)

    local artifacts = {}
    for _, extension in ipairs(extensions) do
        local matched = {}
        for _, source in ipairs(sources) do
            if source.path:ends_with("." .. extension) then
                table.insert(matched, source)
            end
        end

        if #matched > 0 then
            table.extend(artifacts, generators[extension](matched))
        end
    end

    return artifacts
end
