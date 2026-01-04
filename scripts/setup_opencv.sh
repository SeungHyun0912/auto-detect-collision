#!/bin/bash

# OpenCV 설치 스크립트
# 사용법: ./scripts/setup_opencv.sh

set -e

echo "=== OpenCV 설치 스크립트 ==="

# OS 감지
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    echo "macOS 감지됨"
    if command -v brew &> /dev/null; then
        echo "Homebrew를 사용하여 OpenCV 설치 중..."
        brew install opencv
        echo "OpenCV 설치 완료!"
        echo "OpenCV 버전:"
        pkg-config --modversion opencv4
    else
        echo "Error: Homebrew가 설치되어 있지 않습니다."
        echo "https://brew.sh 에서 Homebrew를 먼저 설치해주세요."
        exit 1
    fi
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    echo "Linux 감지됨"
    if command -v apt-get &> /dev/null; then
        echo "apt-get을 사용하여 OpenCV 설치 중..."
        sudo apt-get update
        sudo apt-get install -y libopencv-dev
        echo "OpenCV 설치 완료!"
        echo "OpenCV 버전:"
        pkg-config --modversion opencv4
    elif command -v yum &> /dev/null; then
        echo "yum을 사용하여 OpenCV 설치 중..."
        sudo yum install -y opencv-devel
        echo "OpenCV 설치 완료!"
    else
        echo "Error: 지원되는 패키지 매니저를 찾을 수 없습니다."
        exit 1
    fi
else
    echo "Error: 지원되지 않는 운영체제입니다."
    echo "Windows 사용자는 vcpkg를 사용하여 OpenCV를 설치해주세요:"
    echo "  vcpkg install opencv4"
    exit 1
fi

echo ""
echo "=== 설치 완료 ==="
echo "이제 다음 명령어로 프로젝트를 빌드할 수 있습니다:"
echo "  mkdir build && cd build"
echo "  cmake .."
echo "  cmake --build ."
