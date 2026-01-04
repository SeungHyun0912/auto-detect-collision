# 메인 실행 파일
if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/main.cpp)
    add_executable(collision_detector main.cpp)

    target_link_libraries(collision_detector PRIVATE
        ${OpenCV_LIBS}
        core
        vision
        detection
    )

    # 설치
    install(TARGETS collision_detector DESTINATION bin)
endif()
