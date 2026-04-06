# 트러블슈팅

## 1. `docker logs` 실행 시 `requires 1 argument` 오류

### 문제

컨테이너 로그를 확인하려고 `docker logs`만 실행했더니 바로 로그가 나오지 않고 오류가 발생했다.

### 원인 가설

`docker logs`는 아무 컨테이너나 자동으로 고르는 명령이 아니라, 반드시 대상 컨테이너 ID 또는 이름이 필요하다고 판단했다.

### 확인

먼저 오류 메시지를 확인한 뒤, `docker ps -a`로 어떤 컨테이너를 대상으로 삼아야 하는지 다시 확인했다.

### 해결

대상 컨테이너 ID를 넘겨서 다시 실행하니 로그를 정상적으로 확인할 수 있었다.

```shell
~/Projects/01_Active/E1-1/tmp main ?15                    17:48:35
❯ docker logs 45690

Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (amd64)
 3. The Docker daemon created a new container from that image which runs the
    executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which sent it
    to your terminal.
```

### 대안

- 컨테이너 ID 대신 이름을 사용할 수도 있다. 예: `docker logs condescending_mendeleev`
- 가장 최근 컨테이너를 먼저 확인하려면 `docker ps -a`를 습관적으로 같이 보는 편이 안전하다.

### 배운 점

운영 명령은 "무엇을 볼지"를 명확히 지정해야 한다.  
특히 `docker logs`, `docker exec`, `docker inspect` 같은 명령은 대상 컨테이너 확인이 먼저다.

## 2. 한 기기에서 여러 GitHub 계정을 써야 할 때 SSH 키가 섞이는 문제

### 문제

한 컴퓨터에서 여러 GitHub 계정을 함께 쓰면, `github.com`에 기본 키로 접속해 의도한 계정이 아닌 다른 계정으로 인증될 수 있다.

### 원인 가설

SSH 클라이언트가 호스트별 별칭 설정 없이 기본 키를 우선 사용하고 있었기 때문에, 저장소별로 다른 키를 고정하지 않으면 계정이 섞일 수 있다고 판단했다.

### 확인

원격 저장소 주소가 기본 `git@github.com:...` 형식이 아니라, 별칭 호스트를 사용하도록 맞춰졌는지 확인했다.

```shell
❯ git remote -v
origin  git@github-ikasoon:ikasoon/codyssey-e1-1.git (fetch)
origin  git@github-ikasoon:ikasoon/codyssey-e1-1.git (push)
```

### 해결

계정별 SSH 키를 따로 만들고, `~/.ssh/config`에 호스트 별칭을 등록한 뒤 저장소 원격 주소도 그 별칭을 사용하도록 맞췄다.

```shell
ssh-keygen -t ed25519 -C "{{ MASKED_EMAIL }}" -f {{ MASKED_PATH }}
```

```text
Host github-ikasoon
  HostName github.com
  User git
  IdentityFile {{ MASKED_PATH }}
```

### 대안

- 저장소마다 HTTPS 인증을 쓰는 방법도 있지만, 계정이 여러 개면 SSH 별칭 방식이 더 명확하다.
- 계정별 저장소를 자주 오가면 `git remote -v`로 원격 주소를 먼저 점검하는 습관이 도움이 된다.

### 배운 점

Git 원격 주소와 SSH 설정은 같이 봐야 한다.  
