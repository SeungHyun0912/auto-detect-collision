cmake_minimum_required(VERSION 3.13)
project(AutoDetectCollision VERSION 1.0.0 LANGUAGES CXX)

# C++ 표준 설정 (OpenCV 4.x는 C++11, 5.x는 C++17 권장)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# 코드 완성 도구를 위한 compile_commands.json 생성
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# 빌드 타입 기본값 설정
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# 컴파일러 옵션
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# OpenCV 패키지 찾기
find_package(OpenCV REQUIRED COMPONENTS core imgproc videoio highgui calib3d features2d)

# 프로젝트 인클루드 디렉토리
include_directories(
    ${PROJECT_SOURCE_DIR}/include
    ${OpenCV_INCLUDE_DIRS}
)

# 서브디렉토리 추가
add_subdirectory(src)
add_subdirectory(apps)

# 테스트 활성화
option(BUILD_TESTS "Build tests" ON)
if(BUILD_TESTS)
    enable_testing()
    add_subdirectory(tests)
endif()

# 설치 규칙
install(DIRECTORY include/ DESTINATION include)
install(DIRECTORY assets/ DESTINATION share/auto_detect_collision)
