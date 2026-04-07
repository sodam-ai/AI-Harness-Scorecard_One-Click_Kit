# AI Harness Scorecard

> **AI 프로젝트의 안전성과 거버넌스를 클릭 한 번으로 점수화.**
> 31가지 모범 사례 규칙을 검사하고 A ~ F 등급을 반환합니다.

<div align="right">
  <a href="./README.md">🇺🇸 English</a> &nbsp;|&nbsp; <a href="./README.ko.md">🇰🇷 한국어</a>
</div>

[![GitHub Marketplace](https://img.shields.io/badge/GitHub%20Actions-AI%20Harness%20Scorecard-blue?logo=github)](https://github.com/marketplace/actions/ai-harness-scorecard)
[![Python](https://img.shields.io/badge/Python-3.10%2B-yellow?logo=python)](https://www.python.org/downloads/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D4?logo=windows)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green)](./LICENSE)

---

## 이게 뭔가요?

**AI Harness Scorecard**는 어떤 Git 저장소든 스캔해서 **31가지 AI 거버넌스 항목**으로 점수를 매겨주는 무료 Windows 도구입니다. 여러분의 프로젝트에 AI 생성 코드를 위한 적절한 안전장치가 있는지 알려줍니다. 아키텍처 문서, 브랜치 보호, 코드 리뷰 필수 설정, 감사 추적 등을 확인합니다.

**개발자가 아니어도** 사용할 수 있습니다. 파일을 더블클릭하고 화면의 안내만 따르면 됩니다.

---

## 누구를 위한 도구인가요?

| 사용자 | 도움이 되는 방식 |
|---|---|
| 개발자 / 엔지니어 | AI 기능을 출시하기 전에 저장소를 빠르게 감사 |
| 팀장 / 관리자 | 프로젝트 전반의 거버넌스 기준 검증 |
| 비기술 사용자 | 클릭 한 번으로 스캔 — 명령어 불필요 |
| AI 바이브코더 | AI로 만든 프로젝트가 안전 규칙을 통과하는지 확인 |

---

## 등급 시스템

스캔 후 영문 등급을 받습니다:

| 등급 | 라벨 | 의미 |
|---|---|---|
| **A** | EXCELLENT (탁월) | 강력한 안전장치. AI 코드가 잘 보호되어 있습니다. |
| **B** | GOOD (좋음) | 좋은 기반. 일부 빈틈이 남아 있습니다. |
| **C** | FAIR (보통) | 기본적인 관행. 안전한 AI 확장에는 부족합니다. |
| **D** | WEAK (취약) | 큰 빈틈. AI 코드에 숨겨진 문제가 있을 수 있습니다. |
| **F** | VERY BAD (매우 나쁨) | 안전장치 없음. AI 출력이 완전히 감사되지 않습니다. |

---

## 빠른 시작 (기술 지식 불필요)

### 1단계 — Python 설치 (최초 1회)

1. **https://www.python.org/downloads/** 에 접속
2. 큰 노란색 **"Download Python"** 버튼 클릭
3. 설치 파일 실행
4. **중요:** 첫 화면에서 **"Add Python to PATH"** 체크박스를 반드시 체크
5. **Install Now** 클릭 후 완료될 때까지 대기

### 2단계 — 도구 설치

1. `INSTALL.bat`, `RUN.bat`, `UNINSTALL.bat`이 있는 폴더 열기
2. **`INSTALL.bat`** 더블클릭
3. 다운로드 및 설치 완료까지 1~3분 대기
4. **"Open RUN.bat now?"** 질문이 나오면 `Y` 입력 후 Enter

### 3단계 — 스캔 실행

1. **`RUN.bat`** 더블클릭
2. 스캔할 대상 선택:
   - **옵션 1** — 이 폴더 자체 스캔 (즉시, 인터넷 불필요)
   - **옵션 2** — 내 컴퓨터의 다른 폴더 스캔
   - **옵션 3** — GitHub 저장소 스캔 (URL 붙여넣기)
3. 화면에서 등급 확인

끝입니다. 명령어도, 설정 파일 편집도 필요 없습니다.

---

## 주요 기능

### 스캔

| 옵션 | 설명 |
|---|---|
| **1 · 이 폴더 등급 평가** | RUN.bat가 있는 폴더를 스캔. 오프라인 작동. |
| **2 · 로컬 폴더 등급 평가** | 내 컴퓨터의 아무 폴더 경로를 직접 입력. |
| **3 · GitHub 저장소 등급 평가** | GitHub URL 붙여넣기 — 도구가 복제 후 스캔하고 삭제. |

### 리포트 저장

| 옵션 | 출력 파일 | 형식 |
|---|---|---|
| **5 · Markdown 리포트 저장** | `scorecard-report.md` | 사람이 읽을 수 있는 문서 |
| **6 · JSON 데이터 리포트 저장** | `scorecard-report.json` | 기계가 읽을 수 있는 데이터 |
| **7 · 배지 파일 생성** | `scorecard-badge.json` | GitHub README용 배지 |

### 자동 수정 (Auto-Fix)

**옵션 8**은 검사를 통과할 수 있도록 누락된 템플릿 파일을 자동으로 생성합니다:

| 생성되는 파일 | 통과하는 검사 항목 |
|---|---|
| `ARCHITECTURE.md` | 아키텍처 + 모듈 경계 검사 |
| `CLAUDE.md` | 에이전트 지침 + AI 규범 검사 |
| `docs/adr/001-*.md` | 아키텍처 결정 기록(ADR) 검사 |
| `CONTRIBUTING.md` | 소규모 배치 강제(Small Batch Enforcement) 검사 |

> **중요:** 파일 생성 후 반드시 실제 프로젝트 내용에 맞게 편집하세요.

### GitHub 로그인 (선택사항)

**옵션 4**에서 GitHub 개인 액세스 토큰으로 로그인할 수 있습니다.

로그인하면 GitHub API를 통해서만 확인 가능한 추가 검사가 활성화됩니다:
- 브랜치 보호 규칙이 활성화되어 있는가?
- 필수 코드 리뷰가 설정되어 있는가?
- GitHub Actions CI 파이프라인이 동작 중인가?

토큰 없이도 로컬 파일 검사 20개 이상은 정상 실행됩니다.

---

## 설치

### 요구 사항

| 항목 | 최소 버전 | 확인 방법 |
|---|---|---|
| Windows | 10 또는 11 | 이미 사용 중 |
| Python | 3.10 이상 | 명령 프롬프트에서 `python --version` |
| Git *(선택)* | 아무 버전 | GitHub URL 스캔 시에만 필요 |

### 설치 방법

```
1. INSTALL.bat 더블클릭
2. 1~3분 대기
3. 완료
```

설치가 실패하면 `INSTALL.bat`을 우클릭 → **관리자 권한으로 실행**을 선택하세요.

### 설치 확인

`RUN.bat` → 옵션 **9** → 옵션 **1** 에서 설치된 버전을 확인할 수 있습니다.

---

## GitHub 토큰 설정 (선택사항이지만 권장)

GitHub 토큰이 있으면 브랜치 보호 및 CI 검사가 활성화됩니다.

1. **https://github.com/settings/tokens** 에 접속
2. **Generate new token (classic)** 클릭
3. 이름 입력: `AI Harness Scorecard`
4. 다음 항목 체크:
   - `repo` (저장소 전체 제어)
   - `read:org` (조직 및 팀 멤버십 읽기)
5. **Generate token** 클릭 — 토큰 복사 (`ghp_`로 시작)
6. `RUN.bat` → 옵션 **4** → 옵션 **1** → 토큰 붙여넣기

토큰 저장 위치: `%USERPROFILE%\.ai_harness_token`

> **보안:** 이 파일을 비공개로 유지하세요. 절대 다른 사람과 공유하지 마세요.

---

## CLI 명령어 (고급 사용자용)

메뉴 대신 커맨드라인을 선호한다면:

```bash
# 현재 폴더 등급 평가
ai-harness-scorecard assess .

# GitHub 토큰과 함께 등급 평가
ai-harness-scorecard assess . --github-token ghp_XXXXXX

# Markdown 리포트 저장
ai-harness-scorecard assess . --format markdown -o report.md

# JSON 리포트 저장
ai-harness-scorecard assess . --format json

# 배지 파일 생성
ai-harness-scorecard assess . --badge badge.json
```

---

## 폴더 구조

```
ai-harness-scorecard/
├── INSTALL.bat          ← 최초 1회 실행 (설치)
├── RUN.bat              ← 메인 프로그램 — 매번 이걸 실행
├── UNINSTALL.bat        ← 깔끔하게 전체 제거
├── README.md            ← 이 파일 (영어)
├── README.ko.md         ← 이 파일 (한국어)
├── LICENSE              ← 라이선스 조건
│
└── (스캔 후 자동 생성)
    ├── scorecard-report.md      ← Markdown 리포트
    ├── scorecard-report.json    ← JSON 리포트
    └── scorecard-badge.json     ← GitHub README용 배지
```

---

## 제거 방법

1. **`UNINSTALL.bat`** 더블클릭
2. `Y` 입력 후 Enter로 확인
3. 다음 항목이 제거됩니다:
   - `ai-harness-scorecard` Python 패키지
   - 저장된 GitHub 토큰 (`%USERPROFILE%\.ai_harness_token`)
   - 이 폴더의 모든 리포트 파일

---

## 업데이트 방법

`RUN.bat` → 옵션 **9** → 옵션 **2** → 자동으로 최신 버전 다운로드.

---

## 문제 해결

### "Python is not installed" 오류
https://www.python.org/downloads/ 에서 Python을 설치하세요. 설치 중 **"Add Python to PATH"** 체크박스를 반드시 체크해야 합니다.

### "ai-harness-scorecard not found" 오류
`RUN.bat` 실행 전에 `INSTALL.bat`을 먼저 실행해야 합니다.

### 설치 실패
`INSTALL.bat`을 우클릭 → **관리자 권한으로 실행** 을 선택하세요.

### "Could not clone the repository" 오류
- GitHub URL이 정확한지 확인 (예: `https://github.com/username/reponame`)
- Git이 설치되어 있는지 확인: https://git-scm.com/download/win
- 비공개 저장소는 Git 인증 정보 또는 GitHub 토큰이 필요합니다

### 토큰이 수락되지 않음
`ghp_` 또는 `github_pat_`으로 시작하는지 확인하세요. 토큰은 대소문자를 구분합니다.

### 리포트 등급이 이상함
자동 수정으로 생성된 템플릿 파일을 편집한 후 다시 스캔하세요. 빈 템플릿은 파일이 존재하는 것으로 인식되지만, 일부 검사를 완전히 통과하지 못할 수 있습니다.

---

## 운영 시 주의사항

- **토큰 보안:** `%USERPROFILE%\.ai_harness_token`은 평문으로 저장됩니다. 공유 드라이브나 Git 저장소에 저장하지 마세요.
- **임시 파일:** 스캔 중 `%TEMP%\ais_*.py` 형태의 헬퍼 스크립트가 생성됩니다. 프로그램 종료 시 자동 삭제됩니다.
- **GitHub URL 스캔:** 임시 클론이 `%TEMP%\ais_clone_XXXX`에 생성되고 스캔 직후 삭제됩니다.
- **데이터 외부 전송 없음:** GitHub 토큰 제공 시 GitHub API에만 요청이 전송됩니다. 그 외 외부로 전송되는 데이터는 없습니다.
- **오프라인 사용:** 옵션 1, 2 (로컬 폴더 스캔)는 인터넷 연결 없이 작동합니다.
- **관리자 권한:** 일반적인 사용에는 불필요합니다. 시스템 Python 제한으로 일반 설치가 실패할 때만 필요합니다.

---

## 관련 링크

- GitHub Actions 마켓플레이스: https://github.com/marketplace/actions/ai-harness-scorecard
- 업스트림 패키지: https://github.com/markmishaev76/ai-harness-scorecard
- Python 다운로드: https://www.python.org/downloads/
- Git 다운로드: https://git-scm.com/download/win

---

## 라이선스

MIT 라이선스 — Copyright (c) 2025 SoDam AI Studio

전체 조건은 [LICENSE](./LICENSE) 를 참조하세요.
