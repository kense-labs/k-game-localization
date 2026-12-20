# k-game-localization

K1540 · 多语言资源包 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 多语言资源包加载与复数规则选择器，校验 BCP-47 区域标签非空、词条配额并在缺失目标语种时安全回退默认语种。

## 架构与安装

根门面 [`game_localization.k`](game_localization.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_localization;`：

```sh
k add kense-labs/k-game-localization --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_localization.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：区域码(en/zh/fr/空)、词条数(0..100)与复数计数共 24 组本地化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
