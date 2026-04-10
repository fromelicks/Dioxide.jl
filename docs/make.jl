using Documenter
using Dioxide

makedocs(
    sitename = "Dioxide.jl",
    format = Documenter.HTML(),
    warnonly = true,  # everything is just a warning
    modules = [Dioxide],
    pages = [
        "Overview" => "index.md",
        "api.md",
        "Manual" => [
            "tutorial/first_steps.md",
            "tutorial/request_types.md",
            "tutorial/path_parameters.md",
            "tutorial/query_parameters.md",
            "tutorial/request_body.md",
            "tutorial/cron_scheduling.md",
            "tutorial/bigger_applications.md",
            "tutorial/oauth2.md"
        ]
    ]
)

# Documenter can also automatically deploy documentation to gh-pages.
# See "Hosting Documentation" and deploydocs() in the Documenter manual
# for more information.
deploydocs(
    repo = "github.com/fromelicks/Dioxide.jl.git",
    push_preview = false
)
