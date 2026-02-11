# make a function that will include GoogleTest via FetchContent.  It should take
# a single argument: the target to which GoogleTest should be linked.

macro(include_turbo_module_testing app_path)
    include(FetchContent)

    FetchContent_Declare(
        TurboModuleTesting
        GIT_REPOSITORY https://github.com/davehunter/TurboModuleTesting.git
        GIT_TAG        v0.0.2
        )
    FetchContent_MakeAvailable(TurboModuleTesting)

    TurboModuleTesting_ConfigureBasedOnApp("${app_path}")
endmacro()