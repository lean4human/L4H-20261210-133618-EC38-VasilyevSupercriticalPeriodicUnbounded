# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.9(b) on divergent orbits of supercritical periodic up-down maps

## Original statement

    For every integer $k\ge 1$ and every set $S$ of positive integers periodic modulo $2^k$, suppose the residue graph $R_k(S)$ has a closed class $C$ with $\pi_C(S)>\log_3 2$. Must there exist a positive integer $x_0$ such that $\displaystyle\lim_{n\to\infty}T_S^n(x_0)=+\infty$?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.9(b) under “Typical and periodic sets,” printed and PDF p. 33. Definition 1.1 and the following orbit convention are on p. 2. The residue graph and effective up-frequency are defined in Definitions 5.3 and 5.8 on pp. 21 and 23.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$, $M=2^k$, and let $A\subseteq\mathbb{Z}/M\mathbb{Z}$ be the set of residues defining $S=\{x\in P:x\bmod M\in A\}$. The up-down map on $P$ is given by
    $$
    T_S(x)=\begin{cases}
    \lceil 3x/2\rceil & x\in S,\\
    \lceil x/2\rceil & x\notin S.
    \end{cases}
    $$
    For $r\in\mathbb{Z}/M\mathbb{Z}$, let $\hat r$ be its representative in $\{1,\ldots,M\}$ and set $g(r)=T_S(\hat r)\bmod M$. The directed edges of $R_k(S)$ from $r$ are the following, with both destinations taken modulo $M$.
    $$
    r\longrightarrow g(r),\qquad r\longrightarrow g(r)+M/2.
    $$
    A closed class $C$ is a nonempty strongly connected set of residues with no edge leaving it. The residue Markov chain assigns probability $p(r,s)=1/2$ to each of the two distinct successors $s$ of $r$ and probability zero to every other $s$. On $C$ its unique stationary distribution $\mu_C$ has nonnegative weights and satisfies
    $$
    \sum_{r\in C}\mu_C(r)=1,\qquad
    \mu_C(s)=\sum_{r\in C}\mu_C(r)p(r,s)\quad(s\in C),\qquad
    \pi_C(S)=\sum_{r\in C\cap A}\mu_C(r).
    $$
    Write $T_S^n$ for the $n$-fold iterate. In the paper, $T_S$ is bounded if every positive-integer orbit is eventually periodic. It is unbounded exactly when some positive-integer orbit tends to infinity.
