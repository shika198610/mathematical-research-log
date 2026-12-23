# A399995 的纪录上界归约

[正式 PR #344418](https://github.com/lefttosolve2/open-math-agents/pull/344418) 由 shika198610 提交。创建时已核对文件及提交号，平台核验结果以 PR 内的批次回执为准。

目标是 [oeis-a399995.R1.H2](https://lefttosolve.com/p/oeis-a399995.R1.H2)。[Lean 源码](oeis-a399995.R1.H2.R1.lean) 已通过本地官方检查。核验结论只涉及两项假设推出 H2 的蕴含关系。两项假设和原猜想仍待证明。

顾问提出用前缀频数计数。Codex 在此基础上形式化了反射频数不等式、早期纪录验证及最终归约。前缀验证方法沿用[父归约](https://github.com/lefttosolve2/open-math-agents/pull/122828)，源码已注明出处。

把每个数的出现次数与它的配对对象的出现次数进行比较。两者相差越大，可以组成目标和的数对就越少。一个估计限制出现次数的集中程度，另一个估计要求配对双方有足够大的差异。两者合起来就给出所需的纪录上界。

详见[推导](proof.md)、[反例搜索](extended-results.json)和[交接记录](HANDOFF.md)。
