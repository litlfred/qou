> *General Volume 0 foundation:* Springer's theorem for $\mathrm{GL}_n$ from flag point counts over any commutative ring with $n!$ invertible is proved in Volume 0 ([Springer's theorem from point counts](#meqou-foundations:thm:gln-springer-point-count-correspondence)).

Let $k$ be a field and $C$ a non-zero commutative ring in which $n!$ is invertible. For each unipotent $x\in GL_n(k)$ let $H_x$ be a representation of $S_n$ on a non-zero free $C$-module of finite rank, and let $d_x\ge0$ be an integer. Suppose:

1. the number of complete flags fixed by a nilpotent of the type of $x$ over $\mathbb{F}_q$ is $\operatorname{rank}H_x\cdot q^{d_x}+O(q^{d_x-1})$, for the finite fields of the characteristic of $k$ (of any characteristic if that is $0$), leaving out one prime $\ell$ different from the characteristic of $k$;
2. for each partition $\nu$ of $n$ with $n(\nu)\ge d_x$ and each Young subgroup $S_f$ whose orbits have the column lengths of $\nu$, the module of $v\in H_x$ with $\pi v=\mathrm{sgn}(\pi)v$ for all $\pi\in S_f$ is free, and its rank is the number of flags $k^n=U_0\supseteq U_1\supseteq\cdots$ with $\dim U_j/U_{j+1}=\nu'_j$ and $(x-1)U_j\subseteq U_{j+1}$.

Then, for $x$ of Jordan type $\mu$, $d_x=n(\mu)$ and $H_x$ is the Specht module $S^\mu$ over $C$. So $H_x\cong H_y$ exactly when $x$ and $y$ are conjugate, and every $S^\mu$ occurs.

If $C$ is a field of characteristic $0$, this is Springer's theorem: every $H_x$ is irreducible, and every irreducible representation of $S_n$ over $C$ occurs (`springer_of_topCounts`).
