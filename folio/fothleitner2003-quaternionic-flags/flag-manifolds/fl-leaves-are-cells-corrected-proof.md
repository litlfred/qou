The orbits of $\mathcal{U}$ are the cells, so the tangent space of the cell at $x=\mathcal{B}g$ is spanned by the vectors $X\cdot x$ with $X\in\mathfrak{u}$, and the image of $\aleph^+$ lies in it. For the converse, let $\xi$ be a covector at $x$ that vanishes on the image. We show that $\xi$ vanishes on the tangent space of the cell. The idea is to test $\aleph^+$ on $\xi$ and three well-chosen covectors, and to add up the resulting equations until they become a sum of squares.

**Coordinates.** Write $g=MP_wV$ with $M$ and $V$ upper triangular. The tangent space at $x$ is $\mathfrak{gl}_n(\mathbb{H})/\mathfrak{b}$, and moving by $P_w^{-1}M^{-1}$ gives covectors a simple form: a covector is a family of quaternions $c_{pq}$, one for each pair with $w(q)<w(p)$. On the root space $\mathbb{H}e_{pq}$ of $b=(p,q)$, $p<q$, the covector $\xi$ is $h\mapsto\mathrm{Re}(T_bh)$ with

$$T_{pq}=\sum_{p',q'}y_{qq'}\,c_{p'q'}\,u_{p'p},\qquad u=V,\quad y=V^{-1}.$$

**The relations.** Contract $\aleph^+$ with $\xi$ and three more covectors, supported at the places $(r,q')$, $(r,s)$ and $(p',s)$. Here $w(s)<w(r)$, $w(q')<w(r)$ and $w(s)<w(p')$, so that all three places are allowed. The place $(p',q')$ itself need not be. Summing over the quaternion units at the three places gives, for every $d\in\mathbb{H}$,

$$\sum_{b=(p,q)}t_b\,|u_{rp}|^2\,|y_{qs}|^2\,\bigl\langle T_b,\;y_{qq'}\,d\,u_{p'p}\bigr\rangle=0.$$

**Claim.** If $w(s)<w(r)$, then $T_b=0$ for every $b=(p,q)$ with $u_{rp}\ne0$ and $y_{qs}\ne0$. The proof is by induction, starting with the largest $w(r)$ and the smallest $w(s)$. Put $d=c_{p'q'}$ in the relation and sum over all allowed $(p',q')$. Consider a $b$ with $T_b\ne0$ and nonzero weight. A pair $(p',q')$ with $c_{p'q'}\ne0$ that is not allowed has $w(q')<w(p')\le w(s)$ or $w(r)\le w(q')<w(p')$. In the first case the claim for $(r,q')$ shows $y_{qq'}=0$, in the second the claim for $(p',s)$ shows $u_{p'p}=0$. So the missing terms are zero, the sum of the $y_{qq'}c_{p'q'}u_{p'p}$ is $T_b$, and we get

$$\sum_b t_b\,|u_{rp}|^2\,|y_{qs}|^2\,|T_b|^2=0.$$

The weights $t_b$ are positive, so all terms are nonnegative and each is zero. This proves the claim.

**Conclusion.** If some $T_b$ were not zero, some term $y_{qs}c_{rs}u_{rp}$ of it would not be zero. Then $w(s)<w(r)$, and the claim gives $T_b=0$, a contradiction. So $\xi$ vanishes on every $X\cdot x$ with $X\in\mathfrak{u}$. The dimension of the cell is $4\,\mathrm{len}(w)$, which is the rank.

**Leaves.** The cell of $w$ is the orbit of $\mathcal{B}P_w$ under $\mathcal{U}$, and $\mathcal{U}$ is an affine space, so the cell is connected. It is an integral manifold of the image, by what we have just shown.

Now let $S\subseteq F_n$ be connected with $\aleph^+$ of constant rank on it. For $g=MP_wV$ look at the corner of $g$ with the rows $\ge a$ and the columns $<c$. Upper triangular factors do not change its rank, so the rank is $N_w(a,c)=\#\{q<c:\,w(q)\ge a\}$. The rank of a corner can only go up in a small neighbourhood. So near a point of the cell of $w$ we meet only cells of $u$ with $N_u\ge N_w$. The lengths of two such permutations can be compared through the number $m$ of pairs $p<q$ with $w(q)<u(p)$. Counted by $q$, it is $m=\sum_qN_u(w(q)+1,q)\ge\sum_qN_w(w(q)+1,q)=\mathrm{len}(w)$. Counted by $p$, it is $m=\sum_p\bigl(u(p)-p-1+N_w(u(p),p+1)\bigr)\le\sum_p\bigl(u(p)-p-1+N_u(u(p),p+1)\bigr)=\mathrm{len}(u)$. So $\mathrm{len}(w)\le\mathrm{len}(u)$. If the lengths are equal, then $N_w(u(p),p+1)=N_u(u(p),p+1)$ for all $p$. At the first $p$ with $u(p)\ne w(p)$ this says $w(p)>u(p)$, while $N_u(w(p),p+1)\ge N_w(w(p),p+1)$ says $u(p)>w(p)$. So $u=w$.

On $S$ the length is constant, because the rank is $4\,\mathrm{len}$. Hence each cell meets $S$ in a relatively open set. These sets are disjoint and cover $S$, and $S$ is connected, so $S$ lies in one cell. A connected integral manifold of the image has constant rank, namely its dimension. So it lies in one cell, and the cells are the maximal ones. $\square$

Constant rank cannot be left out: in $F_2=\mathbb{HP}^1$ take the coordinate $h\in\mathbb{H}$ in which the point cell is $h=0$. The curve $h=t^2$ has its velocity in the image of $\aleph^+$ at every time, and it passes through both cells.

In Lean, for every $n$, every point and all positive weights: `FothLeitner2003.BruhatField.leaves_are_cells`. Its parts are `contrSpan_alephU` (the image is the tangent space of the $\mathcal{U}$-orbit; the claim is `core`, the summation over units is `sum_units`), `rank_alephU` (the rank), `cell_eq_range` (the cell is the orbit), `isConnected_cell`, `eq_of_corner_le` (the comparison of permutations) and `subset_cell`. `alephU_mul` shows that the field is well defined on $F_n$. The algebra needs only an ordered commutative ring in place of $\mathbb{R}$: at every point with a Bruhat normal form the rank is $4\,\mathrm{len}(w)$ (`rank_alephU`), and the image contains a nonzero multiple of each tangent vector of the cell (`exists_smul_mem_contrSpan_alephU`).
