# Docker 운영 및 검증

이 문서는 Docker 설치 점검, 운영 명령, 커스텀 이미지, 포트 매핑, 바인드 마운트, 볼륨, Compose 실습 결과를 정리한다.

## Docker 설치 및 기본 점검

```shell
~/Projects/01_Active/E1-1/tmp main ?15                    17:36:59
❯ docker --version
Docker version 28.1.1, build 4eba377

~/Projects/01_Active/E1-1/tmp main ?15                    17:37:18
❯ docker info
Client: Docker Engine - Community
 Version:    28.1.1
 Context:    default
 Debug Mode: false
 Plugins:
  buildx: Docker Buildx (Docker Inc.)
    Version:  v0.23.0
    Path:     /usr/libexec/docker/cli-plugins/docker-buildx
  compose: Docker Compose (Docker Inc.)
    Version:  v2.35.1
    Path:     /usr/libexec/docker/cli-plugins/docker-compose

Server:
 Containers: 33
  Running: 3
  Paused: 0
  Stopped: 30
 Images: 67
 Server Version: 28.1.1
 Storage Driver: overlay2
  Backing Filesystem: btrfs
  Supports d_type: true
  Using metacopy: false
  Native Overlay Diff: true
  userxattr: false
 Logging Driver: json-file
 Cgroup Driver: systemd
 Cgroup Version: 2
 Plugins:
  Volume: local
  Network: bridge host ipvlan macvlan null overlay
  Log: awslogs fluentd gcplogs gelf journald json-file local splunk syslog
 Swarm: inactive
 Runtimes: io.containerd.runc.v2 runc
 Default Runtime: runc
 Init Binary: docker-init
 containerd version: 05044ec0a9a75232cad458027ca83437aae3f4da
 runc version: v1.2.5-0-g59923ef
 init version: de40ad0
 Security Options:
  seccomp
   Profile: builtin
  cgroupns
 Kernel Version: 6.14.5-100.fc40.x86_64
 Operating System: Fedora Linux 40 (Workstation Edition)
 OSType: linux
 Architecture: x86_64
 CPUs: 16
 Total Memory: 38.4GiB
 Name: fedora
 ID: 7c75067f-2cb0-442b-b2e8-9701605e2812
 Docker Root Dir: /var/lib/docker
 Debug Mode: false
 Experimental: false
 Insecure Registries:
  ::1/128
  127.0.0.0/8
 Live Restore Enabled: false
```

`docker --version`은 CLI 설치를 보여 주고, `docker info`는 데몬이 실제로 동작 중인지 확인하는 데 사용했다.

## Docker 기본 운영 명령

```shell
~/Projects/01_Active/E1-1/tmp main ?15                    17:43:09
❯ docker pull hello-world
Using default tag: latest
latest: Pulling from library/hello-world
Digest: sha256:452a468a4bf985040037cb6d5392410206e47db9bf5b7278d281f94d1c2d0931
Status: Image is up to date for hello-world:latest
docker.io/library/hello-world:latest

~/Projects/01_Active/E1-1/tmp main ?15                    17:43:48
❯ docker pull ubuntu
Using default tag: latest
latest: Pulling from library/ubuntu
Digest: sha256:186072bba1b2f436cbb91ef2567abca677337cfc786c86e107d25b7072feef0c
Status: Downloaded newer image for ubuntu:latest
docker.io/library/ubuntu:latest

~/Projects/01_Active/E1-1/tmp main ?15                    17:44:33
❯ docker images
REPOSITORY                                      TAG                     IMAGE ID       CREATED         SIZE
hello-world                                     latest                  e2ac70e7319a   13 days ago     10.1kB
ubuntu                                          latest                  f794f40ddfff   5 weeks ago     78.1MB
nginx                                           alpine                  04da2b0513cd   3 months ago    53.7MB

~/Projects/01_Active/E1-1/tmp main ?15                    17:44:48
❯ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES

~/Projects/01_Active/E1-1/tmp main ?15                    17:44:53
❯ docker ps -a
CONTAINER ID   IMAGE                           COMMAND                  CREATED         STATUS                      PORTS                                             NAMES
45690c66aca4   hello-world                     "/hello"                 3 minutes ago   Exited (0) 3 minutes ago                                                      condescending_mendeleev

~/Projects/01_Active/E1-1/tmp main ?15                    17:45:59
❯ docker logs
docker: 'docker logs' requires 1 argument

Usage:  docker logs [OPTIONS] CONTAINER

Run 'docker logs --help' for more information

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

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

Share images, automate workflows, and more with a free Docker ID:
 https://hub.docker.com/

For more examples and ideas, visit:
 https://docs.docker.com/get-started/

~/Projects/01_Active/E1-1/tmp main ?15                    17:45:49
❯ docker stats --no-stream
CONTAINER ID   NAME      CPU %     MEM USAGE / LIMIT   MEM %     NET I/O   BLOCK I/O   PIDS
```

## 컨테이너 실행 실습

```shell
~/Projects/01_Active/E1-1 main ?13                    17:13:53
❯ docker run --rm hello-world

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

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

Share images, automate workflows, and more with a free Docker ID:
 https://hub.docker.com/

For more examples and ideas, visit:
 https://docs.docker.com/get-started/

~/Projects/01_Active/E1-1/tmp main ?15                    17:53:26
❯ docker run -dit --rm ubuntu bash
da8bfb0ebb68a01959b35b9f92445f723ea9e72884fcc92ff0a5e5ebf4aa7cad

~/Projects/01_Active/E1-1/tmp main ?15                    17:55:36
❯ docker attach da8bf
root@da8bfb0ebb68:/# ls
bin  boot  dev  etc  home  lib  lib64  media  mnt  opt  proc  root  run  sbin  srv  sys  tmp  usr  var
root@da8bfb0ebb68:/# echo hi
hi
root@da8bfb0ebb68:/# cat /etc/os-release
PRETTY_NAME="Ubuntu 24.04.4 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.4 LTS (Noble Numbat)"
VERSION_CODENAME=noble
ID=ubuntu
ID_LIKE=debian
HOME_URL="https://www.ubuntu.com/"
SUPPORT_URL="https://help.ubuntu.com/"
BUG_REPORT_URL="https://bugs.launchpad.net/ubuntu/"
PRIVACY_POLICY_URL="https://www.ubuntu.com/legal/terms-and-policies/privacy-policy"
UBUNTU_CODENAME=noble
LOGO=ubuntu-logo
root@da8bfb0ebb68:/# exit
exit

~/Projects/01_Active/E1-1/tmp main ?15                    1m 36s 17:57:28
❯ docker attach da8bf
Error response from daemon: No such container: da8bf

~/Projects/01_Active/E1-1/tmp main ?15                    17:57:30
❯ docker run -dit --rm ubuntu bash
e7646beb772757149792a7b8b1ce3591cbdf2180424acfe19b2bee2d7b933f83

~/Projects/01_Active/E1-1/tmp main ?15                    17:57:44
❯ docker exec -it e7646 bash
\root@e7646beb7727:/# cat /etc/os-release
PRETTY_NAME="Ubuntu 24.04.4 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.4 LTS (Noble Numbat)"
VERSION_CODENAME=noble
ID=ubuntu
ID_LIKE=debian
HOME_URL="https://www.ubuntu.com/"
SUPPORT_URL="https://help.ubuntu.com/"
BUG_REPORT_URL="https://bugs.launchpad.net/ubuntu/"
PRIVACY_POLICY_URL="https://www.ubuntu.com/legal/terms-and-policies/privacy-policy"
UBUNTU_CODENAME=noble
LOGO=ubuntu-logo
root@e7646beb7727:/# exit
exit

~/Projects/01_Active/E1-1/tmp main ?15                    13s 17:58:18
❯ docker attach e7646
root@e7646beb7727:/# exit
exit

~/Projects/01_Active/E1-1/tmp main ?15                    10s 17:58:36
❯ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
```

관찰 결과:

- `docker exec`는 실행 중인 컨테이너 안에 별도 프로세스를 추가로 띄운다.
- `attach`는 메인 프로세스에 바로 붙는 개념이고, `exec`는 별도 프로세스를 시작한다는 점이 다르다.

## 커스텀 이미지 제작

- 베이스 이미지: `nginx:alpine`
- 커스텀 포인트:
  - `app/` 정적 웹 콘텐츠를 이미지에 복사
  - 포트 `80` 공개
  - 과제 검증용 랜딩 페이지 제공

```shell
~/Projects/01_Active/E1-1 main ?13                    18:10:33
❯ docker build -t ai-sw-workstation-web:local .
[+] Building 0.6s (7/7) FINISHED                                                                                                                docker:default
 => [internal] load build definition from Dockerfile                                                                                                      0.0s
 => => transferring dockerfile: 322B                                                                                                                      0.0s
 => [internal] load metadata for docker.io/library/nginx:alpine                                                                                           0.0s
 => [internal] load .dockerignore                                                                                                                         0.0s
 => => transferring context: 193B                                                                                                                         0.0s
 => [internal] load build context                                                                                                                         0.0s
 => => transferring context: 2.42kB                                                                                                                       0.0s
 => CACHED [1/2] FROM docker.io/library/nginx:alpine                                                                                                      0.0s
 => [2/2] COPY app/ /usr/share/nginx/html/                                                                                                                0.3s
 => exporting to image                                                                                                                                    0.1s
 => => exporting layers                                                                                                                                   0.1s
 => => writing image sha256:978745a89a6d7737a3823562e8f4f2e500d2ae98906d3a8dc4fca6b90c39d791                                                              0.0s
 => => naming to docker.io/library/ai-sw-workstation-web:local                                                                                            0.0s

~/Projects/01_Active/E1-1 main ?13                    18:11:41
❯ docker images
REPOSITORY                                      TAG                     IMAGE ID       CREATED         SIZE
ai-sw-workstation-web                           local                   978745a89a6d   4 seconds ago   53.7MB
hello-world                                     latest                  e2ac70e7319a   13 days ago     10.1kB
ubuntu                                          latest                  f794f40ddfff   5 weeks ago     78.1MB
nginx                                           alpine                  04da2b0513cd   3 months ago    53.7MB

~/Projects/01_Active/E1-1 main ?13                    18:11:45
❯ docker run -d --rm --name codyssey-web -p 8080:80 ai-sw-workstation-web:local
ae4e16c70fa7589bd7aa97084c3288fe63904af72d32d645a2107a8f184afaa0

~/Projects/01_Active/E1-1 main ?13                    18:11:59
❯ docker ps
CONTAINER ID   IMAGE                         COMMAND                  CREATED         STATUS         PORTS                                     NAMES
ae4e16c70fa7   ai-sw-workstation-web:local   "/docker-entrypoint.…"   3 seconds ago   Up 3 seconds   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   codyssey-web

```

## 포트 매핑 검증

```shell
~/Projects/01_Active/E1-1 main ?13                    18:11:59
❯ docker ps
CONTAINER ID   IMAGE                         COMMAND                  CREATED         STATUS         PORTS                                     NAMES
ae4e16c70fa7   ai-sw-workstation-web:local   "/docker-entrypoint.…"   3 seconds ago   Up 3 seconds   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   codyssey-web
```

스크린샷:

- ![포트 매핑 결과](../screenshots/web_1.png)

## 바인드 마운트 검증

```shell
~/Projects/01_Active/E1-1 main !1 ?6                    18:32:43
❯ docker run -d --rm --name codyssey-web-mount -p 8080:80 \
-v $HOME/Projects/01_Active/E1-1/app:/usr/share/nginx/html:ro \
ai-sw-workstation-web:local
71f1f3ecfc408dd6ae9572c0b0c9af63eb803ef61f14fab3393a418cd2df7f20
```

해석:

- 호스트 `app/` 디렉토리를 직접 마운트하고 있어, 호스트 파일 수정 직후 변경 내용이 반영되었다.

스크린샷:

- ![바인드 마운트 반영 결과](../screenshots/web_2.png)

## 볼륨 영속성 검증

```shell
~/Projects/01_Active/E1-1 main !1 ?6                    18:42:37
❯ docker volume create codyssey-ws-demo-data
codyssey-ws-demo-data

~/Projects/01_Active/E1-1 main !1 ?6                    18:42:56
❯ docker run --rm  --name codyssey-ws-volume-write -v codyssey-ws-demo-data:/data ubuntu \
  bash -lc 'touch /data/note.txt && echo "persistent-from-volume" > /data/note.txt && ls -l /data && cat /data/note.txt'
total 4
-rw-r--r--. 1 root root 23 Apr  6 09:43 note.txt
persistent-from-volume

~/Projects/01_Active/E1-1 main !1 ?6                    18:43:20
❯ docker ps
CONTAINER ID   IMAGE                         COMMAND                  CREATED         STATUS         PORTS                                     NAMES
71f1f3ecfc40   ai-sw-workstation-web:local   "/docker-entrypoint.…"   7 minutes ago   Up 7 minutes   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   codyssey-web-mount

~/Projects/01_Active/E1-1 main !1 ?6                    18:43:40
❯ docker ps -a
CONTAINER ID   IMAGE                         COMMAND                  CREATED         STATUS         PORTS                                     NAMES
71f1f3ecfc40   ai-sw-workstation-web:local   "/docker-entrypoint.…"   7 minutes ago   Up 7 minutes   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   codyssey-web-mount

~/Projects/01_Active/E1-1 main !1 ?6                    18:43:51
❯ docker volume inspect codyssey-ws-demo-data
[
    {
        "CreatedAt": "2026-04-06T18:42:56+09:00",
        "Driver": "local",
        "Labels": null,
        "Mountpoint": "/var/lib/docker/volumes/codyssey-ws-demo-data/_data",
        "Name": "codyssey-ws-demo-data",
        "Options": null,
        "Scope": "local"
    }
]

~/Projects/01_Active/E1-1 main !1 ?6                    18:44:09
❯ docker run --rm --name codyssey-ws-volume-read -v codyssey-ws-demo-data:/data ubuntu \
  bash -lc 'ls -l /data && cat /data/note.txt'
total 4
-rw-r--r--. 1 root root 23 Apr  6 09:43 note.txt
persistent-from-volume
```

## 개념 정리

- 이미지와 컨테이너는 다르다. 이미지는 템플릿이고, 컨테이너는 그 이미지를 실행한 인스턴스다.
- 포트 매핑은 호스트의 요청을 컨테이너 내부 포트로 전달하기 위해 필요하다.
- 바인드 마운트는 호스트 경로를 직접 연결하므로 개발 중 즉시 반영에 유리하다.
- Docker 볼륨은 Docker가 관리하는 저장 공간으로, 컨테이너 삭제 이후에도 데이터를 유지하기 쉽다.

## 주의사항

- Docker 바인드 마운트는 호스트 경로를 직접 연결하므로, 호스트 경로가 변경되면 마운트도 함께 변경되어야 한다.
