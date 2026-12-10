# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Johnson–Ravi Problem 7.1 on the maximum number of additive triples over the field of three elements

## Original statement

    For subsets $A,B\subseteq\mathbb{F}_3^n$ with $|A|=s$ and $|B|=t$, count the ordered triples $(a,b,b^\prime)\in A\times B\times B$ satisfying $a+b=b^\prime$. Let $g_n(s,t)$ be the maximum of this count as $A,B$ vary. For every admissible $n,s,t$, is the following equality true?
    
    $$g_n(s,t)=s(t-r)+r^2-(h-s)c_k(r),\qquad c_k(r)=\max\{0,r-h/3,2r-h\}.$$

## Source or original work

    Laura Johnson and Ananthakrishnan Ravi, The additive triple spectrum in $\mathbb{F}_3^n$, arXiv:2611.37848v1 (27 November 2026), DOI 10.48550/arXiv.2611.37848. §7.1, Problem 7.1, p. 16. The additive triple spectrum and its maximum are defined in §1, pp. 1–3. The least power of three is defined in §4, Eq. (9), p. 9.

## Definitions and assumptions

    Let $n,s,t$ be integers with $n\ge1$. Set $N=3^n$ and assume $4\le s<N/3$ and $0<t<N$. Let $h=h_s=3^k$ be the least power of $3$ at least $s$. Assume $h\nmid t$ and write $t=mh+r$ with $0<r<h$. The sets $A$ and $B$ may overlap, and the entries of a triple need not be distinct. The equality requires both a pair attaining the displayed value and an upper bound for all pairs of the given sizes.
