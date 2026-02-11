# make a function that will include GoogleTest via FetchContent.  It should take
# a single argument: the target to which GoogleTest should be linked.

function(include_google_test target)
    include(FetchContent)

    FetchContent_Declare(
        googletest
        GIT_REPOSITORY https://github.com/google/googletest.git
        GIT_TAG        v1.17.0
        )
    FetchContent_MakeAvailable(googletest)
    target_link_libraries(${target} PRIVATE gtest_main)
endfunction()