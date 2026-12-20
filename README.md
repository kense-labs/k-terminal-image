# k-terminal-image

K1257 · 终端图片协议 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端图形协议（Kitty/Sixel）分块传输规划器，按像素宽高与单块载荷上限计算分片总数与末块字节数。

## 架构与安装

根门面 [`terminal_image.k`](terminal_image.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_image;`：

```sh
k add kense-labs/k-terminal-image --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_image.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：像素宽高、每像素字节数与分片载荷上限共 48 组图像分块验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
