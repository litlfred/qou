Let $\Delta_q^3 = [v_0, v_1, v_2, v_3]$ be a tetrahedral cell of a braided [electrical network](#def:electrical-network) carrying invertible edge transports $U_{ij}$ ($U_{ji} = U_{ij}^{-1}$) in a group $G$ or orthogonal operators on a finite-dimensional module over an ordered field $K$, and let $N = (V, c)$ be a finite Liouville network undergoing a surjective contact pleating $\pi : V \twoheadrightarrow W$.

1. *Hinge-folding a $q$-tetrahedron onto a single facet and non-abelian Stokes folding energy.* Folding facet $F_1 = [v_0, v_1, v_2]$ across hinge edge $e_{12} = (v_1, v_2)$ onto adjacent facet $F_2 = [v_3, v_1, v_2]$ identifies $v_0 \mapsto v_3$ along spine transport $U_{03}$ and collapses the two lateral cheeks $F_L = [v_1, v_0, v_3]$ and $F_R = [v_2, v_0, v_3]$ onto the two wing edges of a single folded facet $\Delta_{\mathrm{fold}}^2 = [v_*, v_1, v_2]$:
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
     and symmetrically on the right wing with $K_R$. On unit-conductance $K_4$, the folded single-facet conductances become $(1, 2, 2)$ ($1$ on hinge $e_{12}$ and $2$ on each folded wing), and for orthogonal matrix transports the Frobenius hinge-folding cost $\Delta E_{\mathrm{hinge}} = \frac{1}{2}\bigl(\|I - K_L\|_F^2 + \|I - K_R\|_F^2\bigr)$ satisfies the spine-gauge-invariant bound
     $$
     \Delta E_{\mathrm{hinge}} \;\ge\; \frac{1}{4}\,\|I - H_1 H_2^{\mathsf{T}}\|_F^2,
     $$
     which is strictly positive whenever $H_1 \ne H_2$. For the rational Cayley $\mathrm{SO}(2)$ connection driven by $h_q = q - q^{-1}$ ($q q^{-1} = 1$) with opposite wing chiralities $\pm h_q$, $\Delta E_{\mathrm{hinge}}(1) = 0$ at $q = 1$, whereas for $q > 1$
     $$
     \Delta E_{\mathrm{hinge}}(q) \;=\; \frac{128\,(q - q^{-1})^2}{(q + q^{-1})^4} \;>\; 0.
     $$

2. *Companion [Kron star–mesh](#prop:kron-reduction) apex folding ($\Delta^3 \to \Delta^2$).* Eliminating apex $v_0$ via spoke transports $g_1, g_2, g_3$ and base transports $b_{12}, b_{23}, b_{31}$ yields lateral kite holonomies $K_{ij} = g_i b_{ij} g_j^{-1}$ whose cyclic product equals the whiskered base holonomy $K_{12} K_{23} K_{31} = g_1(b_{12} b_{23} b_{31})g_1^{-1}$. Writing $u_r = 1 - K_r$ in any ring gives $1 - K_1 K_2 K_3 = u_1 + u_2 + u_3 - (u_1 u_2 + u_1 u_3 + u_2 u_3) + u_1 u_2 u_3$ with $[u_1, u_2] = [K_1, K_2]$. On unit-conductance $K_4$, combining direct base edges ($c_{ij} = 1$) with induced [Kennelly star–mesh](#prop:kennelly-stellar-exact) tent legs ($\beta_{ij} = \frac{1}{3}$) produces merged conductance $\frac{4}{3}$, harmonic frustration weight $\frac{1}{4}$ per base edge ($\frac{3}{4}$ across all three base edges), and gauge-invariant Stokes bound $\Delta E_{\mathrm{apex}} \ge \frac{1}{12}\,\|I - K_{\mathrm{base}}\|_F^2$.

3. *Rayleigh pleating stiffening of the rebound wall.* Over any commutative ring $R$, every potential $\psi : W \to R$ on the pleated quotient $N_{\mathrm{fold}} = N.\mathrm{pleat}(\pi)$ pulls back to $\psi \circ \pi$ with identical Dirichlet pairing $\langle \psi, \Delta_{N_{\mathrm{fold}}}\psi \rangle = \langle \psi \circ \pi, \Delta_N(\psi \circ \pi) \rangle$. Over an ordered field $K$, surjective pleating preserves connectivity and the Liouville property, lowers effective resistance, and raises two-terminal effective conductance:
   $$
   R_{\mathrm{eff}}(N_{\mathrm{fold}}; \pi a, \pi b) \;\le\; R_{\mathrm{eff}}(N; a, b), \qquad
   C_{\mathrm{eff}}(N; a, b) \;\le\; C_{\mathrm{eff}}(N_{\mathrm{fold}}; \pi a, \pi b) \quad (\pi a \ne \pi b).
   $$
   - **Directional stiffening anisotropy tensor on $K_4 \to (1, 2, 2)$.** Normal to the hinge crease ($\{v_1, v_2\}$ shorted against $v_*$), effective conductance rises from $\frac{8}{3}$ to $4$, giving $S_\perp = \frac{3}{2}$ ($2 C_{\mathrm{fold},\perp} = 3 C_{\mathrm{unfold},\perp}$); along an oblique single wing ($v_1 \leftrightarrow v_*$), $C_{\mathrm{eff}}$ rises from $2$ to $\frac{8}{3}$, giving $S_{\mathrm{wing}} = \frac{4}{3}$; parallel to the hinge crease ($v_1 \leftrightarrow v_2$), $C_{\mathrm{eff}} = 2$ is unchanged ($S_\parallel = 1$).
   - **Chiral $q$-tetrahedron stiffening.** For edge conductances $c_{12} = c_{03} = 1$, $c_{13} = c_{20} = q$, and $c_{10} = c_{23} = q^{-1}$ ($q q^{-1} = 1$, $q > 1$), both folded wings carry symmetric $q$-integer conductance $[2]_q = q + q^{-1}$, giving $C_{\mathrm{fold,wing}}(q) = C_{\mathrm{unfold},\perp}(q) = \frac{[2]_q(2 + [2]_q)}{1 + [2]_q}$, $C_{\mathrm{fold},\perp}(q) = 2[2]_q$, and normal stiffening
     $$
     S_\perp(q) \;=\; \frac{2(1 + [2]_q)}{2 + [2]_q} \;>\; \frac{3}{2}.
     $$
   - **Dynamic stiffening observables ($S = k_{\mathrm{fold}} / k_{\mathrm{unfold}} > 1$).** For $E_{\mathrm{cm}} > \Delta E_{\mathrm{fold}} > 0$, the squared decompression snap-back duration ratio equals $\tau_{\mathrm{rebound}}^2 / \tau_{\mathrm{approach}}^2 = 1 / S \in (0, 1)$, the squared penetration ratio against an elastic encounter at $E_{\mathrm{cm}}$ satisfies $x_{\min,\mathrm{fold}}^2 / x_{\min,\mathrm{el}}^2 = e_{\mathrm{fold}}^2 / S < 1 / S$, and the squared peak turnaround force exceeds the elastic peak force ($F_{\max,\mathrm{fold}}^2 / F_{\max,\mathrm{el}}^2 = S(1 - \Delta E_{\mathrm{fold}}/E_{\mathrm{cm}}) > 1$) if and only if
     $$
     E_{\mathrm{cm}} \;>\; \frac{S}{S - 1}\,\Delta E_{\mathrm{fold}}
     $$
     ($E_{\mathrm{cm}} > 3\,\Delta E_{\mathrm{fold}}$ head-on for $S_\perp = \frac{3}{2}$, and $E_{\mathrm{cm}} > 4\,\Delta E_{\mathrm{fold}}$ single-wing for $S_{\mathrm{wing}} = \frac{4}{3}$).

4. *Hecke double-crossing split, two-stage fold-then-rebound dichotomy, hysteresis, and four collision regimes.*
   - **Hecke over-compression.** In any $R$-algebra with $(T - q)(T + q^{-1}) = 0$ and $q q^{-1} = 1$, a double-crossing encounter splits into the folded crossing channel plus the uncrossed rebound channel, $T^2 = (q - q^{-1}) T + 1$.
   - **Two-stage fold-then-rebound and hysteresis.** On a two-branch potential switching at a fold threshold $\Delta E_{\mathrm{fold}} > 0$ from $U_0(s)$ to $U_{\mathrm{fold}}(s) = \Delta E_{\mathrm{fold}} + \Phi_{\mathrm{fold}}(s)$ ($\Phi_{\mathrm{fold}} \ge 0$), collisions with $E_{\mathrm{cm}} < \Delta E_{\mathrm{fold}}$ reflect elastically ($e_{\mathrm{fold}}^2 = 1$), whereas impacts with $E_{\mathrm{cm}} > \Delta E_{\mathrm{fold}}$ compress $\Phi_{\mathrm{fold}}$ to a turnaround $s_{\min}$ ($\Phi_{\mathrm{fold}}(s_{\min}) = E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}} > 0$, outward force $-\Phi_{\mathrm{fold}}'(s_{\min}) > 0$) and rebound along the stiffened folded branch with
     $$
     E_{\mathrm{rebound}} \;=\; E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}}, \qquad
     0 \;<\; E_{\mathrm{rebound}} \;<\; E_{\mathrm{cm}}, \qquad
     0 \;<\; e_{\mathrm{fold}}^2 \;=\; 1 - \frac{\Delta E_{\mathrm{fold}}}{E_{\mathrm{cm}}} \;<\; 1,
     $$
     storing net mechanical hysteresis work $W_{\mathrm{in}} - W_{\mathrm{out}} = \Delta E_{\mathrm{fold}} > 0$ equal to the subsequent unfolding emission energy $E_{\mathrm{emit}} = \Delta E_{\mathrm{fold}}$.
   - **Multi-fold staircase and four-regime classification.** Across strictly increasing cumulative fold thresholds $0 < E_1 < \dots < E_m$, $1 - E_k / E_{\mathrm{cm}}$ increases strictly with $E_{\mathrm{cm}}$ on each plateau and drops strictly by $(E_j - E_i)/E_{\mathrm{cm}} > 0$ when crossing from fold $i$ to fold $j > i$. Together with [elastic and saddle encounters](#prop:electrical-collision-rewrite-bridge), network collisions partition into four regimes: (i) sub-threshold elastic rebound ($e^2 = 1$), (ii) threshold or saddle capture ($e^2 = 0$), (iii) super-threshold topological folding followed by stiffened rebound ($0 < e_{\mathrm{fold}}^2 < 1$, $C_{\mathrm{eff}}(N_{\mathrm{fold}}) \ge C_{\mathrm{eff}}(N)$), and (iv) open-channel radiative exhaustion ($Q_{\mathrm{open}} = E_{\mathrm{cm}} - \Delta E_{\mathrm{fold}} \implies E_{\mathrm{out}} = 0$).

5. *Huygens gradient trajectories as Yekutieli kite tails and amphichiral cellular unfolding ($0\mathrm{D} \to 2\mathrm{D} \to 3\mathrm{D}$).*
   - **Huygens approach curves as Yekutieli kite tails.** Along Huygens's tautochronous cycloid gradient ($s^2 = 8 R y$), two approaching excitations arrive isochronously at a shared $0\mathrm{D}$ spacetime basepoint $(p_0, T_0)$ along $1\mathrm{D}$ parallel-transport whiskers (**kite tails**) $W_1, W_2 \in G$. When the kite head at $p_0$ remains closed ($H_{\mathrm{head}} = 1$), traversing a tail inward and reversing outward has identity path-ordered holonomy $\operatorname{hol}(\gamma_{\mathrm{tail}} \cdot \gamma_{\mathrm{tail}}^{-1}) = 1$ ($e^2 = 1$). For any unitary tail transport $W$ ($W^* W = W W^* = 1$) in a star-ring with tracial functional $\tau$,
     $$
     \tau\bigl((1 - W H W^*)^*(1 - W H W^*)\bigr) \;=\; \tau\bigl((1 - H)^*(1 - H)\bigr),
     $$
     and adding a tree-like tail resistance $R_{\mathrm{tail}}$ in series preserves $(R_{\mathrm{tail}} + R_{\mathrm{unfold}}) - (R_{\mathrm{tail}} + R_{\mathrm{fold}}) = R_{\mathrm{unfold}} - R_{\mathrm{fold}}$, localizing all folding energy and resistance drop at the kite head at $p_0$. Two based kites $(W_1 H_1 W_1^{-1})(W_2 H_2 W_2^{-1}) = W_1\bigl(H_1 (U_{12} H_2 U_{12}^{-1})\bigr)W_1^{-1}$ compose through the relative tail transport $U_{12} = W_1^{-1} W_2$, closing to $1$ if and only if $U_{12} H_2 U_{12}^{-1} = H_1^{-1}$.
   - **Forward cellular unfolding and Pachner $2 \to 3$ axial stiffening.** Resolving $p_0$ under the chirality swap $\iota : (a, b) \mapsto (b, a)$ unfolds $p_0$ into an $\iota$-fixed amphichiral $q$-triangle $\Delta_{\mathrm{amphi}}^2$ ($\operatorname{offset} = 0$) shared as the equatorial facet of twin chiral and anti-chiral $q$-tetrahedra $\Sigma(\Delta_{\mathrm{amphi}}^2) = \Delta_+^3 \cup_{\Delta_{\mathrm{amphi}}^2} \Delta_-^3$ (spoke conductances $q$ on $\Delta_+^3$ and $q^{-1}$ on $\Delta_-^3$, matching the stationary $RL$ ideal bipyramid at the cyclotomic parameter $X = \frac{1}{16}$). By three-fold equipotentiality $\varphi_{\mathrm{eq}} = \frac{q V_+ + q^{-1} V_-}{q + q^{-1}}$, every equatorial triangle edge carries zero abelian current for arbitrary symmetric equatorial conductances while storing the chiral/anti-chiral lens holonomy $K_{+,ij} K_{-,ij}^{-1}$. Pre-bond apex conductance is $C_{\mathrm{bip}}(v_+, v_-) = \frac{3}{[2]_q}$; closing the unit axial bond $(v_+, v_-)$ via a Pachner $2 \to 3$ move ($\Delta V = 0, \Delta E = +1, \Delta F = +2, \Delta T = +1 \implies \Delta\chi = 0$) raises conductance to $C_{2\to 3} = \frac{3 + [2]_q}{[2]_q}$, giving the stiffening ratio
     $$
     \frac{C_{2\to 3}}{C_{\mathrm{bip}}} \;=\; 1 + \frac{[2]_q}{3} \;>\; \frac{5}{3} \qquad (q > 0,\; q \ne 1,\; q q^{-1} = 1).
     $$
