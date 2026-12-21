# 双端队列接口草案

建议导入名为 `collections_deque`。以下为讨论用伪签名，未承诺 K ABI。

```text
push_front(q, x) -> bool
push_back(q, x) -> bool
pop_front(q) -> i64, bool
pop_back(q) -> i64, bool
peek_front(q) -> i64, bool
peek_back(q) -> i64, bool
get(q, idx) -> i64, bool
len(q) -> i64
is_empty(q) -> bool
clear(q)
deque_diagnostic(q) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为双端队列构造最小有效元素序列与操作，调用 push_front。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
