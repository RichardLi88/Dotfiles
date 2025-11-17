return {
    "seblyng/roslyn.nvim",
    ft = "cs",
    opts = {
        config = {
            settings = {
                ["csharp|inlay_hints"] = {
                    dotnet_show_completion_items_from_unimported_namespaces = true,
                    dotnet_show_name_completion_suggestions = true
                },
                ["csharp|symbol_search"] = {
                    dotnet_search_reference_assemblies = true,
                }
            },
        }
    }
}
