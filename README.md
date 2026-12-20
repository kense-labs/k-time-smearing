# k-time-smearing

K0060 · 闰秒平滑 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

闰秒线性平滑偏移器，在窗口 [center-half, center+half] 内单调平滑插入(+1s)或删除(-1s)闰秒偏移，窗口外保持常值无跳变。

## 架构与安装

根门面 [`time_smearing.k`](time_smearing.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_smearing;`：

```sh
k add kense-labs/k-time-smearing --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_smearing.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：方向 -1/0/1/2、半窗 0/1000 与窗口前/中/后时刻组合，验证参数拒绝、端点连续与线性单调性。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
