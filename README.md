# k-http-headers

K 语言的标头集合库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

32 项大小写不敏感的单值 HTTP 头集合，拒绝非法字段名与控制字符，不合并多值头。

## 使用

```k
import http_headers from "kense-labs/k-http-headers@main";
```

[实际接口](http_headers.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举 ASCII 字节写入头值，失败保留旧值。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
