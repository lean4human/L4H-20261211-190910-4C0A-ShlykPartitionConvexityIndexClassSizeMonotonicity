# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shlyk’s conjecture on the monotonicity of convexity index class sizes for integer partitions

## Original statement

    For a positive integer $n$ and an integer $k\ge 2$, let $C_k(n)$ be the set of partitions of $n$ that admit a representation with $k$ terms and for which every representation has at least $k$ terms.
    
    Shlyk conjectured that for every positive integer $n$ and all integers $2\le k<\ell$,
    $$
    \lvert C_\ell(n)\rvert \le \lvert C_k(n)\rvert.
    $$

## Source or original work

    Vladimir A. Shlyk, On the Vertex Growth Rate of Integer Partition Polytopes and Their Non-Vertex Structure, 2026. Section Three, subsection One, in the paragraph immediately after Figure One on printed pages eight and nine.

## Definitions and assumptions

    Identify a partition of $n$ with its multiplicity vector $x=(x_1,\ldots,x_n)$, where each $x_s$ is a nonnegative integer and $\sum_{s=1}^{n} s x_s=n$.
    
    A representation of $x$ with $r$ terms uses pairwise distinct partitions $y^{(1)},\ldots,y^{(r)}$ of $n$, each different from $x$, and strictly positive real coefficients $\lambda_1,\ldots,\lambda_r$ satisfying
    $$
    \sum_{j=1}^{r}\lambda_j=1,\qquad x_s=\sum_{j=1}^{r}\lambda_j y_s^{(j)}\quad (1\le s\le n).
    $$
