# k-collections-deque

K 语言的双端队列库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

双端整数环形队列，容量 256，满和空操作返回失败。

## 使用

```k
import collections_deque from "kense-labs/k-collections-deque@main";
```

[实际接口](collections_deque.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为遍历所有 4 步双端操作，与移位数组对照。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
