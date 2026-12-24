# lisem-linux-builder

用于构建 Lisem Linux 镜像的 Docker 项目。

## 构建镜像

在项目根目录执行：

```bash
docker build -t lisem-linux-builder:local .
```

## GHCR 发布

GitHub Actions 会在推送 Git tag 时自动构建并推送镜像到 GitHub Container Registry。

镜像地址：

```
ghcr.io/echomlv/lisem-linux-builder
```

推送 tag 的示例：

```bash
git tag v1.0.0
git push origin v1.0.0
```

发布后可以使用 tag、提交 SHA 或 `latest` 拉取镜像：

```bash
docker pull ghcr.io/echomlv/lisem-linux-builder:v1.0.0
```

每次 tag 发布也会在对应的 GitHub Release 附加 Docker 镜像归档，文件名格式为
`lisem-linux-builder:ubuntu24.04-x86_64-v<tag>.tar.gz`。下载后可导入本地 Docker：

```bash
docker load -i lisem-linux-builder:ubuntu24.04-x86_64-v1.0.0.tar.gz
```

## 许可证

详见 [LICENSE](LICENSE)。
