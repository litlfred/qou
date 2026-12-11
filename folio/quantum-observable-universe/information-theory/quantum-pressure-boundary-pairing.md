Let $R$ be a commutative ring containing $q^{-1}$, let $V$ be a finite set with symmetric conductances $\kappa \colon V \times V \to R$, and call some edges *vertical*: they run along the Reeb direction $\xi$, the others are *horizontal*. Let the charges take values in an $R$-algebra $A$ with an $R$-bilinear pairing $\langle\,\cdot\,,\,\cdot\,\rangle_A$, for instance the [Frobenius pairing](#def:frobenius-pairing) $\langle a, b\rangle_A = \int_A ab$. For $K \colon V \to A$ write $(dK)(x,y) = K_y - K_x$, let $\pi_V$ keep the vertical edges, and put
$$
  d_q K = q^{-1}\, dK + (1 - q^{-1})\, \pi_V\, dK ,
$$
the [$q$-deformed exterior derivative](#def:categorical-q-ext-deriv) on $0$-cochains. For $U \subseteq V$ the **boundary pairing** is the sum over the edges leaving $U$,
$$
  \oint_{\partial U} \langle d_q K, d_q K' \rangle_A \;=\; \sum_{x \in U}\,\sum_{y \notin U} \kappa_{xy}\, \bigl\langle (d_qK)(x,y),\, (d_qK')(x,y) \bigr\rangle_A ,
$$
and the *flux* out of $U$ is $\Phi_U(K) = \sum_{x \in U} \sum_{y \notin U} \kappa_{xy} \langle K_x, K_x - K_y\rangle_A$, the discrete $\oint_{\partial U} \langle K, \partial_n K\rangle_A$. Let $L = -\Delta + m^2$, $(LK)_x = m^2 K_x + \sum_y \kappa_{xy}(K_x - K_y)$, and $E_U(K) = \sum_{x, y \in U} \kappa_{xy} \langle dK, dK\rangle_A$, summed over ordered pairs.

**Proposition.** Over any commutative ring $R$:

*(a)* $d_q K = w_q\, dK$, with $w_q = 1$ on vertical and $q^{-1}$ on horizontal edges. So the boundary pairing is the classical one of the network $\kappa^{q} = w_q^2\,\kappa$, whose horizontal conductances are scaled by $q^{-2}$, and at $q = 1$ it is the classical one.

*(b)* $\sum_{x \in U, y \notin U} \kappa_{xy} \langle dK, dK\rangle_A = \Phi_U(K) + \Phi_{V \setminus U}(K)$: the edge pairing on $\partial U$ is the flux out of $U$ plus the flux out of its complement.

*(c)* (Green, doubled) $\;2\sum_{x\in U} \langle K_x, (LK)_x\rangle_A = 2m^2 \sum_{x \in U}\langle K_x, K_x\rangle_A + E_U(K) + 2\,\Phi_U(K)$.

*(d)* Split $V$ into terminals $S$ and interior $I$, so that $L$ has corner blocks $L_{SS}, L_{SI}, L_{IS}, L_{II}$, and let $M$ be a left inverse of the interior block $L_{II}$. If $LK = J$ on $I$, then on $S$
$$
  (LK)_S = \Lambda\, K_S + L_{SI}\, M\, J_I, \qquad \Lambda = L_{SS} - L_{SI}\, M\, L_{IS},
$$
where $\Lambda$ is the [Kron reduction](#prop:kron-reduction) of $L$ onto $S$, its Dirichlet-to-Neumann map. This is an identity among the corner blocks and columns as elements of one ring (the operator ring of $V$ cut by the two complementary idempotents), so it holds in any ring. When $J_I = 0$, the doubled energy of $K$ is twice the Dirichlet-to-Neumann form of its boundary values:
$$
  2m^2\sum_{x}\langle K_x, K_x\rangle_A + E_V(K) \;=\; 2\,\sum_{s\in S} \langle K_s, (\Lambda K_S)_s\rangle_A .
$$

*(e)* Take scalar charges ($A = R$, $\langle a, b\rangle = ab$), no shunt, and let $K$ be harmonic off $S$. If $K_s Q_s = -(\Delta K)_s$ at every terminal, so that $Q_s$ is the [discrete quantum pressure](#prop:discrete-quantum-pressure) when $K_s$ is a unit, then
$$
  E_V(K) = 2 \sum_{s \in S} K_s^2\, Q_s .
$$

*(f)* Let $A$ be any ring, let edge transports $T_{xy} \in A$ act on $A$-valued $K$ by $(d_T K)(x,y) = T_{xy} K_y - K_x$, so that $d_T = d$ when every $T_{xy} = 1$, and let $h \in A$ have inverse $h^{-1}$, for instance the holonomy around $\partial U$. Then
$$
  2 - h - h^{-1} = (h - 1)(h^{-1} - 1),
$$
so for every additive $\tau \colon A \to R$, the class-function boundary term $\tau(2 - h - h^{-1})$ equals $\tau\bigl((h-1)(h^{-1}-1)\bigr)$, the pairing of the curvature $h - 1$ with the curvature of the reversed loop.

*(g)* In a ring with an involution $x \mapsto x^{\top}$ (for matrices, the transpose), let $L = \begin{pmatrix} L_{SS} & L_{IS}^{\top} \\ L_{IS} & L_{II} \end{pmatrix}$ with $L_{II}$ symmetric and $L_{II} M = 1$, and let $h = -M L_{IS} f$ be the harmonic extension of boundary values $f$. For every interior $\varphi$,
$$
  f^{\top} L_{SS} f + f^{\top} L_{IS}^{\top}\varphi + \varphi^{\top} L_{IS} f + \varphi^{\top} L_{II}\varphi \;=\; (\varphi - h)^{\top} L_{II} (\varphi - h) + f^{\top}\Lambda f ,
$$
with $\Lambda = L_{SS} - L_{IS}^{\top} M L_{IS}$. Over commutative scalars the two cross terms are equal, giving $2 f^{\top} L_{IS}^{\top}\varphi$.
So in a quadratic action, the whole dependence on the boundary values, after the interior is integrated out, is the Dirichlet-to-Neumann form of (d).

*(h)* Over a linearly ordered ring, with $\kappa \geq 0$ and $\langle v, v\rangle_A \geq 0$, the boundary pairing $\oint_{\partial U}\langle d_qK, d_qK\rangle_A$ is $\geq 0$, and it is at most the classical one when $q^{-2} \leq 1$.

All of (b)–(e) hold with $\kappa$ replaced by $\kappa^q$; by (a) that is the $d_q$ version.

**Proof.** (a): on a vertical edge $q^{-1} + (1 - q^{-1}) = 1$; on a horizontal one $\pi_V$ kills the second term. (b): $\langle K_y - K_x, K_y - K_x\rangle_A = \langle K_x, K_x - K_y\rangle_A + \langle K_y, K_y - K_x\rangle_A$ by linearity in the first slot; exchange the sums and use $\kappa_{xy} = \kappa_{yx}$. (c): split $\sum_y$ into $y \in U$ and $y \notin U$; the second part is $\Phi_U$, and twice the first is $E_U$ by the identity in (b). (d): $M$ gives $K_I = M J_I - M L_{IS} K_S$; substitute in $(LK)_S = L_{SS}K_S + L_{SI}K_I$. For the energy, apply (c) to $U = V$, where $\Phi_V = 0$, and drop the interior vertices, where $LK = 0$. (e): put $m^2 = 0$ and $\langle a, b \rangle = ab$ in (d), and substitute $K_s (LK)_s = K_s^2 Q_s$. (f): expand $(h-1)(h^{-1}-1) = 1 - h - h^{-1} + 1$, then apply $\tau$. (g): with $g = L_{IS} f$, $L_{II} M g = g$, and transposing $L_{II} M = 1$ with $L_{II}$ symmetric gives $M^{\top} L_{II} = 1$, so $(Mg)^{\top} L_{II} = g^{\top}$; expand the right side and the four terms of the left appear, with $g^{\top} M g = f^{\top} L_{IS}^{\top} M L_{IS} f$ cancelling against $\Lambda$. (h): each term is $\kappa_{xy}\, w_q^2 \langle dK, dK\rangle_A$ by (a), and $w_q^2 \leq 1$. $\square$

No division occurs: the factor $\tfrac12$ of a Dirichlet energy is never formed, which is why (c) and (d) are stated for the doubled energy, so they hold over $\mathbb{Z}[q, q^{-1}]$ and specialise along any ring map. The trace $\mathrm{tr}_M$ in the [boundary pressure](#def:quantum-pressure) is linear, so it passes through (d).

*Reading.* The boundary term of [the remark](#rem:quantum-pressure-remark) is (b): the $|d_qK|^2$ on the edges of $\partial U$ is the flux out of $U$ plus the flux back in from outside. When $K$ is harmonic on each side, each flux is a Dirichlet-to-Neumann form by (c) and (d), so the boundary term is fixed by the values of $K$ next to $\partial U$ and the reduced networks of the two sides, with horizontal conductances scaled by $q^{-2}$. At $q = 1$ the scaling is trivial and the classical edge energy remains, so what vanishes classically in the remark is the prefactor $\hbar_q^2$, not the pairing. The discrete Green identity and the response map are those of \cite{curtis-ingerman-morrow1998}; Kron reduction is \cite{dorfler-bullo2013}.

Part (e) is the terminal form of part (c) of [the discrete quantum pressure](#prop:discrete-quantum-pressure), which sums $a^2 Q$ over all vertices: when $K$ is harmonic off $S$, only the terminals contribute. With $K = \sqrt\rho$ it is the discrete $\int \rho\, Q = \int |\nabla \sqrt\rho|^2$. So the boundary pairing of this proposition and the Madelung pressure of the fluid chapter are the same Dirichlet form, read at the boundary and in the bulk. It does not fix the coefficient $\hbar_q/2$: the $\tfrac12$ there is the halving of a Dirichlet energy, which (c) never forms.

*Abelian or non-abelian.* The pairing constructed here is the abelian, quadratic shadow of the boundary term: it is bilinear in $K$, and by (c) it is additive over subdivisions of $U$ (the flux across an internal wall returns as interior energy). The non-abelian candidate is a class function of the boundary holonomy, $\chi(\mathrm{hol}(\partial U))$, as in the non-abelian Stokes theorem (Yekutieli; `MathlibExt/NonAbelianStokes.lean`). That is gauge- and basepoint-invariant (`classFun_gaugeHol_closed`) but not determined by the face holonomies of a subdivision (`perm3_fixCount_product_not_determined`), so it has no Green identity and no Dirichlet-to-Neumann form. Part (f) is the exact relation between the two: the traced Wilson form of the holonomy is a quadratic pairing of curvatures, with no expansion in $q - 1$. $P_q^{(\mathrm{boundary})}$ as written in the remark, $\oint\langle d_qK, d_qK\rangle_A$, is quadratic, so it is the abelian one. Note too that $d_q$ enters only on $0$-cochains, through the reweighting (a); the anomaly $d_q^2 \neq 0$ acts on $1$-forms and does not enter this pairing. The remark's sentence that the boundary term "arises from the $q$-anomaly" is therefore not what this construction shows; whether a $d_q^2$ (curvature) term should appear is the non-abelian question.
