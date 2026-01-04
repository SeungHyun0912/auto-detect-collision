# Core 라이브러리
file(GLOB_RECURSE CORE_SOURCES core/*.cpp)
file(GLOB_RECURSE CORE_HEADERS ${PROJECT_SOURCE_DIR}/include/auto_detect_collision/core/*.hpp)

if(CORE_SOURCES)
    add_library(core ${CORE_SOURCES} ${CORE_HEADERS})
    target_include_directories(core PUBLIC
        ${PROJECT_SOURCE_DIR}/include
    )
    target_link_libraries(core PUBLIC ${OpenCV_LIBS})
endif()

# Vision 라이브러리
file(GLOB_RECURSE VISION_SOURCES vision/*.cpp)
file(GLOB_RECURSE VISION_HEADERS ${PROJECT_SOURCE_DIR}/include/auto_detect_collision/vision/*.hpp)

if(VISION_SOURCES)
    add_library(vision ${VISION_SOURCES} ${VISION_HEADERS})
    target_include_directories(vision PUBLIC
        ${PROJECT_SOURCE_DIR}/include
    )
    target_link_libraries(vision PUBLIC
        ${OpenCV_LIBS}
        core
    )
endif()

# Detection 라이브러리
file(GLOB_RECURSE DETECTION_SOURCES detection/*.cpp)
file(GLOB_RECURSE DETECTION_HEADERS ${PROJECT_SOURCE_DIR}/include/auto_detect_collision/detection/*.hpp)

if(DETECTION_SOURCES)
    add_library(detection ${DETECTION_SOURCES} ${DETECTION_HEADERS})
    target_include_directories(detection PUBLIC
        ${PROJECT_SOURCE_DIR}/include
    )
    target_link_libraries(detection PUBLIC
        ${OpenCV_LIBS}
        core
        vision
    )
endif()
