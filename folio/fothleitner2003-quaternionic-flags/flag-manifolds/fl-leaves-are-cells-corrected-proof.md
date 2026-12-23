The orbits of $\mathcal{U}$ are the cells, so the tangent space of the cell at $x=\mathcal{B}g$ is spanned by the vectors $X\cdot x$ with $X\in\mathfrak{u}$, and the image of $\aleph^+$ lies in it. For the converse, let $\xi$ be a covector at $x$ that vanishes on the image. We show that $\xi$ vanishes on the tangent space of the cell. The idea is to test $\aleph^+$ on $\xi$ and three well-chosen covectors, and to add up the resulting equations until they become a sum of squares.

**Coordinates.** Write $g=MP_wV$ with $M$ and $V$ upper triangular. The tangent space at $x$ is $\mathfrak{gl}_n(\mathbb{H})/\mathfrak{b}$, and moving by $P_w^{-1}M^{-1}$ gives covectors a simple form: a covector is a family of quaternions $c_{pq}$, one for each pair with $w(q)<w(p)$. On the root space $\mathbb{H}e_{pq}$ of $b=(p,q)$, $p<q$, the covector $\xi$ is $h\mapsto\mathrm{Re}(T_bh)$ with

$$T_{pq}=\sum_{p',q'}y_{qq'}\,c_{p'q'}\,u_{p'p},\qquad u=V,\quad y=V^{-1}.$$

**The relations.** Contract $\aleph^+$ with $\xi$ and three more covectors, supported at the places $(r,q')$, $(r,s)$ and $(p',s)$. Here $w(s)<w(r)$, $w(q')<w(r)$ and $w(s)<w(p')$, so that all three places are allowed. The place $(p',q')$ itself need not be. Summing over the quaternion units at the three places gives, for every $d\in\mathbb{H}$,

$$\sum_{b=(p,q)}t_b\,|u_{rp}|^2\,|y_{qs}|^2\,\bigl\langle T_b,\;y_{qq'}\,d\,u_{p'p}\bigr\rangle=0.$$

**Claim.** If $w(s)<w(r)$, then $T_b=0$ for every $b=(p,q)$ with $u_{rp}\ne0$ and $y_{qs}\ne0$. The proof is by induction, starting with the largest $w(r)$ and the smallest $w(s)$. Put $d=c_{p'q'}$ in the relation and sum over all allowed $(p',q')$. Consider a $b$ with $T_b\ne0$ and nonzero weight. A pair $(p',q')$ with $c_{p'q'}\ne0$ that is not allowed has $w(q')<w(p')\le w(s)$ or $w(r)\le w(q')<w(p')$. In the first case the claim for $(r,q')$ shows $y_{qq'}=0$, in the second the claim for $(p',s)$ shows $u_{p'p}=0$. So the missing terms are zero, the sum of the $y_{qq'}c_{p'q'}u_{p'p}$ is $T_b$, and we get

$$\sum_b t_b\,|u_{rp}|^2\,|y_{qs}|^2\,|T_b|^2=0.$$

The weights $t_b$ are positive, so all terms are nonnegative and each is zero. This proves the claim.

**Conclusion.** If some $T_b$ were not zero, some term $y_{qs}c_{rs}u_{rp}$ of it would not be zero. Then $w(s)<w(r)$, and the claim gives $T_b=0$, a contradiction. So $\xi$ vanishes on every $X\cdot x$ with $X\in\mathfrak{u}$. The dimension of the cell is $4\,\mathrm{len}(w)$, which is the rank. The image of $\aleph^+$ is therefore the distribution spanned by the infinitesimal action of $\mathcal{U}$, whose maximal connected integral manifolds are the orbits of the connected group $\mathcal{U}$, the cells. $\square$

In Lean, for every $n$, every point and all positive weights: `FothLeitner2003.BruhatField.contrSpan_alephU` (the image is the tangent space of the $\mathcal{U}$-orbit; the claim is `core`, the summation over units is `sum_units`), `rank_alephU` (the rank) and `alephU_mul` (the field is well defined on $F_n$). That the orbits are the cells is the Bruhat decomposition, `FothLeitner2003.bruhat_exists`. The last sentence, on leaves, is not written in Lean as a statement about manifolds.
