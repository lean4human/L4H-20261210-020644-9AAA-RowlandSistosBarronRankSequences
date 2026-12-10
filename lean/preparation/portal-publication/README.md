# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rowland–Sistos Barrón’s finiteness conjecture for rank sequences

## Original statement

    Let $\mathcal{C}$ be the set of constant-recursive integer sequences $s\colon\mathbb{N}\to\mathbb{Z}$. The rank sequence of $s\in\mathcal{C}$ is $R_s(M)=\operatorname{rank}((s(n)^M)_{n\ge 0})$ for every positive integer $M$. The conjecture asserts that for every integer $r\ge 1$, the set
    
    $$\{R_s\mid s\in\mathcal{C},\ \operatorname{rank}(s)=r\}$$
    
    is finite.

## Source or original work

    Eric Rowland and Jesús Sistos Barrón, “Complexity of powers of a constant-recursive sequence,” arXiv:2501.14643v1 (24 January 2025). The finiteness conjecture is in §1, p. 2, and the definitions are in §2, p. 3.

## Definitions and assumptions

    A recurrence of positive order $d$ uses constants $c_0,\ldots,c_{d-1}\in\mathbb{Q}$ with $c_0\ne 0$ and satisfies $s(n+d)=\sum_{j=0}^{d-1}c_j s(n+j)$ for every $n\ge N$ for some $N\ge 0$. Order $0$ describes an eventually zero sequence. A sequence is constant-recursive if it admits such a recurrence, and its rank is the least admissible order. The powers are taken termwise. Two rank sequences coincide if they agree at every positive exponent.
