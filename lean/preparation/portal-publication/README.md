# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Grosjean–Huillet conjecture on the inverse of a critical Carleman Jordan chain

## Original statement

    Let $(\alpha_r)_{r\ge 0}$ be a real sequence with $\alpha_0=0$, $\alpha_1=1$, and $\alpha_2\ne0$. Form the formal power series $\phi(x)=\sum_{r\ge 1}\alpha_r x^r$. For each integer $N\ge 1$, let $P_N$ be its principal Carleman truncation, with entries $P_N(i,j)=[x^j]\phi(x)^i$ for $1\le i,j\le N$.
    
    Write $W=[w_1,\ldots,w_N]$. A normalized upper triangular Jordan-chain matrix for $P_N$ has $w_1=e_1=(1,0,\ldots,0)^{\mathsf T}$ and $P_Nw_1=w_1$. For $2\le k\le N$ it satisfies $P_Nw_k=w_{k-1}+w_k$ and $w_k(1)=0$. For all $k$, it has $w_k(i)=0$ when $i>k$.
    
    For $m\ge 1$, let $\sigma(m,j)$ sum $\prod_{\ell=1}^m P_N(i_\ell,i_{\ell+1})$ over all paths $1=i_1<\cdots<i_{m+1}=j$. An empty sum is zero, in particular for $j\le m$. Set $\sigma(0,j)=\delta_{1j}$, which equals $1$ at $j=1$ and $0$ otherwise.
    
    For every such sequence and every $N\ge 1$, prove that a normalized upper triangular Jordan-chain matrix exists and that every such $W$ is invertible and satisfies
    $$
    (W^{-1})_{k,j}=\sigma(k-1,j)\qquad(1\le k\le j\le N).
    $$

## Source or original work

    Nicolas Grosjean and Thierry Huillet, Some combinatorial aspects of discrete non-linear population dynamics, arXiv:1610.05919v1 (19 October 2016). §2.2, p. 7, the unnumbered conjecture immediately after the definition and examples of σ, before Eq. (10). The normalized chain and its first superdiagonal are in §2.2, p. 6. The Carleman matrix is defined by Eq. (2), §2, p. 2.

## Definitions and assumptions

    The coefficients are real, $\alpha_0=0$, $\alpha_1=1$, $\alpha_2\ne0$, and $N$ is a positive integer. In the paper's critical case $P_N(i,i+1)=i\alpha_2$, so the normalization recursion uses the nonzero coefficient $\alpha_2$. All coefficients are taken formally.
