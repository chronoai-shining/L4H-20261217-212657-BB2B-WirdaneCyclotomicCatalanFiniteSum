# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A finite-sum formula for Wirdane’s cyclotomic Catalan triangle

## Original statement

    For every integer $n\ge 1$, $0\le k\le n$, and $\mu\ge 1$, set $\omega=\exp(2\pi\mathrm{i}/\mu)$. Prove the following finite-sum formula.
    
    $$
    C^{(\mu)}_{n,k}
    =\sum_{\substack{0\le j_1\le\cdots\le j_n\le k\\ j_i\le i-1\ (1\le i\le n)}}
    \omega^{\,\sum_{i=1}^{n}(i-1-j_i)}.
    $$
    
    The sum runs over integer sequences. At $k=n$ the bound on $j_n$ is redundant, giving the same sum as at $k=n-1$.

## Source or original work

    Wirdane Youssouf, Combinatorial Study of the q-Catalan Triangle and Its Generalizations, arXiv 2605.14682v1, 14 May 2026. Section 9, item (3), p. 9, using the cyclotomic specialization in Section 6, pp. 7–8, and Equation (4), p. 2.

## Definitions and assumptions

    Let $S'_{n,k}(312)$ consist of the permutations of $\{1,\ldots,n\}$ with no $a<b<c$ satisfying $\pi_b<\pi_c<\pi_a$ and with maximum $n$ at a position at most $k+1$. For $1\le r\le \mu$, let $\operatorname{inv}_r(\pi)$ count the inversions $a<b$ with $\pi_a>\pi_b$ and $\pi_a\equiv r\pmod\mu$. Here $r=\mu$ represents residue zero. The equal-root specialization of Definitions 6.1 and 6.2 is
    
    $$
    C^{(\mu)}_{n,k}
    =\sum_{\pi\in S'_{n,k}(312)}\prod_{r=1}^{\mu}\omega^{\operatorname{inv}_r(\pi)}.
    $$
