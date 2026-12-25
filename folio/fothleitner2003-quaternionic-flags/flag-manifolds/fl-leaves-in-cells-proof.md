(cf. \cite{lu1999}, \cite{soibelman1991}.) Immediately follows from the discussion above. $\square$

> **Status (this edition, 2026-12-25).**
> - The first claim is proved for $n=3$: no tetraplectic leaf of positive dimension meets a lower Bruhat cell.
> - For every $n$, no leaf passes through $\Sigma P_w\Sigma$ when $0<\mathrm{len}\,w<\mathrm{len}\,w_0$.
> - The last claim holds for every $n$. Left translation by $\sigma\in\Sigma$ carries $\kappa$ to itself, because $\mathrm{Ad}_\sigma\Lambda=\Lambda$ (erratum E5.4), so it carries leaves to leaves (proof of the last claim below).
> - The factorisation $F_w$ is vacuous for $n\ge3$: no leaf passes through $P_\tau$ for an adjacent transposition $\tau$.
> - For the corrected field $\aleph^+$ of the [corrected Theorem 5.7](#thm:fl-leaves-are-cells-corrected), the product map of the length-$1$ cells onto the cell of $w$ is a diffeomorphism of leaves. It is not a tetraplectomorphism for any positive weights.
> - The first claim is false for $n=4$ (proposed erratum E5.6 below): a leaf of dimension $36$ meets both the top cell and a cell of length $5$. For $n\ge5$ it is still open at the points of the lower cells off $\Sigma P_w\Sigma$.

**No leaf through $\Sigma P_w\Sigma$ (this edition, every $n$).** Translate from the right, so that $\kappa(g)=\mathrm{Ad}_g\Lambda-\Lambda$. Write $\Lambda=\sum_{p<q}\omega_{pq}$, with $\omega_{pq}$ the volume element of $V_{pq}$ (as in erratum E5.2). The permutation $P_w$ permutes the $V_{pq}$, and it reverses the orientation exactly on a set $I$ of pairs with $|I|=\mathrm{len}\,w$. So $\omega_0=\kappa(P_w)=-2\sum_{J\in I}\omega_J$, and its image is $S_0=\bigoplus_{J\in I}V_J$, of dimension $r=4\,\mathrm{len}\,w$.
- Near $\omega_0$ the $4$-vectors whose image has dimension $r$ form a submanifold, since the image moves continuously where its dimension is constant. Its tangent space at $\omega_0$ lies in $\bigwedge^3S_0\wedge\mathfrak{sp}_n$.
- A leaf through $P_w$ has dimension $r$, lies in that rank locus, and has tangent space $S_0$. So $\mathrm{ad}_X(\mathrm{Ad}_{P_w}\Lambda)\in\bigwedge^3S_0\wedge\mathfrak{sp}_n$ for every $X\in S_0$.
- Since $0<|I|<\binom n2$, there are pairs $J\in I$ and $K\notin I$ that share exactly one index. (Take any $J\in I$ and $K\notin I$. If they are disjoint, the pair joining an index of $J$ to an index of $K$ works with one of them.)
- Let $X\in V_J$ be nonzero. Only the term $\pm\omega_K$ of $\mathrm{Ad}_{P_w}\Lambda$ has three legs in $V_K$. So the component of $\mathrm{ad}_X(\mathrm{Ad}_{P_w}\Lambda)$ in $\bigwedge^3V_K\otimes V_{J\triangle K}$ is the map $[X,\cdot\,]\colon V_K\to V_{J\triangle K}$, which is not zero.
- That component has at most one leg in $S_0$, so it is not in $\bigwedge^3S_0\wedge\mathfrak{sp}_n$. This contradiction shows that no leaf passes through $P_w$. By $\Sigma$-invariance, none passes through $\Sigma P_w\Sigma$ either.

**The first claim for $n=3$ (this edition).**

*Step 1: reduction to rotations.* The cell of $s_a$ is $\Sigma\{R^{a}_\theta:0<\theta\le\pi/2\}\Sigma$, where $R^a_\theta$ is the real rotation in rows $a,a+1$. This follows from the decomposition $\mathrm{Sp}(2)=\Sigma_2\{R_\theta\}\Sigma_2$. By the Iwasawa decomposition, the cell of $s_as_b$ is the product of the two cells. In $\Sigma R^1_\theta\Sigma R^2_\phi\Sigma$ the middle factor moves to the outside, because $\mathrm{diag}(a,b,c)=\mathrm{diag}(a,a,c)\,\mathrm{diag}(1,1,v^{-1})\,\mathrm{diag}(1,v,v)$ with $v=a^{-1}b$. The rank of $\kappa$ is invariant under $\Sigma$ on both sides.

*Step 2: the rank at a real point.* For $O\in\mathrm{SO}(3)$ split $\mathfrak{sp}_3=\mathfrak{so}_3\oplus\mathrm{Sym}^2\mathbb{R}^3\otimes\mathrm{Im}\,\mathbb{H}$. The identity part of $\mathrm{Sym}^2$ drops out; put $V=\mathrm{Sym}^2_0\mathbb{R}^3$. The volume element of $S\otimes\mathrm{Im}\,\mathbb{H}$ is the cube $S^3\in\mathrm{Sym}^3V\otimes\bigwedge^3\mathrm{Im}\,\mathbb{H}$ (Cauchy decomposition). The image of $\kappa(O)$ is invariant under $\mathrm{Sp}(1)$ acting on $\mathrm{Im}\,\mathbb{H}$, so it has the form (its $\mathfrak{so}_3$ part) $\oplus\,U\otimes\mathrm{Im}\,\mathbb{H}$. Hence
$$\operatorname{rank}\kappa(O)=\dim\operatorname{span}\{F_1,F_2,F_3\}+3\dim U,\qquad F_k=\sum_r[OE_rO^{\mathsf T}]_k\,(OS_rO^{\mathsf T})^3-S_k^3,$$
where $E_r,S_r$ are the antisymmetric and symmetric unit matrices of the pair $r$, and $U$ is the space of essential variables of the cubics $F_k$.

*Step 3: exact ranks.* Put $t=\tan\theta/2$ and $u=\tan\phi/2$ in $(0,1]$; all entries are then rational.
- On a cell of length $1$, $\det(CC^{\mathsf T})$ is a positive multiple of $t^6(1-t^2)^4p_{20}(t)$, and the fourth Gram invariant of the essential variables is a positive multiple of $t^8(1-t^2)^8p_8(t)$. Sturm's theorem shows that $p_{20}$ and $p_8$ have no root in $(0,1]$. So the rank is $3+3\cdot4=15$ for $0<t<1$, and $4$ at $t=1$, which is $P_w$.
- On a cell of length $2$, in both orders of the factors, the gcd of the $3\times3$ minors of the coefficient matrix and the gcd of the $5\times5$ minors of the essential-variable matrix have no zero in $(0,1)^2$. So the rank there is $18$. On each edge, where one parameter is $1$, the rank is $15$. At the corner, $P_w$, it is $8$.

A leaf has dimension $4l$, equal to the rank. So in a lower cell a leaf could only pass through $\Sigma P_w\Sigma$, and by the step above none does. On the identity cell $\Sigma$, $\kappa=0$ and the leaves are points. $\square$

**$F_w$ for the corrected field (this edition).** Identify the cell of $\tau$ with $\mathbb{H}$ through $h\mapsto\mathcal{B}P_\tau x_\tau(h)$, and put $F_w(\ldots,\mathcal{B}P_{\tau_i}x(h_i),\ldots)=\mathcal{B}P_{\tau_1}x(h_1)\cdots P_{\tau_m}x(h_m)$. Moving the root groups past the permutation matrices gives the normal form $\mathcal{B}P_w\prod x_\beta(h_i)$, so $F_w$ is a diffeomorphism onto the cell of $w$.

Take $n=3$, $w=s_1s_2$ and $h_1=h_2=1$, and compare $F_{w*}(\aleph^+_{\tau_1}+\aleph^+_{\tau_2})$ with $\aleph^+$ in the Plücker coordinates of the tangent space. They differ in exactly one coordinate, by $-t_{13}$. For $s_2s_1$ the same happens. For $s_1s_2s_1$ the defect equations, which are linear in the weights, have only the solution $0$. So no positive weights make $F_w$ a tetraplectomorphism.

The computations are exact over $\mathbb{Q}$ and are not in Lean.

> **Proposed erratum E5.6** *(2026-12-25, for the author to settle)*. The first claim of Proposition 5.6 fails for $n=4$. Let $w\in S_4$ be the permutation whose matrix $P_w$ has its entries at $(1,4),(2,3),(3,1),(4,2)$. It has length $5$. Put
> $$g=R^{1}_{1}D_1\,R^{2}_{2}D_2\,R^{3}_{3}D_3\,R^{1}_{4}D_4\,R^{2}_{5},$$
> where $R^{a}_{k}$ is the real rotation in rows $a,a+1$ with $(\cos,\sin)$ equal to $(\tfrac35,\tfrac45)$, $(\tfrac5{13},\tfrac{12}{13})$, $(\tfrac8{17},\tfrac{15}{17})$, $(\tfrac7{25},\tfrac{24}{25})$, $(\tfrac{20}{29},\tfrac{21}{29})$ for $k=1,\dots,5$. Here $D_k=\mathrm{diag}(u_k,u_{k+1},u_{k+2},u_{k+3})$, with indices mod $4$, and $u_1=\tfrac15(1+2i+2j+4k)$, $u_2=\tfrac15(3+4i)$, $u_3=\tfrac15(3i+4k)$, $u_4=\tfrac15(4+2i+2j+k)$.
> - $g\in\mathrm{Sp}(4)$ has rational quaternion entries, and its lower-left corners have the ranks of those of $P_w$. So $g$ lies in the cell of $w$.
> - An exact computation over $\mathbb{Q}$ gives $\operatorname{rank}\kappa(g)=36=\dim\mathrm{Sp}(4)$.
> - The rank of $\kappa$ is lower semicontinuous and at most $36$. So $U=\{\operatorname{rank}\kappa=36\}$ is open and contains $g$. Let $L$ be the connected component of $U$ through $g$.
> - $L$ is a submanifold of dimension $36=4\cdot9$, on which $\kappa$ comes from $\bigwedge^4TL$ and is non-degenerate. A connected submanifold that contains $L$ and has these two properties has dimension $36$ at the points of $L$. So it is open, lies in $U$, and equals $L$. Condition 4 of [Definition 3.7](#def:fl-tetraplectic-leaf) is about $\mathrm{Sp}(4)$, not about $L$. So $L$ is a tetraplectic leaf.
> - $L$ is open and contains $g$, and the top cell is open and dense. So $L$ meets both the cell of $w$ and the top cell, and it lies in no single $\mathcal{Z}_w$.
>
> An open leaf needs $4\mid\dim\mathrm{Sp}(n)=n(2n+1)$, that is $4\mid n$. So this argument does not apply to $n=5,6,7$, where the first claim stays open. The computation is exact over $\mathbb{Q}$ and is not in Lean.

> **Erratum E5.5** *(settled by the author, 2026-12-22)*. The tetraplectic leaves do not fill $\mathrm{Sp}(n)$ for any $n\ge2$. Let $A$ be a real rotation by $\theta\notin\tfrac{\pi}{2}\mathbb{Z}$ in $\mathrm{Sp}(2)$. At the point $f_{1,2}(A)$ (for $n=2$ this is $A$) the field $\kappa$ has rank $7+8(n-2)$. This is odd, so no tetraplectic leaf passes through the point.

**Check (this edition, erratum E5.5).** By [Definition 3.7](#def:fl-tetraplectic-leaf) a leaf $L$ has dimension $4l$, and its tangent space at a point is the image of $\kappa^\sharp\colon\bigwedge^3T^*\to T$ there. So the rank of $\kappa$ at a point of a leaf is divisible by $4$. Translate from the right to the identity, so that $\kappa(g)$ becomes $\mathrm{Ad}_g\Lambda-\Lambda$.

*The case $n=2$.* Put $H_x=\mathrm{diag}(x,-x)$ for $x\in\{i,j,k\}$. The map $\mathrm{Ad}_A$ fixes $E$ and sends $S_x$ to $T_x=\cos2\theta\,S_x\pm\sin2\theta\,H_x$. So $\kappa(A)$ becomes
$$
E\wedge\bigl(T_i\wedge T_j\wedge T_k-S_i\wedge S_j\wedge S_k\bigr).
$$
For $\sin2\theta\ne0$ the seven vectors $E,T_i,T_j,T_k,S_i,S_j,S_k$ are linearly independent. Contracting with the dual vectors of $T_i,T_j,T_k$ gives $\pm E$. Contracting with the dual vector of $E$ and those of two of the $T_x$ gives $\pm$ the third, and likewise for the $S_x$. So the image of $\kappa^\sharp$ has dimension $7$.

*The case $n\ge3$.* Let $V_{pq}\subset\mathfrak{sp}_n$ be the matrices with entry $u\in\mathbb{H}$ at $(p,q)$, $-\bar u$ at $(q,p)$ and $0$ elsewhere, and let $\omega_{pq}$ be its volume element, so that $\Lambda=\sum_{p<q}\omega_{pq}$. Put $g=f_{1,2}(A)$. The map $\mathrm{Ad}_g$ preserves the image $D$ of $\mathfrak{sp}_2$ under $f_{1,2}$ and each $W_r=V_{1r}\oplus V_{2r}$ with $r\ge3$, and it is the identity on the other $V_{pq}$. These subspaces are independent, so $\kappa(g)$ is a sum of one $4$-vector on $D$ and one on each $W_r$, and its image is the direct sum of their images.

- The $4$-vector on $D$ is that of the case $n=2$, and its image has dimension $7$.
- The $4$-vector on $W_r$ is $\mathrm{Ad}_g(\omega_{1r}+\omega_{2r})-(\omega_{1r}+\omega_{2r})$, the same for every $r$. For $n=3$ the image of $\aleph^\sharp$ is all of $V_{12}\oplus W_3$ by [erratum E5.3](#rem:erratum-e5-3-lean), so the image of this $4$-vector is all of $W_r$, of dimension $8$.

So the rank of $\kappa$ at $g$ is $7+8(n-2)$. $\square$

**Consequence for Theorem 5.7.** Modulo $\mathfrak{s}$ the $4$-vector on $D$ becomes a multiple of $\omega_{12}$, which is not zero by erratum E5.3. So the rank of $\aleph$ at $\Sigma g$ is $4+8(n-2)$. The point $\Sigma g$ lies in the Bruhat cell of $(1\,2)$, which has dimension $4$. Hence Theorem 5.7 fails for every $n\ge3$.

**Proof of the last claim (this edition).** Let $\sigma\in\Sigma$ and write $l_g$ and $r_g$ for left and right translation by $g$, so that $\kappa(g)=(l_g)_*\Lambda-(r_g)_*\Lambda$ (the other reading of the source's left and right conventions changes only the sign of $\kappa$, which does not affect the argument). Left and right translations commute, and $(l_\sigma)_*\Lambda=(r_\sigma)_*\mathrm{Ad}_\sigma\Lambda$ at the identity. The proof of the [Bruhat quatrisson structure on the flag](#prop:fl-bruhat-quatrisson-flag) shows $\mathrm{Ad}_\sigma\Lambda=\Lambda$, because $\mathrm{Ad}_\sigma$ acts on each block $V_{pq}$ by $u\mapsto\sigma_pu\bar\sigma_q$, which has determinant $1$. Hence, for every $g$,
$$
(l_\sigma)_*\kappa(g)=(l_{\sigma g})_*\Lambda-(r_g)_*(l_\sigma)_*\Lambda=(l_{\sigma g})_*\Lambda-(r_g)_*(r_\sigma)_*\Lambda=(l_{\sigma g})_*\Lambda-(r_{\sigma g})_*\Lambda=\kappa(\sigma g).
$$
So $l_\sigma$ is a diffeomorphism of $\mathrm{Sp}(n)$ that carries $\kappa$ to $\kappa$. Conditions 1 to 3 of [Definition 3.7](#def:fl-tetraplectic-leaf) are statements about $\kappa$ along a submanifold and about inclusions of such submanifolds, and condition 4 does not involve the submanifold. All of them are preserved by a diffeomorphism that carries $\kappa$ to itself, and so is the inverse $l_{\sigma^{-1}}$. Hence $L\mapsto\sigma L$ is a bijection from the tetraplectic leaves through $P_w$ onto the tetraplectic leaves through $\sigma P_w$. In particular, if $L_w$ is a tetraplectic leaf containing $P_w$, then $\sigma L_w$ is a tetraplectic leaf containing $\sigma P_w$, and it is the only one exactly when $L_w$ is the only leaf through $P_w$. $\square$

The argument uses only $\mathrm{Ad}_\sigma\Lambda=\Lambda$, which holds for every $n$ ([erratum E5.4, formalised](#rem:erratum-e5-4-lean)). It does not use [Lemma 5.5](#lem:fl-embeddings-respect), and it does not show that any leaf exists through $P_w$.

