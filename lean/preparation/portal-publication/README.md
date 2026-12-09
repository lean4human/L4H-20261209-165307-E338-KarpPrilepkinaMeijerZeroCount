# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Prilepkina Meijer G Zero-Count Conjecture

## Original statement

    Let $p\ge 1$ be an integer and let $a,b\in\mathbb R^p$ satisfy $a_i\ge 0$ for every $i$ and $\psi=\sum_{i=1}^p(b_i-a_i)>0$. For $0<t<1$, set
    $$v(t)=\sum_{i=1}^p(t^{a_i}-t^{b_i}).$$
    For $0<x<1$, the Meijer $G$-function in the conjecture is given by
    $$G_{p,p}^{p,0}\!\left(x\,\middle|\,\begin{matrix}b\\a\end{matrix}\right)
    =\frac{1}{2\pi i}\int_{1-i\infty}^{1+i\infty}
      x^{-s}\frac{\prod_{j=1}^p\Gamma(a_j+s)}{\prod_{j=1}^p\Gamma(b_j+s)}\,ds.$$
    The vertical integral is absolutely convergent when $\psi>1$. For $0<\psi\le 1$, take the limit of the integrals from $1-iR$ to $1+iR$ as $R\to\infty$, as in Theorem 6.
    
    For every such $p,a,b$, is the number of distinct zeros of $G_{p,p}^{p,0}(x\mid b/a)$ on $(0,1)$ at most the number of distinct zeros of $v(t)$ on $(0,1)$? Count an infinite zero set as $+\infty$.

## Source or original work

    Conjecture 1 in §2 of the 17 April 2015 arXiv revision, p. 5.

## Definitions and assumptions

    Let $p\ge 1$ be an integer and let $a,b\in\mathbb R^p$. Assume $a_i\ge 0$ for every $i$ and $\psi=\sum_{i=1}^p(b_i-a_i)>0$.
