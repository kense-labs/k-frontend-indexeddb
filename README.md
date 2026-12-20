# k-frontend-indexeddb

K1345 · 浏览器结构存储 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

IndexedDB 对象仓库事务打开器，按数据库版本号与读写模式验证升级需求并拒绝版本回退。

## 架构与安装

根门面 [`frontend_indexeddb.k`](frontend_indexeddb.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_indexeddb;`：

```sh
k add kense-labs/k-frontend-indexeddb --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_indexeddb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：现有库版本、请求版本与事务读写模式共 48 组对象仓库验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
