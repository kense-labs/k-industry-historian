# 历史测点存储接口草案

建议导入名为 `industry_historian`。以下为讨论用伪签名，未承诺 K ABI。

```text
query_series(input, options) -> Result
historian_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 离线测点与设备定义，首个夹具使用「为历史测点存储构造最小有效离线测点与设备定义，调用 query_series。对照组覆盖同一测点连续读数和一次缺测」 |
| 成功 | 返回测量记录或状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无效读数不得算作零值 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
