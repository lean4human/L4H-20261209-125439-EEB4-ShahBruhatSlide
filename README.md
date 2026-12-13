# Bruhat slides between competing chains in bad intervals (Shah’s Open Problem 3)

## Original statement

For every positive integer $n$ and every bad pair $u\le w$ in the strong Bruhat order on $S_n$, do there exist two distinct competing saturated chains from $u$ to $w$ related by a slide, as in Shah’s Example 4.2?

For a cover swapping positions $a<b$, give the cover the label $x_a+\cdots+x_{b-1}$. The weight $m_C$ of a saturated chain $C$ is the product of its labels. The pair $u\le w$ is bad if no chain weight has support equal to the union of the supports of all chain weights from $u$ to $w$.

For each nonempty consecutive window $W\subseteq\{1,\ldots,n-1\}$, let $g_C(W)$ count the steps of $C$ whose labels involve only variables with indices in $W$. A chain competes if $g_C$ is minimal in the componentwise order among the window vectors of the saturated chains from $u$ to $w$.

In a slide, the first chain exchanges a pair of values and then performs a sequence of position swaps. The second chain performs that same sequence of position swaps in the same order and then exchanges the same pair of values in their current positions.

## Source or original work

Kian C. Shah, A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials, arXiv:2611.37903v1 (27 November 2026), DOI 10.48550/arXiv.2611.37903. §5, “Open problems and perspectives,” Open problem 3, p. 12. “Are slides general: for an arbitrary bad pair, are there always two competing chains which differ by moving one step from the beginning to the end, as in Example 4.2?”

## Definitions and assumptions

The endpoints are one-line permutations of $1,\ldots,n$. A swap of positions $a<b$ in a current permutation $v$ is an upward cover if $v(a)<v(b)$ and no position $a<c<b$ satisfies $v(a)<v(c)<v(b)$. The position swap lists must both give saturated chains with the given endpoints. Distinct chains with the same minimal window vector each count as competing.

## Source attribution

Authors: Kian C. Shah

Location: §5, “Open problems and perspectives,” Open problem 3, p. 12. “Are slides general: for an arbitrary bad pair, are there always two competing chains which differ by moving one step from the beginning to the end, as in Example 4.2?”

Kian C. Shah posed the general question in Open Problem 3. His Lemma 4.2 explains how the same value transposition can be performed at either end of a chain, and Example 4.2 exhibits a slide from chain B to chain A in the interval [1324, 4231].

Previous manuscript commit: `d091b90d5b04abf5c44ef629f75248f7ee171436`

## 中文题名

强 Bruhat 序坏区间中竞争链的滑移（Shah 开放问题 3）

## 中文题面

对每个正整数 $n$，以及 $S_n$ 的强 Bruhat 序中每个坏对 $u\le w$，是否总有两条不同的竞争饱和链从 $u$ 到 $w$，且其中一条可由另一条按 Shah 例 4.2 滑移得到？

交换位置 $a<b$ 的覆盖步带有标签 $x_a+\cdots+x_{b-1}$。饱和链 $C$ 的权 $m_C$ 是各步标签的乘积。若从 $u$ 到 $w$ 的所有链权的支撑之并无法由任何一条链的链权支撑实现，则称 $u\le w$ 为坏对。

对每个由连续指标组成的非空窗口 $W\subseteq\{1,\ldots,n-1\}$，记 $g_C(W)$ 为链 $C$ 上标签只含指标在 $W$ 中的变量的步数。如果 $g_C$ 在从 $u$ 到 $w$ 的所有饱和链的窗口向量中，按逐分量偏序为极小元，则称 $C$ 为竞争链。

滑移的第一条链先交换一对值，再依次执行一列位置交换。第二条链先按相同顺序执行这列位置交换，最后在这两个值当时所在的位置交换同一对值。

## 中文假设

端点以一行记号表示 $1,\ldots,n$ 的排列。在当前排列 $v$ 中，交换位置 $a<b$ 是一个向上的覆盖步，当且仅当 $v(a)<v(b)$，且不存在位置 $a<c<b$ 使 $v(a)<v(c)<v(b)$。两列位置交换都须给出指定端点之间的饱和链。窗口向量相同且均达到极小的不同链都算竞争链。

## 中文来源说明

Kian C. Shah，《A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials》，arXiv:2611.37903v1（2026 年 11 月 27 日），DOI 10.48550/arXiv.2611.37903。第 5 节“Open problems and perspectives”，第 12 页开放问题 3。作者问，对任意坏对，是否总有两条竞争链像例 4.2 那样通过把一步从开头移到末尾而相互关联。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
