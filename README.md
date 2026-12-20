# k-container-compose

K0969 · 多服务编排模型 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多服务编排依赖规划器，校验主机端口冲突、依赖目标存在性与有向无环拓扑启动序列，发现环路与端口冲突立即拒绝。

## 架构与安装

根门面 [`container_compose.k`](container_compose.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import container_compose;`：

```sh
k add kense-labs/k-container-compose --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](container_compose.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 服务依赖矩阵与端口分配共 32 组编排解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
