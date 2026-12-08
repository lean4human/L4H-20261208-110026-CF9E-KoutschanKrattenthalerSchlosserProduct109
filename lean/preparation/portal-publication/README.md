# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23, equation (10.9), on the determinant G₂,₁,₂,₀

## Original statement

    For an integer $n\ge1$, define
    
    $$
    G_{2,1,2,0}(n)=
    \det_{0\le i,j\le n-1}
    \left(2^{i+1}\binom{i+4j+2}{4j+2}+\binom{4j-i}{4j+2}\right).
    $$
    
    Prove that for every such $n$,
    
    $$
    G_{2,1,2,0}(n)=
    \prod_{i=1}^{n}
    \frac{\Gamma(6i-1)\,\Gamma\!\left(\frac{i+2}{4}\right)}
    {2(2i-1)\,\Gamma(5i-1)\,\Gamma\!\left(\frac{5i-2}{4}\right)}.
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024). arXiv:2401.08481v1, §10, Conjecture 23, equation (10.9), p. 33. The determinant is defined on p. 32 and the binomial convention in equation (1.2), p. 1.

## Definitions and assumptions

    The row and column indices start at zero. For an integer $p$, use the generalized binomial coefficient of equation (1.2).
    
    $$
    \binom{x}{p}=\frac{1}{p!}\prod_{r=0}^{p-1}(x-r)\qquad (p\ge0).
    $$
    
    The empty product equals $1$, and $\binom{x}{p}=0$ for $p<0$. In this determinant $x$ can be negative, and $p=4j+2$. Here $\Gamma$ is the Euler gamma function evaluated at positive real arguments.
