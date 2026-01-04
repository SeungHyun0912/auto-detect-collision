# Google Test 설정
include(FetchContent)
FetchContent_Declare(
    googletest
    GIT_REPOSITORY https://github.com/google/googletest.git
    GIT_TAG        v1.14.0
)
# Windows에서 gtest_force_shared_crt 옵션 활성화
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

# 테스트 실행 파일
file(GLOB_RECURSE TEST_SOURCES *_test.cpp)

if(TEST_SOURCES)
    add_executable(run_tests ${TEST_SOURCES})

    target_link_libraries(run_tests PRIVATE
        gtest_main
        gmock_main
        ${OpenCV_LIBS}
        core
        vision
        detection
    )

    target_include_directories(run_tests PRIVATE
        ${PROJECT_SOURCE_DIR}/include
    )

    # CTest 통합
    include(GoogleTest)
    gtest_discover_tests(run_tests)
endif()
