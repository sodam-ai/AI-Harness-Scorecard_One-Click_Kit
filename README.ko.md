# AI Harness Scorecard — 원클릭 키트 (Windows)

> **AI 프로젝트의 안전성과 거버넌스를 클릭 한 번으로 점수화.**
> 31가지 모범 사례 규칙을 검사하고 **A ~ F 등급**을 돌려줍니다. 개발자가 아니어도 됩니다.

<div align="right">
  <a href="./README.md">🇺🇸 English</a> &nbsp;|&nbsp; <a href="./README.ko.md">🇰🇷 한국어</a>
</div>

[![Python](https://img.shields.io/badge/Python-3.10%2B-yellow?logo=python)](https://www.python.org/downloads/)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D4?logo=windows)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue)](./LICENSE)

---

> ### 📘 컴퓨터·AI가 처음이세요?
> 이 README는 **빠른 요약본**입니다. 단어 하나하나까지 풀어 설명한 **왕초보 완전 가이드**가 따로 있습니다.
> - 🇰🇷 한국어: 👉 **[사용설명서.md](./사용설명서.md)** (용어 사전 · 모든 메뉴 · 모든 오류 대처 · FAQ)
> - 🇺🇸 영어: 👉 **[USER_GUIDE.md](./USER_GUIDE.md)** (동일 내용 영어판)
>
> 처음이라면 위 가이드를 먼저 보시는 걸 강력히 권합니다.

---

## 📑 목차

1. [이게 뭔가요?](#이게-뭔가요)
2. [작동 방법 (한눈에)](#작동-방법-한눈에)
3. [누구를 위한 도구인가요?](#누구를-위한-도구인가요)
4. [⚡ 3단계 빠른 시작](#-3단계-빠른-시작)
5. [⬇️ 다운로드 방법](#️-다운로드-방법)
6. [사전 준비물 (필요 프로그램)](#사전-준비물-필요-프로그램)
7. [🖥️ 메인 메뉴](#️-메인-메뉴-runbat을-실행하면-나오는-화면)
8. [메뉴 전체 설명](#메뉴-전체-설명)
9. [🔁 자주 쓰는 워크플로우](#-자주-쓰는-워크플로우)
10. [등급 시스템](#등급-시스템)
11. [AUTO-FIX (점수 올리기)](#auto-fix-메뉴-8--점수-올리기)
12. [GitHub 토큰 (선택)](#github-토큰-선택)
13. [📁 파일·문서 위치](#-파일문서-위치-어디에-뭐가-있나요)
14. [업데이트 / 제거](#업데이트--제거)
15. [문제·오류 대처](#문제오류-대처-요약)
16. [안전 / 개인정보](#안전--개인정보)
17. [CLI 명령어 (고급)](#cli-명령어-고급-사용자용)
18. [관련 링크](#관련-링크) · [라이선스](#라이선스)

---

## 이게 뭔가요?

요즘은 **AI에게 코드를 대신 짜 달라고** 하는 일이 많습니다. 그런데 AI가 만든 코드를 검토 없이 쓰면 위험할 수 있습니다.

**AI Harness Scorecard**는 어떤 Git 저장소(프로젝트 폴더)든 스캔해서 **31가지 AI 거버넌스 항목**으로 점수를 매겨주는 무료 Windows 도구입니다. 아키텍처 문서, 브랜치 보호, 코드 리뷰 필수 설정, 감사 추적 등 **"AI 코드를 안전하게 다룰 준비"가 되어 있는지**를 학교 성적표처럼 **A~F 등급**으로 알려줍니다.

> 🏥 건강검진과 같습니다. **폴더를 검진해서 안전 점수를 알려줄 뿐, 파일에 손대지 않습니다.**

**개발자가 아니어도** 사용할 수 있습니다. 파일을 더블클릭하고 화면의 번호만 누르면 됩니다.

> ℹ️ 이 키트는 실제 검사 엔진인 오픈소스 파이썬 패키지 [`ai-harness-scorecard`](https://github.com/markmishaev76/ai-harness-scorecard) 위에 얹은 **윈도우 런처(.bat) + 한국어/영어 안내서**입니다. 복잡한 명령어 대신 더블클릭과 번호 선택으로 쓰게 해 줍니다.

---

## 작동 방법 (한눈에)

```
[ 더블클릭 RUN.bat ]
        │
        ▼
  ┌──────────────────────────────┐
  │  메뉴에서 번호 선택 (1~9, 0)   │
  └──────────────────────────────┘
        │
        ├─ 1/2: 내 컴퓨터 폴더를 그 자리에서 검사 (인터넷 불필요)
        │
        ├─ 3: GitHub 주소 → 임시 폴더에 복제 → 검사 → 복제본 자동 삭제
        │
        ▼
  검사 엔진(ai-harness-scorecard)이 31개 항목 점검
        │
        ▼
  화면에 점수(0~100) + 등급(A~F) + 항목별 분석 표시
        │
        ├─ (선택) 5/6/7: 결과를 .md / .json / 배지 파일로 저장
        └─ (선택) 8: 부족한 파일을 템플릿으로 자동 생성해 점수 올리기
```

- **읽기 전용 검진:** 검사 대상 폴더의 파일을 고치거나 지우지 않습니다.
- **오프라인 가능:** 메뉴 1·2(내 폴더 검사)는 인터넷 없이 동작합니다.
- **자동 정리:** 검사용 임시 파일과 GitHub 복제본은 끝나면 스스로 삭제됩니다.

---

## 누구를 위한 도구인가요?

| 사용자 | 도움이 되는 방식 |
|---|---|
| 개발자 / 엔지니어 | AI 기능을 출시하기 전에 저장소를 빠르게 감사 |
| 팀장 / 관리자 | 프로젝트 전반의 거버넌스 기준 검증 |
| 비기술 사용자 | 클릭 한 번으로 스캔 — 명령어 불필요 |
| AI 바이브코더 | AI로 만든 프로젝트가 안전 규칙을 통과하는지 확인 |

---

## ⚡ 3단계 빠른 시작

> 더 자세한 단계별 안내(그림·용어 설명 포함)는 **[사용설명서.md](./사용설명서.md)** 참고.

### 1단계 — Python 설치 (최초 1회)
1. **https://www.python.org/downloads/** 접속
2. 노란색 **"Download Python"** 버튼 클릭 → 설치 파일 실행
3. ⚠️ 첫 화면 맨 아래 **"Add Python to PATH"** 체크박스를 **반드시 체크**
4. **Install Now** 클릭 후 완료까지 대기

### 2단계 — 도구 설치 (최초 1회)
1. `INSTALL.bat`, `RUN.bat`이 있는 폴더 열기
2. **`INSTALL.bat`** 더블클릭 → 1~3분 대기
3. **"Open RUN.bat now?"** 가 나오면 `Y` + Enter

### 3단계 — 스캔 실행 (매번)
1. **`RUN.bat`** 더블클릭
2. 번호 선택: **`1`** = 이 폴더 / **`2`** = 다른 폴더 / **`3`** = GitHub 주소
3. 화면에서 **등급(A~F)** 확인

끝입니다. 명령어도, 설정 파일 편집도 필요 없습니다.

---

## ⬇️ 다운로드 방법

> 이미 이 폴더에 파일들이 있다면 다운로드는 끝난 것입니다. **2단계(설치)로 바로 가세요.**

### 방법 A — ZIP으로 받기 (가장 쉬움, Git 불필요)
1. 이 키트의 GitHub 페이지 접속: **https://github.com/sodam-ai/AI-Harness-Scorecard_One-Click_Kit**
2. 초록색 **`Code`** 버튼 → **`Download ZIP`** 클릭
3. 받은 ZIP 파일 **우클릭 → "압축 풀기"(모두 압축 해제)**
4. 풀린 폴더 안에 `INSTALL.bat`, `RUN.bat`이 보이면 성공
   - 📁 **추천 위치:** `바탕화면`이나 `문서`처럼 **찾기 쉽고 경로가 짧은 곳**에 두세요.

### 방법 B — Git으로 받기 (Git이 있는 경우)
```bash
git clone https://github.com/sodam-ai/AI-Harness-Scorecard_One-Click_Kit.git
```

---

## 사전 준비물 (필요 프로그램)

| 항목 | 필요 여부 | 확인/설치 |
|---|---|---|
| **Windows 10/11** | ✅ 필수 | 이미 사용 중 |
| **Python 3.10+** | ✅ 필수 | 명령 프롬프트에서 `python --version` · 설치: https://www.python.org/downloads/ |
| **인터넷** | ✅ 설치 시 | 설치·GitHub 검사·업데이트 때만 |
| **Git** | ⬜ 선택 | GitHub URL 스캔(메뉴 3) 시에만 · 설치: https://git-scm.com/download/win |
| **GitHub 토큰** | ⬜ 선택 | 웹 설정 검사(브랜치 보호 등) 원할 때만 |

> ✅ = 반드시 필요 / ⬜ = 있으면 좋지만 없어도 됨. **가장 쉬운 시작:** Python만 설치하면 내 폴더 검사(메뉴 1·2)는 바로 됩니다.

---

## 🖥️ 메인 메뉴 (RUN.bat을 실행하면 나오는 화면)

```
 ============================================================
  AI HARNESS SCORECARD  -  MAIN MENU
 ============================================================
   Version : (설치된 버전)
   GitHub  : Not logged in  (scans check local files only)
 ============================================================
  ---- GRADE Checks ----
   1.  Grade THIS folder      이 폴더 검사 (인터넷 불필요)
   2.  Grade a LOCAL folder   내 컴퓨터의 다른 폴더 검사
   3.  Grade a GITHUB REPO    GitHub 주소 붙여넣어 검사

  ---- GITHUB Login ----
   4.  GitHub Login / Logout  로그인하면 검사 항목 증가

  ---- SAVE Reports ----
   5.  Save Markdown report   결과를 .md 문서로 저장
   6.  Save JSON data report  결과를 .json 데이터로 저장
   7.  Generate badge file    README용 점수 배지 생성

  ---- FIX ISSUES ----
   8.  AUTO-FIX               부족한 파일 자동 생성(점수 올리기)

  ---- TOOL ----
   9.  Version / Update / Help  버전 / 업데이트 / 도움말
   0.  Exit                     종료
 ============================================================
   Type a number (0-9) and press ENTER:
```

👉 **원하는 번호를 누르고 Enter** 하면 됩니다. 처음이라면 `1`번으로 가볍게 연습해 보세요.

---

## 메뉴 전체 설명

| 번호 | 기능 | 무엇을 하나요 | 인터넷 |
|---|---|---|---|
| **1** | 이 폴더 검사 | `RUN.bat`이 있는 폴더를 검사 | 불필요 |
| **2** | 로컬 폴더 검사 | 내 컴퓨터의 아무 폴더나 경로 입력해 검사 | 불필요 |
| **3** | GitHub 저장소 검사 | URL 붙여넣기 → 복제 → 검사 → 복사본 자동 삭제 | 필요(+Git) |
| **4** | 로그인 / 로그아웃 | GitHub 토큰 등록/삭제 (웹 설정 검사 활성화) | 필요 |
| **5** | 마크다운 리포트 | `scorecard-report.md` 저장 (사람이 읽기 좋음) | — |
| **6** | JSON 리포트 | `scorecard-report.json` 저장 (프로그램용 데이터) | — |
| **7** | 배지 생성 | `scorecard-badge.json` 생성 (README용 점수 딱지) | — |
| **8** | AUTO-FIX | 누락된 필수 파일을 템플릿으로 자동 생성 | 불필요 |
| **9** | 버전/업데이트/도움말 | 버전 확인·최신화·전체 명령어 보기 | 업데이트 시 필요 |
| **0** | 종료 | 프로그램 끝내기 (임시 파일 정리) | — |

---

## 🔁 자주 쓰는 워크플로우

| 하고 싶은 것 | 이렇게 하세요 |
|---|---|
| 내 폴더 점수 빨리 보기 | `RUN.bat` → `2` → 폴더 경로 붙여넣기 (이 폴더면 `1`) |
| GitHub 프로젝트 점수 보기 | (Git 설치 후) `RUN.bat` → `3` → 주소 붙여넣기 |
| 낮은 점수 올리기 | `RUN.bat` → `8`(AUTO-FIX) → 생성된 파일 내용 채우기 → 다시 검사 |
| 결과를 파일로 공유 | `RUN.bat` → `5` → `scorecard-report.md` 전달 |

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

점수가 낮으면 → 메뉴 **8번(AUTO-FIX)** 으로 누락 파일을 만들고 내용을 채운 뒤 다시 검사하세요.

---

## AUTO-FIX (메뉴 8) — 점수 올리기

검사를 통과하는 데 필요한데 없는 파일을 **템플릿으로 자동 생성**합니다:

| 생성되는 파일 | 통과하는 검사 항목 |
|---|---|
| `ARCHITECTURE.md` | 아키텍처 + 모듈 경계 검사 |
| `CLAUDE.md` | 에이전트 지침 + AI 규범 검사 |
| `docs/adr/001-initial-setup.md` | 아키텍처 결정 기록(ADR) 검사 |
| `CONTRIBUTING.md` | 소규모 배치(작은 PR) 강제 검사 |

> ⚠️ **중요:** 생성된 파일은 **빈 양식**입니다. 반드시 열어서 실제 프로젝트 내용으로 채우세요.
> ✅ **안전:** 이미 있는 파일은 절대 덮어쓰지 않습니다.

---

## GitHub 토큰 (선택)

메뉴 **4번**에서 GitHub 토큰으로 로그인하면, 인터넷으로만 확인 가능한 항목까지 검사합니다:
브랜치 보호 · 필수 코드 리뷰 · GitHub Actions CI.

토큰 없이도 **로컬 파일 검사 20개 이상**은 정상 작동합니다.

**토큰 만드는 법 (2분):**
1. **https://github.com/settings/tokens** → **Generate new token (classic)**
2. 이름: `AI Harness Scorecard`, 권한 체크: `repo`, `read:org`
3. **Generate token** → `ghp_`로 시작하는 토큰 복사
4. `RUN.bat` → `4` → `1` → 토큰 붙여넣기

저장 위치: `%USERPROFILE%\.ai_harness_token`
> ⚠️ **보안:** 평문으로 저장됩니다. 절대 공유·업로드하지 마세요. 자세한 설명은 [사용설명서.md](./사용설명서.md) 참고.

---

## 📁 파일·문서 위치 (어디에 뭐가 있나요)

```
AI-Harness-Scorecard_One-Click_Kit/
├── INSTALL.bat          ← ① 최초 1회 실행 (설치)
├── RUN.bat              ← ② 매번 실행하는 메인 프로그램
├── UNINSTALL.bat        ← ③ 깔끔하게 전체 제거
├── 사용설명서.md         ← 📘 왕초보 완전 가이드 (한국어)
├── USER_GUIDE.md        ← 📘 왕초보 완전 가이드 (영어)
├── README.ko.md         ← 이 파일 (한국어 요약)
├── README.md            ← 영어 요약 (README.ko.md와 동기화)
├── LICENSE              ← 라이선스 (Apache License 2.0)
├── .gitignore           ← 깃에 올리지 않을 로컬 파일 목록
│
└── (스캔/저장 후 자동 생성 — .gitignore로 제외됨)
    ├── scorecard-report.md      ← 메뉴 5: 마크다운 리포트
    ├── scorecard-report.json    ← 메뉴 6: JSON 리포트
    └── scorecard-badge.json     ← 메뉴 7: 배지
```

**컴퓨터의 다른 위치 (윈도우 환경 변수 경로)**

| 위치 | 무엇 | 비고 |
|---|---|---|
| `%USERPROFILE%\.ai_harness_token` | 저장된 GitHub 토큰 | 평문, 메뉴 4 로그인 시. `%USERPROFILE%`=보통 `C:\Users\내이름` |
| `%TEMP%\ais_*.py` | 검사용 임시 헬퍼 스크립트 | 종료 시 자동 삭제. `%TEMP%`=윈도우 임시 폴더 |
| `%TEMP%\ais_clone_숫자` | GitHub 검사용 임시 복제본 | 검사 직후 즉시 삭제 |
| Python 설치 폴더 안 | 검사 엔진 `ai-harness-scorecard` | pip로 설치됨 |

> 💡 이 키트는 따로 만들어야 하는 **환경 변수(.env) 설정이 없습니다.** 위 `%USERPROFILE%`·`%TEMP%`는 윈도우가 기본 제공하는 표준 경로 표시입니다.

---

## 업데이트 / 제거

- **업데이트:** `RUN.bat` → `9` → `2` (인터넷 필요)
- **제거:** `UNINSTALL.bat` 더블클릭 → `Y` → 도구·토큰·리포트 파일 삭제
  - 키트 폴더 자체(`INSTALL.bat` 등)는 남습니다. 폴더째 지우려면 탐색기에서 삭제하세요.

---

## 문제·오류 대처 (요약)

| 화면 메시지 | 해결 |
|---|---|
| `Python is not installed` | Python 재설치 + **"Add Python to PATH" 체크** (후 재부팅 권장) |
| `ai-harness-scorecard not found` | 먼저 `INSTALL.bat` 실행 |
| `Installation failed` | 인터넷 확인 → 우클릭 **관리자 권한으로 실행** |
| `Could not clone the repository` | URL 오타 / Git 미설치 / 비공개 저장소 확인 |
| `Git is not installed` | https://git-scm.com/download/win 설치 후 프로그램 재실행 |
| 토큰 거부됨 | `ghp_`/`github_pat_`로 시작·앞뒤 공백 없음 확인 |
| 점수가 안 변함 | AUTO-FIX 파일 내용 채우고 **다시 검사** |
| 까만 창이 빨리 닫힘 | 명령 프롬프트를 먼저 연 뒤 `.bat`을 그 안에 드래그해 실행 |

> 모든 오류의 상세 대처는 **[사용설명서.md → 14. 문제 대처](./사용설명서.md)** 참고.

---

## 안전 / 개인정보

- ✅ 검사는 파일을 **읽기만** 합니다. 기존 파일을 고치거나 지우지 않습니다.
- ✅ 외부 전송 없음 — 단, 토큰을 넣고 GitHub 검사를 할 때만 GitHub 공식 API에 연결.
- ✅ 메뉴 1·2는 완전 오프라인 동작. 임시 파일은 자동 정리.
- ⚠️ 토큰 파일(`.ai_harness_token`)은 평문이니 공유 금지. (`.gitignore`로 깃에 올라가지 않게 막아 두었습니다.)
- ✅ 관리자 권한은 설치 실패 시에만 필요.
- ℹ️ **투명 공개:** `RUN.bat`은 검사 중 작은 헬퍼 스크립트(등급 요약·AUTO-FIX)를 윈도우 임시 폴더(`%TEMP%`)에 잠깐 만들었다가 종료 시 지웁니다. 외부로 데이터를 보내지 않습니다. (일부 백신이 `.bat`의 임시 파일 생성에 민감할 수 있으나 동작은 로컬에 한정됩니다.)

---

## CLI 명령어 (고급 사용자용)

> 메뉴 대신 직접 명령어로 쓰고 싶을 때만. 일반 사용자는 메뉴로 충분합니다.

```bash
ai-harness-scorecard assess .                                  # 현재 폴더 검사
ai-harness-scorecard assess . --github-token ghp_XXXXXX        # 토큰과 함께
ai-harness-scorecard assess . --format markdown -o report.md   # 마크다운 저장
ai-harness-scorecard assess . --format json                    # JSON 저장
ai-harness-scorecard assess . --badge badge.json               # 배지 생성
ai-harness-scorecard --help                                    # 도움말
```

---

## 관련 링크

- 왕초보 완전 가이드(한국어): [사용설명서.md](./사용설명서.md)
- 왕초보 완전 가이드(영어): [USER_GUIDE.md](./USER_GUIDE.md)
- 검사 엔진(업스트림 패키지): https://github.com/markmishaev76/ai-harness-scorecard
- Python 다운로드: https://www.python.org/downloads/
- Git 다운로드: https://git-scm.com/download/win

---

## 라이선스

**Apache License 2.0** — Copyright 2025 SoDam AI Studio

이 키트(설치·실행 스크립트와 문서)는 SoDam AI Studio가 만든 **Windows 런처/안내서**입니다.
실제 검사 엔진인 오픈소스 패키지 [`ai-harness-scorecard`](https://github.com/markmishaev76/ai-harness-scorecard)는 원저작자의 라이선스를 따릅니다.
전체 조건은 [LICENSE](./LICENSE) 를 참조하세요.
