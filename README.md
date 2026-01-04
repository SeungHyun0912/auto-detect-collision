# Auto Detect Collision

OpenCV 기반 실시간 장애물 감지 및 충돌 회피 시스템

## 프로젝트 개요

이 프로젝트는 C++와 OpenCV를 활용하여 카메라를 통한 영상 데이터를 분석하고, 장애물이나 기둥과 같은 물체를 안전하게 지나갈 수 있는지 판단하는 기능을 제공합니다.

## 주요 기능

- 실시간 영상 처리 및 분석
- 장애물 감지 및 분류
- 안전 거리 계산
- 충돌 위험 평가

## 프로젝트 구조

```
auto-detect-collision/
├── include/                      # 공개 헤더 파일
│   └── auto_detect_collision/
│       ├── core/                 # 핵심 기능
│       ├── vision/               # 영상 처리
│       └── detection/            # 장애물 감지
├── src/                          # 소스 파일
│   ├── core/
│   ├── vision/
│   └── detection/
├── apps/                         # 실행 파일
├── tests/                        # 단위 테스트
├── assets/                       # 런타임 리소스
│   ├── images/
│   ├── config/
│   └── models/
├── docs/                         # 문서
└── scripts/                      # 빌드/배포 스크립트
```

## 필수 요구사항

### 시스템 요구사항
- macOS 10.15 이상 (또는 Linux/Windows)
- CMake 3.13 이상
- C++17 호환 컴파일러 (GCC 7+, Clang 5+, MSVC 2017+)

### 의존성
- OpenCV 4.x 이상
- Google Test (테스트용, 자동 다운로드)

## 설치 방법

### 1. OpenCV 설치

#### macOS (Homebrew 사용)
```bash
brew install opencv
```

#### Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install libopencv-dev
```

#### Windows (vcpkg 사용)
```bash
vcpkg install opencv4
```

### 2. 프로젝트 빌드

```bash
# 저장소 클론
git clone https://github.com/yourusername/auto-detect-collision.git
cd auto-detect-collision

# 빌드 디렉토리 생성
mkdir build
cd build

# CMake 설정
cmake ..

# 빌드 실행
cmake --build . -j8
```

### 3. 실행

```bash
# 메인 프로그램 실행
./apps/collision_detector

# 테스트 실행
./tests/run_tests
```

## 개발 환경 설정

### VSCode 사용자

이 프로젝트는 VSCode에 최적화되어 있습니다. 다음 확장 프로그램 설치를 권장합니다:

- C/C++ Extension Pack
- CMake Tools
- clangd (선택사항, 더 나은 코드 완성)

프로젝트를 열면 자동으로 CMake가 구성됩니다.

### 빌드 및 실행 단축키

VSCode에서:
- `Cmd+Shift+B` (Mac) / `Ctrl+Shift+B` (Windows/Linux): 빌드
- `F5`: 디버그 모드로 실행

## 코드 품질 도구

### Clang-Format

코드 포맷팅은 저장 시 자동으로 적용됩니다. 수동으로 실행하려면:

```bash
find src include apps tests -name "*.cpp" -o -name "*.hpp" | xargs clang-format -i
```

### Clang-Tidy

정적 분석 실행:

```bash
cmake -DCMAKE_CXX_CLANG_TIDY=clang-tidy ..
cmake --build .
```

## 테스트

프로젝트는 Google Test 프레임워크를 사용합니다:

```bash
# 모든 테스트 실행
cd build
ctest --output-on-failure

# 또는
./tests/run_tests
```

## 아키텍처

### Core 모듈
- 기본 데이터 구조 및 유틸리티
- 설정 관리
- 로깅 시스템

### Vision 모듈
- 카메라 인터페이스
- 영상 전처리
- 특징 추출

### Detection 모듈
- 장애물 감지 알고리즘
- 거리 추정
- 충돌 위험 평가

## 기여 방법

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다. 자세한 내용은 [LICENSE](LICENSE) 파일을 참조하세요.

## 연락처

프로젝트 관리자 - your.email@example.com

프로젝트 링크: [https://github.com/yourusername/auto-detect-collision](https://github.com/yourusername/auto-detect-collision)

## 참고 자료

- [OpenCV Documentation](https://docs.opencv.org/)
- [CMake Documentation](https://cmake.org/documentation/)
- [Google Test Documentation](https://google.github.io/googletest/)
