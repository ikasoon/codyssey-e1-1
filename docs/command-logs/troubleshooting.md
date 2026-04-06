# 트러블슈팅  

## Docker 를 위한 8080 포트가 다른 포트에 매핑되어 있는 경우                                                                                           

## 한 기기에서 여러 GitHub 연동을 위한 SSH 키 등록

내 기기에서 여러 GitHub 연동을 위한 SSH 키 등록을 위해 다음 명령을 실행했다.

```shell
ssh-keygen -t ed25519 -C "sokwonai@gmail.com" -f {{ MASKED_PATH }}
```

그 다음 .ssh/config 파일을 수정했다.

```shell
vim ~/.ssh/config
```

```text
Host github-ikasoon
  HostName github.com
  User git
  IdentityFile {{ MASKED_PATH }}
```