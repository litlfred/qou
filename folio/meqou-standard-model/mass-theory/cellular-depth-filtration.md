*Let $R \neq 0$ be a commutative ring, $q\in R^\times$ and $n \geq 1$, and suppose that $1 + q^2 + \cdots + q^{2(k-1)}$ is a unit of $R$ for $2 \leq k \leq n$. Over a field this says that $H_n(q)$ is [semisimple](#meqou-foundations:prop:hecke-semisimple-criterion). Then $H_n = H_n(R,q)$ is the product of the endomorphism algebras of the seminormal modules $V_\lambda$, $\lambda\vdash n$. Let $e_\lambda\in H_n$ be the element that acts as $1$ on $V_\lambda$ and as $0$ on every other $V_\mu$. The $e_\lambda$ span the centre $Z=Z(H_n)$ freely over $R$ (so $Z$ is free as an $R$-module on $\{e_\lambda\}$). If $0$ and $1$ are the only idempotents of $R$, for example when $R$ is a field, they are the primitive idempotents of $Z$. For a function $\delta$ from partitions of $n$ to $\mathbb N$, the cellular $\delta$-filtration of $Z$ is*
$$
F^\delta_k := \mathrm{span}_R\{e_\lambda : \delta(\lambda)\le k\},\qquad k\in\mathbb N.
$$
*The* GB-depth *of $\lambda$ is*
$$
a(\lambda)=\sum_i\binom{\lambda_i}{2}.
$$
*Write $n(\lambda)=\sum_i(i-1)\lambda_i$, so that $a(\lambda')=n(\lambda)$, where $\lambda'$ is the conjugate partition. Let $\#$ be the Goldman involution $\sigma_i\mapsto-\sigma_i^{-1}$ of $H_n$. Then $\#(e_\lambda)=e_{\lambda'}$, and:*

1. *(Filtration by ideals.) For every $\delta$: $F^\delta_j\subseteq F^\delta_k$ for $j\le k$; $F^\delta_j\cdot F^\delta_k\subseteq F^\delta_{\min(j,k)}$; each $F^\delta_k$ is an ideal of $Z$; and $1\in F^\delta_k$ if and only if $k\ge\max_\lambda\delta(\lambda)$. So if $\delta>0$ somewhere, $F^\delta$ is not a unital algebra filtration.*
2. *(Transport by $\#$.) $\#(F^\delta_k)=F^{\delta\circ t}_k$, where $t(\lambda)=\lambda'$. For the GB-depth this reads $\#(F^a_k)=F^{n}_k$. For $n\ge2$ the GB-depth filtration is not $\#$-stable: $F^a_0=Re_{(1^n)}$ and $\#(F^a_0)=Re_{(n)}$. A depth $\delta$ gives a $\#$-stable filtration if and only if $\delta(\lambda')=\delta(\lambda)$ for all $\lambda$; examples are the symmetrised depth $a(\lambda)+a(\lambda')$ and the max-hook depth $\lambda_1+\lambda'_1-1$.*
3. *(Eigenvectors.) $e_\lambda$ is $\#$-fixed if and only if $\lambda=\lambda'$. In general $e_\lambda+e_{\lambda'}$ is fixed by $\#$ and $e_\lambda-e_{\lambda'}$ is negated. Let $Z^+$ and $Z^-$ be the submodules of $Z$ that $\#$ fixes and negates, $p(n)$ the number of partitions of $n$ and $sc(n)$ the number of self-conjugate ones. $Z^+$ is free of rank $\tfrac12\bigl(p(n)+sc(n)\bigr)$. If $2$ is not a zero divisor in $R$, then $Z^-$ is free of rank $\tfrac12\bigl(p(n)-sc(n)\bigr)$. If $2$ is a unit of $R$, then $Z=Z^+\oplus Z^-$.*
4. *(Conditional parity transfer.) Let $P$ be an $R$-module without $2$-torsion, with an endomorphism $\iota$ and endomorphisms $\pi_d$, $d \in \mathbb N$, and let $\Phi:Z\to P$ be linear. Assume* (H-match) $\Phi\circ\#=\iota\circ\Phi$ *and* (H-parity) $\pi_d\circ\iota=(-1)^d\pi_d$. *Then $\pi_d\Phi(e_\lambda)=0$ for odd $d$ when $\lambda=\lambda'$; $\pi_d\Phi(e_{\lambda'})=(-1)^d\pi_d\Phi(e_\lambda)$ for all $\lambda$; and for odd $d$, $\pi_d\Phi(e_\lambda)\ne0$ if and only if $\pi_d\Phi(e_\lambda)\ne\pi_d\Phi(e_{\lambda'})$.*

The number $a(\lambda)$ is the value of Lusztig's $a$-function \cite{lusztig2003} on the two-sided Kazhdan–Lusztig cell \cite{kazhdan-lusztig1979} of shape $\lambda$, in the labelling where $(n)$ is the index representation. That identification is where the name comes from; the statement uses only the formula.

Item 4 does not depend on the depth filtration at all: it is a statement about the idempotents $e_\lambda$. Neither (H-match) nor (H-parity) is established in the corpus. Item 2 shows that the GB-depth filtration and the transposition $\lambda\mapsto\lambda'$ are not compatible, so the parity picture cannot be phrased as "$\#$ preserves GB-depth".

The statistic $\lambda_1+\lambda'_1-1$ (the maximal hook length of $\lambda$) is referred to here as the max-hook depth, distinguishing it from $a(\lambda)$.
