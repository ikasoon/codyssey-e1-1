# Git 설정 및 GitHub 연동

## Git 설정 기록

```shell
~/Projects/01_Active/E1-1 main !1 ?6                    4s 18:46:18
❯ git config --list | cat
user.name=soonvro
user.email=soonvro@gmail.com
core.quotepath=false
core.editor=nvim
i18n.commitencoding=utf-8
i18n.logoutputencoding=utf-8
core.repositoryformatversion=0
core.filemode=true
core.bare=false
core.logallrefupdates=true
init.defaultbranch=main
```

## Git과 GitHub의 역할 차이

- Git은 로컬 저장소에서 파일 변경 이력을 관리하는 버전 관리 도구다.
- GitHub는 Git 저장소를 원격으로 공유하고 협업하는 플랫폼이다.

## GitHub / VSCode 연동 상태

현재 저장소에서는 로컬 Git 설정과 문서화까지 완료한다.  
다음 항목은 사용자 계정 인증 또는 GUI 상호작용이 필요하므로 수동 완료가 필요하다.

- GitHub 공개 저장소 생성
- `git remote add origin <repo-url>`
- VSCode에서 GitHub 로그인
- 원격 푸시 확인
- GitHub에 SSH 공개키 등록

현재 상태 기준 완료 여부:

- [x] Git 사용자 정보 확인
- [x] 기본 브랜치 설정 기록
- [x] SSH 공개키 존재 확인
- [ ] GitHub 저장소 생성
- [ ] 원격 저장소 연결
- [ ] VSCode GitHub 로그인
- [ ] HTTPS 또는 SSH 푸시 검증

## 수동 마감 절차

1. GitHub에서 공개 저장소를 생성한다.
2. 로컬 저장소에서 `git remote add origin <repo-url>`를 실행한다.
3. 첫 푸시는 HTTPS 원격으로 진행해도 된다.
4. VSCode를 설치 또는 실행한 뒤 GitHub 계정에 로그인한다.
5. Source Control 또는 계정 메뉴에서 저장소 연동 화면을 캡처한다.
6. `~/.ssh/id_ed25519.pub` 내용을 GitHub SSH Keys에 등록한다.
7. 원격 URL을 SSH 형식으로 바꾼 뒤 `git push`를 다시 확인한다.

## 스크린샷 체크포인트

- GitHub 저장소 메인 화면
- VSCode GitHub 로그인 완료 화면
- SSH 키 등록 화면
- SSH 원격 URL 또는 푸시 성공 결과
