# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp lattice polytope volume bounds in Tsuchiya’s boundary trinomial case

## Original statement

    For each fixed pair of integers $k,b\ge2$, determine the greatest possible normalized volume $M(k,b)$ of a lattice polytope $P$ with Ehrhart numerator $h_P^*(t)=1+at^k+bt^{2k}$, allowing the dimension and the positive integer $a$ to vary.
    
    Give the exact value as a function of $k$ and $b$. Prove that every admissible polytope has normalized volume at most $M(k,b)$ and that this value is attained for each pair.

## Source or original work

    Akiyoshi Tsuchiya, preprint on Scott-type inequalities for trinomial Ehrhart numerators, arXiv:2610.35287v1, October 2026. Section One, Remark One dot Four, page two, final sentence of the remark, concerning the boundary case.

## Definitions and assumptions

    Let $d$ be a nonnegative integer and let $P\subseteq\mathbb{R}^d$ be a full-dimensional lattice polytope, the convex hull of a finite set of points in $\mathbb{Z}^d$. Its Ehrhart numerator $h_P^*(t)$ is defined by
    
    $$\sum_{j\ge0}\lvert jP\cap\mathbb{Z}^d\rvert t^j=\frac{h_P^*(t)}{(1-t)^{d+1}}.$$
    
    The normalized volume is $\operatorname{vol}(P)=h_P^*(1)=d!\,\operatorname{vol}_{\mathrm{Eucl}}(P)$. The displayed trinomial is an equality of entire polynomials with integers $a\ge1$, $b\ge2$, and $k\ge2$.
