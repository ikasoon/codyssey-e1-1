# 트러블슈팅

## 1. Docker CLI는 보이는데 `docker info`가 샌드박스에서 실패함

- 문제: Docker CLI 버전은 확인되지만 기본 샌드박스 실행에서는 Docker 소켓 접근이 거부되었다.
- 원인 가설: 현재 실행 환경이 `/var/run/docker.sock` 접근을 기본적으로 제한한다.
- 확인: `docker info` 실행 시 `permission denied while trying to connect to the Docker daemon socket` 메시지가 발생했다.
- 해결/대안: Docker 관련 검증 명령은 권한 상승 실행으로 재시도해 데몬 동작 여부를 확인했다.

## 2. GitHub/VSCode 연동은 로컬에서 완전 자동화할 수 없음

- 문제: 저장소에는 Git 원격이 없고, `gh` CLI도 설치되어 있지 않으며, VSCode CLI도 확인되지 않았다.
- 원인 가설: GitHub 저장소 생성과 GUI 로그인은 사용자 계정 인증이 필요하다.
- 확인: `git remote -v` 결과가 비어 있었고, `gh --version`, `code --version`이 모두 실패했다.
- 해결/대안: 로컬에서 완성 가능한 문서화와 Docker 실습을 먼저 마무리하고, GitHub/VSCode 연동은 수동 마감 절차로 분리했다.

## 3. Docker Compose 기본 네트워크 생성이 실패함

- 문제: `docker compose up -d --build` 첫 실행에서 `failed to create network wsdemo_default: Error response from daemon: COMMAND_FAILED: 'handle'` 오류가 발생했다.
- 원인 가설: 현재 Docker 데몬 또는 호스트 네트워크 환경에서 Compose의 사용자 정의 브리지 네트워크 생성이 실패한다.
- 확인: 동일 설정으로 재실행해도 초기 Compose 네트워크 생성 단계에서만 실패했고, 일반 `docker run -p`는 정상 동작했다.
- 해결/대안: `web` 서비스는 `network_mode: bridge`, `probe` 서비스는 `network_mode: "service:web"`를 사용해 네트워크 네임스페이스를 공유하도록 우회했다. 이 방식으로 `probe`가 `127.0.0.1:80`으로 `web` 응답을 확인할 수 있었다.

## 4. 기본 샌드박스에서 `localhost` HTTP 확인이 비어 보임

- 문제: `ws-web` 컨테이너가 정상적으로 `8080->80` 포트 매핑된 상태였지만, 기본 샌드박스에서 `curl http://127.0.0.1:8080` 결과가 비어 있었다.
- 원인 가설: 현재 실행 환경의 기본 샌드박스 네트워크 경로가 로컬 포트 접근을 제한한다.
- 확인: 같은 `curl` 명령을 권한 상승으로 재실행하자 즉시 HTML 응답을 확인할 수 있었다.
- 해결/대안: 포트/마운트 검증용 `curl`은 권한 상승으로 실행했고, 페이지 스크린샷과 함께 문서화했다.
