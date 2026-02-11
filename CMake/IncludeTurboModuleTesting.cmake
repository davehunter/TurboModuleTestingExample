# make a function that will include GoogleTest via FetchContent.  It should take
# a single argument: the target to which GoogleTest should be linked.

macro(include_turbo_module_testing app_path)
    include(FetchContent)

    FetchContent_Declare(
        TurboModuleTesting
        GIT_REPOSITORY git@github.com:davehunter/TurboModuleTesting.git
        GIT_TAG        4ece4320ec3516f46c8033059d8d060efabdae19
        )
    FetchContent_MakeAvailable(TurboModuleTesting)

    TurboModuleTesting_ConfigureBasedOnApp("${app_path}")
endmacro()