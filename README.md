# k-geometry-hull

K1823 · 凸包计算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Andrew 单调链二维凸包算法，精确整数叉积剔除内点与凹点，计算凸包顶点数与两倍面积，拒绝共线或不足三点退化输入。

## 架构与安装

根门面 [`geometry_hull.k`](geometry_hull.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_hull;`：

```sh
k add kense-labs/k-geometry-hull --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_hull.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：三角形、含内点正方形、共线点集与不足三点共 16 组凸包验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
