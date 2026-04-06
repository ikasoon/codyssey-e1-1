# 터미널 조작 및 권한 실습

이 문서는 과제에서 요구한 기본 CLI 조작과 파일 권한 실습 결과를 정리한다.

## 터미널 기본 조작

### 현재 위치 확인, 목록 확인(숨김 파일 포함), 이동, 생성, 복사, 이동/이름변경, 삭제

```shell
~/Projects/01_Active/E1-1 main ?14                    17:18:06
❯ mkdir tmp

~/Projects/01_Active/E1-1 main ?14                    17:18:44
❯ cd tmp

~/Projects/01_Active/E1-1/tmp main ?14                    17:18:50
❯ touch tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:00
❯ cp tmp.txt tmp2.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:07
❯ ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro  30 Apr  6 17:19 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:19 tmp2.txt
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:19 tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:22
❯ mkdir in_tmp

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:33
❯ mv tmp2.txt in_tmp

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:39
❯ ls -alh . in_tmp
.:
total 0
drwxr-xr-x. 1 soonvro soonvro  26 Apr  6 17:19 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
drwxr-xr-x. 1 soonvro soonvro  16 Apr  6 17:19 in_tmp
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:19 tmp.txt

in_tmp:
total 0
drwxr-xr-x. 1 soonvro soonvro 16 Apr  6 17:19 .
drwxr-xr-x. 1 soonvro soonvro 26 Apr  6 17:19 ..
-rw-r--r--. 1 soonvro soonvro  0 Apr  6 17:19 tmp2.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:19:58
❯ mv tmp.txt renamed.txt && ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro  34 Apr  6 17:20 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
drwxr-xr-x. 1 soonvro soonvro  16 Apr  6 17:19 in_tmp
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:19 renamed.txt

~/Projects/01_Active/E1-1/tmp main ?15                    26s 17:21:50
❯ rm renamed.txt && ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro  12 Apr  6 17:21 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
drwxr-xr-x. 1 soonvro soonvro  16 Apr  6 17:19 in_tmp

~/Projects/01_Active/E1-1/tmp main ?15                    17:21:59
❯ rm -rf in_tmp && ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro   0 Apr  6 17:22 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
```

### 파일 내용 확인, 빈 파일 생성

```shell
~/Projects/01_Active/E1-1/tmp main ?14                    17:22:36
❯ pwd
/home/soonvro/Projects/01_Active/E1-1/tmp

~/Projects/01_Active/E1-1/tmp main ?14                    17:22:39
❯ touch tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:22:45
❯ cat tmp.txt
```

### 권한을 확인/변경

```shell
~/Projects/01_Active/E1-1/tmp main ?15                    17:32:30
❯ pwd && ls -alh
/home/soonvro/Projects/01_Active/E1-1/tmp
total 0
drwxr-xr-x. 1 soonvro soonvro  14 Apr  6 17:22 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:22 tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:32:36
❯ mkdir in_tmp

~/Projects/01_Active/E1-1/tmp main ?15                    17:32:45
❯ ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro  26 Apr  6 17:32 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
drwxr-xr-x. 1 soonvro soonvro   0 Apr  6 17:32 in_tmp
-rw-r--r--. 1 soonvro soonvro   0 Apr  6 17:22 tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:32:53
❯ chmod 700 in_tmp tmp.txt

~/Projects/01_Active/E1-1/tmp main ?15                    17:33:24
❯ ls -alh
total 0
drwxr-xr-x. 1 soonvro soonvro  26 Apr  6 17:32 .
drwxr-xr-x. 1 soonvro soonvro 344 Apr  6 17:18 ..
drwx------. 1 soonvro soonvro   0 Apr  6 17:32 in_tmp
-rwx------. 1 soonvro soonvro   0 Apr  6 17:22 tmp.txt
```

- `r`은 읽기, `w`는 쓰기, `x`는 실행 권한이다.
- `u`는 소유자, `g`는 그룹, `o`는 기타 사용자를 의미한다.
- `r`은 4, `w`은 2, `x`은 1의 값을 가진다.
- `755`는 소유자 `rwx`, 그룹 `r-x`, 기타 사용자 `r-x`를 의미한다.
- `644`는 소유자 `rw-`, 그룹 `r--`, 기타 사용자 `r--`를 의미한다.
- 디렉토리에서 `x` 권한은 "그 디렉토리 안으로 들어가거나 경로를 통과할 수 있는 권한"에 가깝다.

## 경로 설명

- 절대 경로: 루트(`/`)부터 시작하는 경로. 예: `/home/soonvro/Projects/01_Active/E1-1`
- 상대 경로: 현재 작업 위치를 기준으로 해석되는 경로. 예: `docs/terminal.md`

예를 들어 `practice/terminal-lab`에서 `cd notes`는 상대 경로 이동이고,  
`cd /home/soonvro/Projects/01_Active/E1-1/practice/terminal-lab/notes`는 절대 경로 이동이다.
