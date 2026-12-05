# Claude Code Starter

Claude Code를 처음 세팅할 때 필요한 최소 구성만 모은 스타터입니다.

1. **`CLAUDE.md`** — 코딩 규칙(안드레이 카파시 스타일). 모든 프로젝트에 공통 적용됩니다.
2. **`setup.sh`** — 위 파일을 `~/.claude/CLAUDE.md`로 안전하게 설치합니다(기존 파일은 자동 백업).
3. **플러그인 3종** — Karpathy 가이드라인, Superpowers, claude-mem 설치 명령을 그대로 안내합니다.

> 저장소 이름: `Gorani-0315/1` · 아래 명령은 2026-12-05 기준으로 각 저장소의 실제 README/매니페스트를 확인해 정리했습니다.

---

## 1. 준비물

- **Claude Code** — 터미널에서 `claude --version`이 나오면 준비 완료.
  설치돼 있지 않다면 (macOS / Linux / WSL):

  ```bash
  curl -fsSL https://claude.ai/install.sh | bash
  ```

- **git** — 저장소를 클론할 때만 필요합니다.

---

## 2. 설치

```bash
git clone https://github.com/Gorani-0315/1.git
cd 1
./setup.sh
```

`setup.sh`가 하는 일:

| 상황 | 동작 |
|---|---|
| `~/.claude/` 폴더가 없음 | 폴더를 새로 만듦 |
| `~/.claude/CLAUDE.md`가 이미 있음 | `CLAUDE.md.bak.<날짜-시각>`으로 **백업한 뒤** 덮어씀 |
| 이미 같은 내용이 설치돼 있음 | 아무것도 하지 않음 (몇 번을 실행해도 안전) |

파일 권한 때문에 실행이 안 되면 `bash setup.sh`로 실행하세요.

### 파일만 직접 복사하고 싶다면

```bash
mkdir -p ~/.claude
cp CLAUDE.md ~/.claude/CLAUDE.md
```

기존 파일이 있다면 먼저 백업하세요:

```bash
cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.bak
```

Windows(PowerShell)에서는 `~/.claude`가 `C:\Users\<사용자명>\.claude`입니다. 해당 폴더에 `CLAUDE.md`를 복사하면 됩니다.

---

## 3. 플러그인 설치

`setup.sh` 실행이 끝나면 아래 명령들이 화면에 다시 출력됩니다.
**Claude Code를 실행한 상태에서** 한 줄씩 입력하세요.

```bash
claude
```

### 3-1. Karpathy 가이드라인 (마켓플레이스 등록 → 설치)

```
/plugin marketplace add multica-ai/andrej-karpathy-skills
/plugin install andrej-karpathy-skills@karpathy-skills
```

### 3-2. Superpowers

Anthropic 공식 마켓플레이스(`claude-plugins-official`)에 이미 등록돼 있어서 추가 등록 없이 설치됩니다.

```
/plugin install superpowers@claude-plugins-official
```

> Superpowers 자체 마켓플레이스를 쓰고 싶다면:
> ```
> /plugin marketplace add obra/superpowers-marketplace
> /plugin install superpowers@superpowers-marketplace
> ```

### 3-3. claude-mem (세션 간 기억)

```
/plugin marketplace add thedotmack/claude-mem
/plugin install claude-mem
```

설치 후 **Claude Code를 재시작**하면 이전 세션 맥락이 새 세션에 자동으로 나타납니다.

> claude-mem은 설치는 `npx claude-mem install`로도 가능하지만, `npm install -g claude-mem`은 SDK만 설치되어 플러그인이 동작하지 않습니다(업스트림 README 명시).

### 설치 확인

Claude Code 안에서 `/plugin`을 입력하면 설치된 플러그인 목록을 볼 수 있습니다.

---

## 4. 각 도구가 하는 일

| 이름 | 역할 | 저장소 |
|---|---|---|
| Karpathy 가이드라인 | 추측으로 코드를 밀어붙이지 않기, 과잉 설계 금지, 요청 범위만 수정, 검증 가능한 목표로 작업 | [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) |
| Superpowers | 브레인스토밍 → 설계 → 계획 → TDD/서브에이전트 개발까지 이어지는 개발 방법론 스킬 모음 | [obra/superpowers](https://github.com/obra/superpowers) |
| claude-mem | 세션이 끝나도 작업 맥락을 기억해 다음 세션에 이어줌 | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) |
| claude-plugins-official | Anthropic 공식 플러그인 마켓플레이스(Claude Code에 기본 등록) | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |

---

## 5. 되돌리기

- **`CLAUDE.md`만 되돌리기** — 백업 파일을 원래 이름으로 복사합니다.

  ```bash
  ls ~/.claude/CLAUDE.md.bak.*        # 백업 목록 확인
  cp ~/.claude/CLAUDE.md.bak.<백업시각> ~/.claude/CLAUDE.md
  ```

  기존 파일이 없었던 경우에는 `rm ~/.claude/CLAUDE.md`로 지우면 됩니다.

- **플러그인 제거** — Claude Code 안에서 `/plugin`을 열어 해당 플러그인을 제거합니다.

---

## 6. 프로젝트별 규칙 추가하기

`~/.claude/CLAUDE.md`는 모든 프로젝트에 적용되는 전역 규칙입니다.
특정 프로젝트에만 적용할 규칙은 그 프로젝트 루트에 `CLAUDE.md`를 만들고 이렇게 덧붙이세요.

```markdown
## Project-Specific Guidelines

- TypeScript strict 모드 사용
- 모든 API 엔드포인트에 테스트 필수
- 에러 처리는 `src/utils/errors.ts` 패턴을 따를 것
```

---

## 라이선스 / 출처

`CLAUDE.md`는 [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills)의 파일을 **원문 그대로** 가져왔습니다(MIT License, 원문 끝에 출처 주석 추가). 안드레이 카파시가 정리한 LLM 코딩 실수 패턴에서 출발한 가이드라인입니다.
