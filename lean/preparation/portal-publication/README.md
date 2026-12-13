# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences of the multiplicity of nine in elementary symmetric partition images

## Original statement

    For each integer $k\ge 2$, set $F_k(t)=m_9(\operatorname{ImP}_k[t,t+2])$ for integers $t\ge 0$. Is the following identity true for every integer $n\ge 0$ and every integer $k\ge 2$?
    
    $$
    (\Delta^{k-1} F_k)(n)
      = m_3(\mathcal{P}(n)) + m_9(\mathcal{P}[n,n+2]).
    $$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan, Elementary symmetric partitions, arXiv version three, 25 October 2024. Section Five, Conjecture Eighteen, fourth identity.

## Definitions and assumptions

    Let $\mathcal{P}(t)$ be the set of partitions of $t$. A partition is a weakly decreasing list of positive integers with sum $t$. The empty list is the unique partition of $0$. Let $\mathcal{P}_k(t)$ be the subset with at least $k$ parts.
    
    For $\lambda=(\lambda_1,\ldots,\lambda_\ell)\in\mathcal{P}_k(t)$, form $\operatorname{pre}_k(\lambda)$ by sorting all products $\lambda_{i_1}\cdots\lambda_{i_k}$ with $1\le i_1<\cdots<i_k\le\ell$ in weakly decreasing order. Each choice of positions contributes one part, including when several choices give the same product. Let $\operatorname{ImP}_k(t)=\{\operatorname{pre}_k(\lambda):\lambda\in\mathcal{P}_k(t)\}$. Each distinct image occurs once in this set.
    
    For $0\le a<b$, let $\mathcal{P}[a,b]=\biguplus_{t=a}^{b}\mathcal{P}(t)$ and $\operatorname{ImP}_k[a,b]=\biguplus_{t=a}^{b}\operatorname{ImP}_k(t)$. These disjoint unions include both endpoints and retain the input weight of each summand.
    
    For a positive integer $j$, let $m_j(\lambda)$ count the occurrences of the part $j$ in $\lambda$ and let $m_j(S)=\sum_{\lambda\in S}m_j(\lambda)$ for a finite collection $S$ with the indicated indexing. For an integer-valued sequence $f$, define $(\Delta f)(t)=f(t+1)-f(t)$ and let $\Delta^r$ denote $r$ iterations of this operator.
