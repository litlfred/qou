*Let $R$ be a commutative ring, let $d \in R$, and let $E = R[x]/(x^2 - d\,x + 1)$ be the free rank-two quadratic $R$-algebra with basis $(1, x)$, inverse $x^{-1} = d - x$, and bar conjugation $c \colon E \to E$ exchanging $x$ and $x^{-1}$ ($c(v_0 + v_1 x) = (v_0 + d\,v_1) - v_1 x$; for $d = q + q^{-1}$ the roots are $q$ and $q^{-1}$). Define the diagonal Cartan operator $N(v) = (x - x^{-1})\,v$ and, for each $e = e_0 + e_1 x \in E$, the conjugate-linear shift operator $W_e(v) = e\,c(v)$ ([two-strand adjoint triplet vertex](#prop:adjoint-triplet-two-strand-vertex)). Then:*

1. ***Bar exchange.*** *For every $v \in E$, $c(x\,v) = x^{-1} c(v)$ and $c(N(v)) = -N(c(v))$.*
2. ***Adjoint triplet Lie closure.*** *The $R$-span of $N$ and $\{W_e : e \in E\}$ in $\mathrm{End}_R(E)$ is closed under commutators: for all $e = e_0 + e_1 x$ and $f = f_0 + f_1 x$ in $E$,*
   $$
     [N, W_e] \;=\; W_{2(x - x^{-1}) e},
     \qquad
     [W_e, W_f] \;=\; (e_1 f_0 - e_0 f_1)\,N.
   $$
3. ***Scalar commutant.*** *In $\mathrm{End}_R(E)$, $c = W_1$ and $N(v) = 2 x\,v - d\,v$. If $2$ is a regular element (non-zero-divisor) in $R$, every $R$-linear endomorphism of $E$ commuting with multiplication by $x$ and with $c$ is scalar multiplication by an element of $R$, and likewise every $R$-linear endomorphism commuting with all $W_e$ ($e \in E$) is scalar multiplication by an element of $R$.*
