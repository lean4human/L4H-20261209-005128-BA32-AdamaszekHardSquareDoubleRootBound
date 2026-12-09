# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Adamaszek’s Conjecture 1.5 on root multiplicities of hard-square cylinder denominators (second bullet)

## Original statement

    Let $P_m$ be the path on $m$ vertices and $C_{4n}$ the cycle on $4n$ vertices, with $m\ge0$ and $n\ge1$. Their Cartesian product has cylindrical boundary conditions. For a finite graph $G$ define its Witten index
    $$Z(G)=\sum_{I\subseteq V(G)\,\text{ independent}}(-1)^{|I|}=1-\chi(\operatorname{Ind}(G)).$$
    Include the empty independent set in the sum. Define
    $$f_{4n}(t)=\sum_{m\ge0}Z(P_m\times C_{4n})t^m.$$
    
    Prove that for every positive integer $n$, the denominator of the reduced rational function $f_{4n}(t)$ has no complex root of multiplicity greater than two. Equivalently, there exist coprime polynomials $p,q\in\mathbb C[t]$ with $q(0)=1$ and $qf_{4n}=p$ as formal power series, such that every root of $q$ has multiplicity at most two.
    
    The paper says “has only double zeroes”. Its own Table 2 gives $f_4(t)=-(t^2+1)/((t-1)(t+1)^2)$ in reduced form, exhibiting a simple root and a double root. The target uses the upper-bound interpretation supported by this table and the stated linear-growth consequence. By Theorem 1.3 all denominator roots are roots of unity, so the conjectured bound implies $|Z(P_m\times C_{4n})|=O(m+1)$ for each fixed $n$.

## Source or original work

    Michał Adamaszek, Hard squares on cylinders revisited, arXiv:1202.1655v2 (16 April 2012). Section 1, Conjecture 1.5, second bullet, p. 3. Definitions of Z and f_n on p. 2. Table 2, p. 17, supplies reduced denominators. “After the reduction of common factors: [...] f4n(t) can be written as a quotient whose denominator has only double zeroes. Consequently, for any fixed n, the sequence a_m = Z(P_m × C_{4n}) has linear growth.”

## Definitions and assumptions

    Positive integer $n$, path lengths $m\ge0$, ordinary generating series about $t=0$, Cartesian graph product, and reduction over $\mathbb C[t]$. The empty graph at $m=0$ has Witten index 1.
