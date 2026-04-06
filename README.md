# AI/SW 개발 워크스테이션 구축

## 프로젝트 개요

이 저장소는 터미널 조작, 파일 권한, Docker 기본 운영, Dockerfile 기반 커스텀 이미지 제작, 포트 매핑, 바인드 마운트, 볼륨 영속성, Git/GitHub 연동까지 한 번에 점검하는 과제 결과물이다.  
핵심 목표는 같은 절차를 다시 실행해도 같은 결과가 재현되도록 환경을 정리하고, 실행 결과를 문서와 증거로 남기는 것이다.

## 실행 환경

- OS: Fedora Linux 40 (Workstation Edition)
- Shell: `zsh`
- Terminal: CLI shell
- Git branch: `main`
- Git: `git version 2.49.0`
- Docker: `Docker version 28.1.1, build 4eba377`
- Git user: 문서화 완료, 민감정보 최소 공개

## 문서 안내

- [터미널 조작 및 권한 실습](docs/command-logs/terminal.md)
- [Docker 운영, 커스텀 이미지, 포트/마운트/볼륨](docs/command-logs/docker.md)
- [Git 설정, GitHub 연동](docs/command-logs/git-github.md)
- [트러블슈팅](docs/command-logs/troubleshooting.md)

## 수행 항목 체크리스트

- [x] 터미널 기본 조작 로그 기록
- [x] 파일/디렉토리 권한 변경 실습
- [x] Docker 설치 및 기본 점검
- [x] Docker 이미지/컨테이너 운영 명령 기록
- [x] `hello-world` 및 `ubuntu` 컨테이너 실습
- [x] `Dockerfile` 기반 커스텀 웹 서버 이미지 제작
- [x] 포트 매핑 접속 검증
- [x] 바인드 마운트 반영 검증
- [x] Docker 볼륨 영속성 검증
- [x] Git 설정 기록
- [x] GitHub 공개 저장소 생성 및 원격 연결
- [x] VSCode GitHub 로그인/연동 스크린샷

## 검증 방법

검증 명령과 결과는 각 세부 문서에 코드블록으로 정리했다.

- 터미널/권한: [docs/command-logs/terminal.md](docs/command-logs/terminal.md)
- Docker 전반: [docs/command-logs/docker.md](docs/command-logs/docker.md)
- Git/GitHub: [docs/command-logs/git-github.md](docs/command-logs/git-github.md)

포트 매핑과 마운트/볼륨 검증은 `docker run`, `docker volume` 출력으로 확인했다.  
브라우저 기반 증거는 현재 저장소에 포함된 페이지 스크린샷으로 보강했다.

## 결과 위치

- 웹 서버 소스: [app/index.html](app/index.html)
- 커스텀 이미지 정의: [Dockerfile](Dockerfile)
