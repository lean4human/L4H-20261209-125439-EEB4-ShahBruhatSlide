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
