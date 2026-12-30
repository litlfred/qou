Let $N = (V, c)$ be a finite Liouville [electrical network](#meqou-foundations:def:electrical-network) over an ordered field $K$ undergoing a surjective contact pleating $\pi : V \twoheadrightarrow W$, and let $K_4$ carry the hinge fold $(1, 2, 2)$ of [the $q$-tetrahedron hinge fold](#prop:qtetrahedron-hinge-fold-stokes).

1. *Rayleigh pleating stiffening of the rebound wall.* Over any commutative ring $R$, every potential $\psi : W \to R$ on the pleated quotient $N_{\mathrm{fold}} = N.\mathrm{pleat}(\pi)$ pulls back to $\psi \circ \pi$ with identical Dirichlet pairing $\langle \psi, \Delta_{N_{\mathrm{fold}}}\psi \rangle = \langle \psi \circ \pi, \Delta_N(\psi \circ \pi) \rangle$. Over an ordered field $K$, surjective pleating preserves connectivity and the Liouville property, lowers effective resistance, and raises two-terminal effective conductance:
   $$
   R_{\mathrm{eff}}(N_{\mathrm{fold}}; \pi a, \pi b) \;\le\; R_{\mathrm{eff}}(N; a, b), \qquad
   C_{\mathrm{eff}}(N; a, b) \;\le\; C_{\mathrm{eff}}(N_{\mathrm{fold}}; \pi a, \pi b) \quad (\pi a \ne \pi b).
   $$
   - **Directional stiffening anisotropy tensor on $K_4 \to (1, 2, 2)$.** Normal to the hinge crease ($\{v_1, v_2\}$ shorted against $v_*$), effective conductance rises from $\frac{8}{3}$ to $4$, giving $S_\perp = \frac{3}{2}$ ($2 C_{\mathrm{fold},\perp} = 3 C_{\mathrm{unfold},\perp}$); along an oblique single wing ($v_1 \leftrightarrow v_*$), $C_{\mathrm{eff}}$ rises from $2$ to $\frac{8}{3}$, giving $S_{\mathrm{wing}} = \frac{4}{3}$; parallel to the hinge crease ($v_1 \leftrightarrow v_2$), $C_{\mathrm{eff}} = 2$ is unchanged ($S_\parallel = 1$).
   - **Chiral $q$-tetrahedron stiffening.** For edge conductances $c_{12} = c_{03} = 1$, $c_{13} = c_{20} = q$, and $c_{10} = c_{23} = q^{-1}$ ($q q^{-1} = 1$, $q > 1$), both folded wings carry symmetric $q$-integer conductance $[2]_q = q + q^{-1}$, giving $C_{\mathrm{fold,wing}}(q) = C_{\mathrm{unfold},\perp}(q) = \frac{[2]_q(2 + [2]_q)}{1 + [2]_q}$, $C_{\mathrm{fold},\perp}(q) = 2[2]_q$, and normal stiffening
     $$
     S_\perp(q) \;=\; \frac{2(1 + [2]_q)}{2 + [2]_q} \;>\; \frac{3}{2}.
     $$
   - **Peak-force threshold.** For a stiffening ratio $S > 1$ and $E_{\mathrm{cm}} > 0$,
     $$
     S\Bigl(1 - \frac{\Delta E_{\mathrm{fold}}}{E_{\mathrm{cm}}}\Bigr) > 1 \iff E_{\mathrm{cm}} \;>\; \frac{S}{S - 1}\,\Delta E_{\mathrm{fold}} ,
     $$
     so the threshold is $E_{\mathrm{cm}} > 3\,\Delta E_{\mathrm{fold}}$ for $S_\perp = \frac{3}{2}$ and $E_{\mathrm{cm}} > 4\,\Delta E_{\mathrm{fold}}$ for $S_{\mathrm{wing}} = \frac{4}{3}$.

2. *Fold-then-rebound energy split and restitution staircase.*
   - **Fold-then-rebound energy split.** For a fold threshold $\Delta E_{\mathrm{fold}} > 0$ put $E_{\mathrm{rebound}} = E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}}$ and $e_{\mathrm{fold}}^2 = 1 - \Delta E_{\mathrm{fold}}/E_{\mathrm{cm}}$. At $E_{\mathrm{cm}} = \Delta E_{\mathrm{fold}}$, $e_{\mathrm{fold}}^2 = 0$. For $E_{\mathrm{cm}} > \Delta E_{\mathrm{fold}}$,
     $$
     E_{\mathrm{rebound}} + \Delta E_{\mathrm{fold}} \;=\; E_{\mathrm{cm}}, \qquad
     0 \;<\; e_{\mathrm{fold}}^2 \;<\; 1,
     $$
     and for every surjective pleating $\pi$ of a Liouville network $N$ with $\pi a \ne \pi b$, $C_{\mathrm{eff}}(N; a, b) \le C_{\mathrm{eff}}(N_{\mathrm{fold}}; \pi a, \pi b)$. An open channel that carries off $Q_{\mathrm{open}} = E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}}$ leaves outgoing energy $E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}} - Q_{\mathrm{open}} = 0$.
   - **Multi-fold staircase.** Across strictly increasing cumulative fold thresholds $0 < E_1 < \dots < E_m$, $1 - E_k / E_{\mathrm{cm}}$ increases strictly with $E_{\mathrm{cm}}$ on each plateau $E_{\mathrm{cm}} > E_k$, and for $i < j$ and $E_{\mathrm{cm}} > E_j$ it drops strictly, $1 - E_j/E_{\mathrm{cm}} < 1 - E_i/E_{\mathrm{cm}}$, when crossing from fold $i$ to fold $j$.
