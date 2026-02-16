macro(include_turbo_module_testing app_path)
    include(FetchContent)

    FetchContent_GetProperties(TurboModuleTesting)
    if(NOT turbomoduletesting_POPULATED)
        FetchContent_Declare(
            TurboModuleTesting
            GIT_REPOSITORY https://github.com/davehunter/TurboModuleTesting.git
            GIT_TAG        v0.0.2
            )
        FetchContent_MakeAvailable(TurboModuleTesting)
    endif()

    TurboModuleTesting_ConfigureBasedOnApp("${app_path}")
endmacro()