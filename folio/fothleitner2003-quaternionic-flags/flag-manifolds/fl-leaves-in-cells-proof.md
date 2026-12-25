(cf. \cite{lu1999}, \cite{soibelman1991}.) Immediately follows from the discussion above. $\square$

> **Status (this edition).** Still a sketch. The factorisation $F_w$ being a tetraplectomorphism rests on [Lemma 5.5](#lem:fl-embeddings-respect), which is false for $n\ge3$ (erratum E5.2). The first claim (every leaf lies in a single $\mathcal{Z}_w$) needs a separate argument, which is not yet written. The last claim ($\Sigma$-translates of leaves) is proved below for every $n$, as a bijection between the leaves through $P_w$ and those through $\sigma P_w$. The leaves do not fill $\mathrm{Sp}(n)$ (erratum E5.5 below).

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

