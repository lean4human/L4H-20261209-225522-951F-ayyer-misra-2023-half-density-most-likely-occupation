# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ayyer–Misra’s one-site mode at half-integer density in the extreme regimes of the asymmetric K-exclusion process

## Original statement

    For every such triple $(r,K,k)$, does there exist $\varepsilon>0$ such that for every $t>0$ with $t<\varepsilon$ or $t>1/\varepsilon$, the maximizers of $p_t(a)$ over $a\in\{0,\ldots,K\}$ are exactly the ones below?
    
    - If $2k+1<K$, the unique maximizer is $k$.
    - If $K<2k+1$, the unique maximizer is $k+1$.
    - If $2k+1=K$, then $k$ and $k+1$ tie and both have strictly larger probability than every other allowed occupation.

## Source or original work

    Arvind Ayyer and Samarth Misra, An exactly solvable asymmetric K-exclusion process, arXiv:2310.03343v2 (2024), DOI 10.1088/1751-8121/ad5edd. §4.5, pp. 21–22.

## Definitions and assumptions

    Consider the $(q,t)$ asymmetric $K$-exclusion process on a ring with $L=2r$ sites and capacity $K$ at each site. Let $r,K,k$ be integers with $r\ge 2$, $K\ge 1$, and $0\le k<K$. Take $n=(2k+1)r$ particles, so the mean occupation is $n/L=k+1/2$. The configuration space is
    
    $$
    \Omega_{L,n}=\Bigl\{\eta\in\{0,\ldots,K\}^{L}:\ \sum_{i=1}^{L}\eta_i=n\Bigr\}.
    $$
    
    For $t>0$, define the $t$-integer, the $t$-factorial and the $t$-binomial coefficient by
    
    $$
    [m]_t=\sum_{j=0}^{m-1}t^j,\qquad
    [m]_t!=\prod_{j=1}^{m}[j]_t,\qquad
    B_t(K,a)=\frac{[K]_t!}{[K-a]_t!\,[a]_t!}.
    $$
    
    At $m=0$, the empty sum is $0$ and the empty product is $1$. The stationary weight and the stationary probability of occupation $a$ at site $1$ are
    
    $$
    w_t(\eta)=\prod_{i=1}^{L}t^{(\eta_i-1)(\eta_i-2)/2} B_t(K,\eta_i),\qquad
    p_t(a)=\frac{\displaystyle\sum_{\substack{\eta\in\Omega_{L,n}\\\eta_1=a}} w_t(\eta)}
    {\displaystyle\sum_{\eta\in\Omega_{L,n}}w_t(\eta)}.
    $$
    
    The stationary law is independent of the asymmetry parameter $q\ge 0$.
