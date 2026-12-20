# k-collections-deque

K0084 · 双端队列 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

双端整数环形队列，容量 256，满和空操作返回失败。

## 架构与安装

公开接口与实现位于 [`collections_deque.k`](collections_deque.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_deque;`：

```sh
k add kense-labs/k-collections-deque --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_deque.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：遍历所有 4 步双端操作，与移位数组对照。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
