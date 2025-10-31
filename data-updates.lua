for type_name in pairs(defines.prototypes.item) do
    if data.raw[type_name] then
        local modified_recipes = {}
        for k, item in pairs(data.raw[type_name]) do
            local recipe_name = item.name .. "-augmenting"
            local recipe = data.raw.recipe[recipe_name]
            if recipe ~= nil and data.raw.recipe[recipe_name].auto_recycle ~= false then
                recipe.auto_recycle = false
                table.insert(modified_recipes, recipe)
                log("Applying auto_recycle = false for " .. recipe_name)
            end
        end
        log("Commit " .. #modified_recipes .. " recipes")
        data:extend(modified_recipes)
    end
end
