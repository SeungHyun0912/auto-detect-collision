# 아키텍처 설계

## 개요

이 문서는 Auto Detect Collision 프로젝트의 전체 아키텍처를 설명합니다.

## 시스템 아키텍처

### 레이어 구조

```
┌─────────────────────────────────────┐
│      Application Layer              │
│  (apps/collision_detector)          │
└───────────────┬─────────────────────┘
                │
┌───────────────▼─────────────────────┐
│      Detection Layer                │
│  - ObstacleDetector                 │
│  - DistanceEstimator                │
│  - CollisionPredictor               │
└───────────────┬─────────────────────┘
                │
┌───────────────▼─────────────────────┐
│      Vision Layer                   │
│  - CameraInterface                  │
│  - ImagePreprocessor                │
│  - FeatureExtractor                 │
└───────────────┬─────────────────────┘
                │
┌───────────────▼─────────────────────┐
│      Core Layer                     │
│  - Config                           │
│  - Logger                           │
│  - Utils                            │
└─────────────────────────────────────┘
```

## 모듈 설명

### Core 모듈

기본적인 시스템 기능을 제공합니다.

**주요 컴포넌트:**
- **Config**: 설정 파일 로드 및 관리
- **Logger**: 로깅 시스템
- **Utils**: 유틸리티 함수들

### Vision 모듈

영상 처리 및 분석 기능을 제공합니다.

**주요 컴포넌트:**
- **CameraInterface**: 카메라 입력 처리
  - 단일/스테레오 카메라 지원
  - 프레임 캡처 및 버퍼링

- **ImagePreprocessor**: 영상 전처리
  - 노이즈 제거
  - 명암 보정
  - 엣지 감지 (Canny, Sobel 등)

- **FeatureExtractor**: 특징 추출
  - 윤곽선 감지
  - 키포인트 추출
  - 특징 매칭

### Detection 모듈

장애물 감지 및 충돌 예측 기능을 제공합니다.

**주요 컴포넌트:**
- **ObstacleDetector**: 장애물 감지
  - 객체 인식
  - 분류 (기둥, 벽, 이동 장애물 등)

- **DistanceEstimator**: 거리 추정
  - 스테레오 비전 기반 깊이 추정
  - 디스패리티 맵 계산

- **CollisionPredictor**: 충돌 위험 평가
  - 안전 거리 계산
  - 위험도 평가
  - 회피 경로 제안

## 데이터 흐름

```
Camera Input
    ↓
Image Preprocessing
    ↓
Feature Extraction
    ↓
Obstacle Detection
    ↓
Distance Estimation
    ↓
Collision Prediction
    ↓
Decision Output
```

## 성능 고려사항

### 실시간 처리

- **목표 프레임률**: 30 FPS 이상
- **단일 프레임 처리 시간**: < 33ms
- **멀티스레딩**: 프레임 캡처와 처리 병렬화

### 최적화 전략

1. **GPU 가속**: OpenCV CUDA 모듈 활용
2. **ROI (Region of Interest)**: 관심 영역만 처리
3. **캐싱**: 중간 결과 재사용
4. **파이프라인**: 스테이지별 병렬 처리

## 확장성

### 향후 추가 예정 기능

- 딥러닝 기반 객체 감지 (YOLO 통합)
- 다중 카메라 지원
- ROS 통합
- Point Cloud Library (PCL) 지원

## 설정 관리

설정 파일은 YAML 또는 JSON 형식으로 관리됩니다.

**주요 설정 항목:**
- 카메라 파라미터 (해상도, FPS, 캘리브레이션)
- 알고리즘 파라미터 (임계값, 필터 크기)
- 성능 설정 (스레드 수, GPU 사용 여부)
- 로깅 레벨

## 에러 처리

- 예외 처리를 통한 안전한 에러 복구
- 로깅을 통한 에러 추적
- Graceful degradation (단계적 기능 저하)
