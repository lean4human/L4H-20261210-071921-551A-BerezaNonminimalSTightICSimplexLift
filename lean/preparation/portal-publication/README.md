# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Orthocentric simplex lifts of nonminimal s-tight informationally complete measurements

## Original statement

    For every measurement under these hypotheses, establish the following proposed geometric characterization of strict s-tightness.
    
    There exist $s_i>0$ and $A>0$ with
    $$
    \sum_{i=1}^n s_i^2\langle x,\psi_i\rangle\psi_i=Ax\qquad(x\in H)
    $$
    if and only if there exist a real inner product space $E$ of dimension $n-1$, affinely independent vertices $R_1,\ldots,R_n\in E$, numbers $p_i>0$ with $\sum_i p_i=1$ and $\sum_i p_iR_i=0$, and a linear map $Q:E\to H$ satisfying all of the following.
    
    - The origin lies in the interior of $\operatorname{conv}\{R_1,\ldots,R_n\}$. This simplex is acute orthocentric with orthocentre $0$: $R_i$ is perpendicular to the direction space of the facet opposite $R_i$ for each $i$, and $0<\angle(R_i-R_k,R_j-R_k)<\pi/2$ for every pairwise distinct $i,j,k$.
    - For some $\sigma>0$, its Gram matrix is
    $$
    \langle R_i,R_j\rangle=\sigma\left(\frac{\delta_{ij}}{p_i}-1\right)\quad(1\le i,j\le n),
    $$
    where $\delta_{ij}$ is the Kronecker delta.
    - Writing $Q^*$ for the adjoint, $QQ^*=I_H$, $Q^*$ is an isometry, and $Q^*Q$ equals the orthogonal projection onto $\operatorname{range}(Q^*)$. The prescribed weighted outcomes are recovered by
    $$
    QR_i=\frac{c_i}{p_i}\psi_i\qquad(1\le i\le n).
    $$
    
    Thus the proposed configuration is a labelled acute orthocentric simplex in a larger Euclidean space, with positive barycentric coordinates and a coisometric image.

## Source or original work

    Piotr Bereza, Wojciech Słomczyński and Anna Szymusiak, From minimal informationally complete measurements to orthocentric simplices and back again, arXiv:2608.00809v1 (2026), DOI 10.48550/arXiv.2608.00809. §8.4(i), “Beyond minimality”, printed p. 30 (PDF p. 30). “Which geometric configuration plays the role of the orthocentric simplex for non-minimal s-tight IC measurements?”

## Definitions and assumptions

    Let $H$ be a finite-dimensional real inner product space with $d=\dim H$, and let $S\subseteq H$ be compact and convex with $0\in\operatorname{int} S$. Fix $n>d+1$ labelled outcomes $(\psi_i,c_i)_{i=1}^n$ with
    $$
    \psi_i\in S^\star=\{y\in H:\langle y,x\rangle\geq -1\text{ for all }x\in S\},\quad c_i>0,\quad \sum_{i=1}^n c_i=1,\quad \sum_{i=1}^n c_i\psi_i=0.
    $$
    Assume $\operatorname{span}\{\psi_i:1\le i\le n\}=H$ (informational completeness). The outcomes are indexed by their labels, with no distinctness or nonzero-vector requirement.
