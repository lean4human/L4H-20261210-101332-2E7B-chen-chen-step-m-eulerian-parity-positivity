# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen and Chen’s even-row nonnegativity conjectures for step-m Eulerian triangles

## Original statement

    For each $m\in\{-3,-4,-5\}$, consider functions $T\colon\mathbb{N}\times\mathbb{N}\to\mathbb{Z}$ with $T(n,1)=T(n,n)=1$ for every $n\ge 1$ and
    $$
    T(n,k)=\bigl(m(n-k)+1\bigr)T(n-1,k-1)+\bigl(m(k-1)+1\bigr)T(n-1,k)
    $$
    whenever $1<k<n$.
    
    Show that for each of the three steps such a function exists and that every such function satisfies $T(n,k)\ge 0$ for every positive even $n$ and every $k$ with $1\le k\le n$.

## Source or original work

    Xin Chen and Yudian Chen, OEIS A392664 (2026), with companion entries A392665 and A392666. The conjectures appear in COMMENTS and the defining recurrences in FORMULA. [OEIS A392664](https://oeis.org/A392664)

## Definitions and assumptions

    The triangle consists of the positions $1\le k\le n$. Row zero and positions outside the triangle can take arbitrary integer values.
