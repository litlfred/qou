Let $\Delta_q^3 = [v_0, v_1, v_2, v_3]$ be a tetrahedral cell of a braided [electrical network](#meqou-foundations:def:electrical-network) carrying invertible edge transports $U_{ij}$ ($U_{ji} = U_{ij}^{-1}$) in a group $G$ or orthogonal operators on a finite-dimensional module over an ordered field $K$. Folding facet $F_1 = [v_0, v_1, v_2]$ across hinge edge $e_{12} = (v_1, v_2)$ onto adjacent facet $F_2 = [v_3, v_1, v_2]$ identifies $v_0 \mapsto v_3$ along spine transport $U_{03}$ and collapses the two lateral cheeks $F_L = [v_1, v_0, v_3]$ and $F_R = [v_2, v_0, v_3]$ onto the two wing edges of a single folded facet $\Delta_{\mathrm{fold}}^2 = [v_*, v_1, v_2]$:

- **Four-facet Yekutieli Stokes hinge relation.** In every group $G$, the $v_1$-rooted path-ordered face holonomies $H_1 = U_{12} U_{20} U_{01}$, $H_2 = U_{12} U_{23} U_{31}$, $K_L = U_{01}^{-1} U_{03} U_{31}$, and $K_{R, v_1} = U_{12}(U_{20} U_{03} U_{23}^{-1})U_{12}^{-1}$ satisfy
  $$
  H_1 \;=\; K_{R, v_1}\, H_2\, K_L^{-1}, \qquad H_1 K_L \;=\; K_{R, v_1} H_2,
  $$
  so flat lateral cheeks ($K_L = K_R = 1$) imply $H_1 = H_2$.
- **Covariant parallel wing frustration and Stokes floor.** Under $\psi_0 = T_{03}\psi_3$ for bilinear-form-preserving transports $T_{ij}$ over any commutative ring $R$, merging the left wing pair $\{(v_1, v_3), (v_1, v_0)\}$ of conductances $(c_{13}, c_{10})$ satisfies
  $$
  (c_{13} + c_{10})\bigl(c_{13}\|\psi_1 - T_{13}\psi_3\|^2 + c_{10}\|\psi_1 - T_{10}\psi_0\|^2\bigr)
  \;=\; \bigl\|(c_{13}+c_{10})\psi_1 - (c_{13}T_{13}\psi_3 + c_{10}T_{10}\psi_0)\bigr\|^2
  + c_{13}c_{10}\bigl\|(I - K_L)T_{13}\psi_3\bigr\|^2,
  $$
  and symmetrically on the right wing with $K_R$. On unit-conductance $K_4$, the folded single-facet conductances become $(1, 2, 2)$ ($1$ on hinge $e_{12}$ and $2$ on each folded wing), and for orthogonal parallel transports the Frobenius hinge-folding cost $\Delta E_{\mathrm{hinge}} = \frac{1}{2}\bigl(\|I - K_L\|_F^2 + \|I - K_R\|_F^2\bigr)$ satisfies the spine-gauge-invariant bound
  $$
  \Delta E_{\mathrm{hinge}} \;\ge\; \frac{1}{4}\,\|I - H_1 H_2^{\mathsf{T}}\|_F^2,
  $$
  which is strictly positive whenever $H_1 \ne H_2$. For the rational Cayley $\mathrm{SO}(2)$ connection driven by $h_q = q - q^{-1}$ ($q q^{-1} = 1$) with opposite wing chiralities $\pm h_q$, $\Delta E_{\mathrm{hinge}}(1) = 0$ at $q = 1$, whereas for $q > 1$
  $$
  \Delta E_{\mathrm{hinge}}(q) \;=\; \frac{128\,(q - q^{-1})^2}{(q + q^{-1})^4} \;>\; 0.
  $$
