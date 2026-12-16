# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 1184 on the Dickman prediction for integers with large prime factors in short intervals

## Original statement

    For every fixed real $\alpha>1$ and every sequence $n=n(k)$ of positive integers with $k\to\infty$ through integers and $\log n(k)/\log k\to\alpha$, does the proportion converge as follows?
    
    $$
    \frac{f(n(k),k)}{k}\longrightarrow 1-\rho(\alpha)
    $$
    
    Equivalently, does $f(n,k)=(1-\rho(\alpha)+o(1))k$ whenever $n=k^{\alpha+o(1)}$?
    
    The equivalent uniform formulation is as follows. For each fixed $\alpha>1$ and each $\varepsilon>0$, do there exist $\delta>0$ and an integer $K\ge 2$ such that for every pair of integers $k\ge K$ and $n\ge 1$ with $\left|\frac{\log n}{\log k}-\alpha\right|<\delta$ the following bound holds?
    
    $$
    \left|\frac{f(n,k)}{k}-(1-\rho(\alpha))\right|<\varepsilon
    $$

## Source or original work

    Paul Erdős, “Problems and results on consecutive integers,” Publicationes Mathematicae Debrecen 23 (1976), 271–282. Printed p. 272 (PDF p. 2), equation (3) and the sentence beginning “It seems certain that” after equation (2). The count is defined in the last paragraph of printed p. 271 (PDF p. 1).

## Definitions and assumptions

    For integers $n\ge 1$ and $k\ge 2$, put
    
    $$
    f(n,k)=\#\{i\in\{1,\ldots,k\}:\ \exists\text{ prime }p>k\text{ with }p\mid(n+i)\}.
    $$
    
    Each qualifying integer in the block $n+1,\ldots,n+k$ contributes one to the count. The function $\rho$ is the unique continuous function on $[0,\infty)$ with $\rho(u)=1$ for $0\le u\le 1$ and
    
    $$
    u\rho(u)=\int_{u-1}^{u}\rho(t)\,dt\qquad(u\ge 1).
    $$
    
    Erdős writes $c_\alpha$ for the global smooth-number density at the same exponent, which equals $\rho(\alpha)$.
