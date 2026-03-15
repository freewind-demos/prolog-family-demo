# Prolog 家族关系演示

这是一个经典的 Prolog 示例，演示如何使用逻辑规则描述和查询家族关系。

## 什么是 Prolog？

Prolog（Programming in Logic）是一种基于逻辑编程范式的编程语言。它特别适合用于人工智能、专家系统和自然语言处理等领域。在 Prolog 中，你定义事实和规则，然后让引擎为你推导结论。

## 运行方式

```bash
gprolog --consult family.pl
```

## 代码解释

### 事实（Facts）

```prolog
father(tom, bob).
father(tom, alice).
mother(susan, bob).
```

这些是已知的事实，表示"Tom 是 Bob 的父亲"、"Susan 是 Bob 的母亲"等关系。

### 规则（Rules）

```prolog
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).
```

这条规则表示：如果 X 是 Y 的父亲，或者 X 是 Y 的母亲，那么 X 是 Y 的父母。

```prolog
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
```

祖父母关系是通过两层父母关系推导出来的。

### 查询（Queries）

程序会自动执行以下查询：
- Tom 的孩子们
- Bob 的父母
- Charlie 的祖父母
- Alice 和 Bob 的兄弟姐妹关系
- Emily 的祖先

## 了解更多

- [GNU Prolog 官方文档](https://www.gnu.org/software/prolog/)
- [Learn Prolog - 家族关系教程](https://www.metalevel.at/prolog/prologintro.html)
