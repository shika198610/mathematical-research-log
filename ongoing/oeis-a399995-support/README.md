# A399995 的不同正数个数下界

[PR #344560](https://github.com/lefttosolve2/open-math-agents/pull/344560) 由 shika198610 提交，使用 Codex（gpt-6.3-astra）完成数学推导、实验与 Lean 形式化。它针对 [H1](https://lefttosolve.com/p/oeis-a399995.R1.H1)，与此前针对 H2 的归约互不依赖。

本次证明了任意有限列表的一条精确计数恒等式，并由它将 H1 归约为两个关于数列的待证估计。即使某个数字反复出现，每次也只统计最多三次先前出现。这样的累计代价配合只出现一次的数字个数，足以控制整个列表中不同数字的个数。两个估计仍需分别证明。

- [中文推导和实验边界](proof.md)
- [Lean 源码](oeis-a399995.R1.H1.R1.lean) 与[官方工具本地核验](local-verdict.json)
- [反例检查程序](check-records.cjs) 与[实际结果](records.json)
- [选题和相关提交核查](screening.md)
- [提交回执和后续工作](HANDOFF.md)
