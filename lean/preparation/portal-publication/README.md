# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rational Turán exponents of a single uniform hypergraph (Liu–Dai, Conjecture 5.1)

## Original statement

    For every integer \(k\ge 3\) and every rational \(r\in[1,k/2]\), is there a single finite simple \(k\)-uniform hypergraph \(F\) such that \(\operatorname{ex}_k(n,F)=\Theta(n^{k-r})\)?
    
    Here \(\operatorname{ex}_k(n,F)\) is the maximum number of edges in an \(F\)-free simple \(k\)-uniform hypergraph on exactly \(n\) vertices.

## Source or original work

    Chang Liu and Jue Dai, Rational Turán exponents of a single k-uniform hypergraph, arXiv:2611.07290v1 (2026). Conjecture 5.1, §5 (printed p. 16).

## Definitions and assumptions

    Every edge is a \(k\)-element vertex set. A copy of \(F\) is an injection from its entire vertex set, including isolated vertices, that sends each edge to a host edge. A host is \(F\)-free if it contains no such copy. The maximum is taken to be zero when the family of admissible hosts is empty. The same \(F\) must work for all sufficiently large integers \(n\). Specifically, there must exist real \(c,C>0\) and an integer \(N\ge 0\) such that \(c n^{k-r}\le \operatorname{ex}_k(n,F)\le C n^{k-r}\) for every integer \(n\ge N\).
