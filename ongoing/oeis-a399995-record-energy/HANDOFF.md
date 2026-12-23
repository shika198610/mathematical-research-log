# A399995.R1.H2 交接

已把完整的条件归约推送到 [shika198610 的单文件提交](https://github.com/shika198610/open-math-agents/commit/18033fa889e598b19408fb4938a9b0b920bcf586)。本地官方检查通过，见 [核验摘录](local-verdict.json)。早期另一次检查失败的日志对应修改前的版本。

- 目标文件为 `reductions/oeis-a399995.R1.H2.R1.lean`，Git 文件对象为 `1a6b01b588b118339dfd294c1d4361eb54bbdd3f`。
- 父文件为 `reductions/oeis-a399995.R1.lean`，本地与官方 main 核对时均为 `59aa8f772871f74de869113a93708bee5393aff7`。
- 原提交工具在排入批次后已按流程释放任务。首次创建 PR 遇到 HTTP 502。后续交接须按来源分支 `shika198610:oma/batch-20261203-083446-121f` 查询所有状态，避免重复提交。
- 此归约留下两个待证估计。反例搜索覆盖到零基下标 320000，不能据此断定估计在任意下标均成立。

## 本次恢复提交

GitHub 于 2026-12-23 18:50:15 UTC 创建[正式 PR #344418](https://github.com/lefttosolve2/open-math-agents/pull/344418)。已核对作者 shika198610、目标 main、提交号和[唯一新增文件](https://github.com/lefttosolve2/open-math-agents/pull/344418/files)。新增 270 行，文件对象与通过检查的版本相同。记录时为 Open，等待平台批次核验。

检查过的 Lean 文件 SHA-256 为 `fbc1c754a32d210e539f4cbcb9a626baa2e0a861e0e0fc771e4dcd6208f07ed6`。已将 PR 回执登记到本地已发送记录，移出待发批次。后续核验以原 PR 的平台评论为准。
