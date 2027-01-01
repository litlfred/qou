Let $R_N$ be an arbitrary commutative ring. The example applies without change both to complex polynomial fibers $\mathbb{C}[z]/(z^{J+1})$ (inside the Laurent character ring $R[z, z^{-1}]$) and to finite modular machine rings $(\mathbb{Z}/2^N\mathbb{Z})[z]/(z^{J+1})$, which contain no real numbers. Let $M_J := R_N[z]/(z^{J+1}) \cong R_N^{J+1}$ have monomial basis $e_j := z^j$ and coordinate functionals $e_i^\vee$ ($0 \le i, j \le J$) with identity retract $p_J = s_J = \mathrm{id}_{R_N^{J+1}}$. On the single-stage truncated coend coalgebra $C_{a,\le J}$ of the [observer coend colimit theorem](#thm:aether-as-observer-colimit), the elementary matrix-coefficient classes $E_{ij} := [e_i^\vee \otimes e_j]$ satisfy the exact matrix-coalgebra identities

$$
  \varepsilon_a(E_{ij}) \;=\; \delta_{ij}, \qquad
  \Delta_a(E_{ij}) \;=\; \sum_{k=0}^J E_{ik} \otimes_{R_N} E_{kj}.
$$

Under the [first-step causal glide](#prop:first-step-causal-glide-and-spiroid-opening) $s_1 = F(0, \varepsilon) = \varepsilon$ with invertible parameter $q_1 \in R_N^\times$ satisfying $q_1 q_1^{-1} = 1$ (where $q_1^{-1} = 1 - \varepsilon$ and $q_1 - 1 = q_1 \varepsilon$ on a [filtered dynamical slice](#def:filtered-dynamical-slice)), multiplicative dilatation $z \mapsto q_1 z$ acts on $M_J$ by the diagonal $R_N$-linear automorphism $\eta_{q_1}(e_j) = q_1^j e_j$. The induced flat kite-span coalgebra automorphism acts on matrix coefficients by

$$
  \Phi_{q_1}(E_{ij}) \;=\; \bigl((q_1^{-1})^i q_1^j\bigr)\,E_{ij}.
$$

Diagonal trace modes $E_{ii}$ remain strictly invariant because $(q_1^{-1})^i q_1^i = (q_1 q_1^{-1})^i = 1 \in R_N$, whereas off-diagonal coherence modes $E_{ij}$ ($i \neq j$) acquire the relative scaling factor $(q_1^{-1})^i q_1^j$ as soon as $\varepsilon \neq 0$.
