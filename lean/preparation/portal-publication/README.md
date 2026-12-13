# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bruhat slides between competing chains in bad intervals (Shah’s Open Problem 3)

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
