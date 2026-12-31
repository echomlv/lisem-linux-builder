# lisem-linux-builder

用于构建 Lisem Linux 镜像的 Docker 项目。

## 构建镜像

在项目根目录执行：

```bash
# 原生 x86_64 构建镜像
docker build -t lisem-linux-builder:local .

# arm64 主机交叉编译 x86_64 的精简构建镜像（在 Apple Silicon / arm64 Linux 上执行）
docker buildx build --platform linux/arm64 --load \
  -f Dockerfile.arm64-cross-x86_64 \
  -t lisem-linux-builder:arm64-cross-x86_64-local .
```

## GHCR 发布

GitHub Actions 会在推送 Git tag 时自动构建并推送镜像到 GitHub Container Registry（也支持在 Actions 页面通过 `workflow_dispatch` 手动触发验证构建）：

- 原生 `x86_64` 镜像：`ghcr.io/echomlv/lisem-linux-builder:<tag>`（`ubuntu-latest`）
- `arm64` 交叉编译 `x86_64` 镜像：`ghcr.io/echomlv/lisem-linux-builder:arm64-cross-x86_64-<tag>`（`ubuntu-24.04-arm`）

推送 tag 的示例：

```bash
git tag v1.0.2
git push origin v1.0.2
```

每次 tag 发布也会在对应的 GitHub Release 附加两个 Docker 镜像归档：

- `lisem-linux-builder.ubuntu24.04-x86_64-<tag>.tar.gz`
- `lisem-linux-builder.ubuntu24.04-arm64-cross-x86_64-<tag>.tar.gz`

下载后可导入本地 Docker：

```bash
docker load -i lisem-linux-builder.ubuntu24.04-arm64-cross-x86_64-v1.0.2.tar.gz
```

## 许可证

详见 [LICENSE](LICENSE)。
