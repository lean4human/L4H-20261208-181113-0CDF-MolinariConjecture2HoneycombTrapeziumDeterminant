# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Molinari’s Conjecture 2 on the determinant of a honeycomb trapezium

## Original statement

    Let $H_{k,n}(\mathbf{x},\mathbf{y})$ be the Hückel matrix of the honeycomb trapezium with $2k+1,2k+3,\ldots,2n+1$ sites in its successive rows. Its size is $(n+1)^2-k^2$. For $0\le a,b\le n-k$, let $M_{k,n}$ be the reduced Pascal matrix of size $n+1-k$ given by
    
    $$
    (M_{k,n})_{ab}=\begin{cases}
    x_{n-a}+y_{n-a} & a=b,\\
    (-1)^{b-a}\binom{n-a}{b-a} y_{n-a} & a<b,\\
    \binom{n-b}{a-b} x_{n-b} & a>b.
    \end{cases}
    $$
    
    Prove that $\det H_{k,n}(\mathbf{x},\mathbf{y})=\det M_{k,n}$ for all sizes and all boundary weights.

## Source or original work

    Luca Guido Molinari, “Graphene nanocones and Pascal matrices”, arXiv:2206.14428v2, 21 August 2022. arXiv:2206.14428v2, §5, p. 9, Conjecture 2 and its displayed matrix. The block definitions are in §3, p. 4.

## Definitions and assumptions

    Take integers $0\le k\le n$. Each source row $m\in\{k,\ldots,n\}$ has sites $s=0,\ldots,2m$ and independent boundary weights $x_m,y_m$. Use the source row order $k,\ldots,n$ for $H_{k,n}$, and the reverse order $n,\ldots,k$ for $M_{k,n}$.
    
    For $m>0$, the diagonal block $T_m$ has entries $1$ between consecutive sites in both directions, $y_m$ at $(0,2m)$ and $x_m$ at $(2m,0)$. Its other entries are zero. When row $0$ is present, $T_0=[x_0+y_0]$. For successive rows $m-1,m$, the block $R_m$ below the diagonal is $1$ at $(2j+1,2j)$ for $0\le j<m$ and zero elsewhere. The block above the diagonal is $R_m^{\mathsf T}$. Blocks between nonconsecutive rows are zero. Equivalently, delete the first $k^2$ rows and columns of the full triangle matrix $H_{0,n}$.
    
    The Lean target states the polynomial identity over any commutative ring, with binomial coefficients interpreted in that ring and the two weight families chosen independently.
