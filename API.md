# 浏览器结构存储接口草案

建议导入名为 `frontend_indexeddb`。以下为讨论用伪签名，未承诺 K ABI。

```text
open_store(input, options) -> Result
indexeddb_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 网页上下文与事件，首个夹具使用「为浏览器结构存储构造最小有效网页上下文与事件，调用 open_store。对照组覆盖挂载、更新、卸载同一元素」 |
| 成功 | 返回页面变更或数据结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。卸载时取消监听和待处理任务 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
