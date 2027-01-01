Let $R$ be a commutative ring in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)) with [aether deformation parameter](#meqou-foundations:def:aether-parameter), without matrix coordinates or field inversion.

1. **Exterior generation dimension and cleared hypercharge Yukawa coefficients.** For [the five-strand even exterior generation module](#prop:even-strand-generation) $\Lambda^{\mathrm{even}} K^5 = \Lambda^0 K^5 \oplus \Lambda^2 K^5 \oplus \Lambda^4 K^5$ \cite{baez-huerta2010}, the binomial rank sum satisfies $\binom{5}{0} + \binom{5}{2} + \binom{5}{4} = 1 + 10 + 5 = 16$. With sixfold-cleared chiral hypercharges $(s_Q, s_u, s_d, s_L, s_e) := (1, 4, -2, -3, -6)$ in $R$ and twelvefold-cleared one-loop hypercharge Yukawa bilinear $\mathcal{H}(a, b) := a^2 + b^2$,
   $$
   \mathcal{H}(s_Q, s_u) = 17, \qquad \mathcal{H}(s_Q, s_d) = 5, \qquad \mathcal{H}(s_L, s_e) = 45,
   $$
   and whenever $5 g_Y^2 = 3 g_1^2$ in $R$, the down-minus-lepton hypercharge difference satisfies $\bigl(\mathcal{H}(s_Q, s_d) - \mathcal{H}(s_L, s_e)\bigr) g_Y^2 = -24 g_1^2$.

2. **Pendleton--Ross and Hill cleared fixed-point and Bernoulli ultraviolet-contraction laws.** For any $Y_t, G_3, G_2, G_Y, G_1 \in R$ modelling squared top-Yukawa and gauge couplings on [the generation-3 up-type weight line](#prop:quark-top-row-from-weight-symmetry) \cite{pendleton-ross1981,hill1981}:
   - the pure-colour one-loop ratio balance satisfies $9 Y_t - 16 G_3 + 14 G_3 = 0 \iff 9 Y_t = 2 G_3$;
   - the sixfold-cleared frozen-electroweak one-loop balance satisfies $6(9 Y_t) = 6(2 G_3) + 3(9 G_2) + 17 G_Y \iff 54 Y_t = 12 G_3 + 27 G_2 + 17 G_Y$, and whenever $5 G_Y = 3 G_1$ and $54 Y_t = 12 G_3 + 27 G_2 + 17 G_Y$, one has $3(90 Y_t) = 3(20 G_3 + 45 G_2 + 17 G_1)$;
   - for any integrating factor $F \in R$, inhomogeneity integral $I_F \in R$, and inverse-squared ultraviolet and infrared pairs $(u_{0,1}, u_{\mathrm{IR},1}), (u_{0,2}, u_{\mathrm{IR},2}) \in R^2$ satisfying $F u_{\mathrm{IR},1} = u_{0,1} + I_F$ and $F u_{\mathrm{IR},2} = u_{0,2} + I_F$, the inhomogeneity $I_F$ cancels identically:
     $$
     F\,(u_{\mathrm{IR},1} - u_{\mathrm{IR},2}) = u_{0,1} - u_{0,2}.
     $$
     In particular, if $R$ is strictly linearly ordered with $1 < F$ and $0 < u_{\mathrm{IR},1} - u_{\mathrm{IR},2}$, then $u_{\mathrm{IR},1} - u_{\mathrm{IR},2} < u_{0,1} - u_{0,2}$.

3. **Trace-free $B - L$ Georgi--Jarlskog Clebsch weights, Fritzsch determinant reciprocity, and common-scale colour cancellation.** On the five-dimensional summand $\Lambda^4 K^5 \cong \overline{\mathbf{5}}$ decomposing into three down-quark colour lines and the two lines of the lepton doublet \cite{georgi-jarlskog1979}. These are the classical ($q = 1$) Clebsch weights; the comparison uses them under the named premise that the Georgi--Jarlskog Clebsch is the $q$-Clebsch $g = -q^{\pm 4}[3]_q$, which equals $-3$ at $q = 1$ \cite{antusch-spinrath2009}. The proposition proves only the classical identities:
   - for every $y \in R$, the $B - L$ diagonal weights $(+1, +1, +1, -3)$ sum to zero: $1 \cdot y + 1 \cdot y + 1 \cdot y + (-3) \cdot y = 0$;
   - for every $A, B_d \in R$, rescaling the second-generation trace entry by $3$ preserves the nearest-neighbour two-generation determinant [underlying the quark-word mass determinant](#prop:quark-word-mass-determinant): $0 \cdot (3 B_d) - A^2 = 0 \cdot B_d - A^2$;
   - for every $y_\mu, y_s, y_d, y_e, R_q, R_\ell \in R$, if $y_\mu = 3 y_s$ and $y_d = 3 y_e$, then $y_\mu y_e = y_s y_d$, and the flavour-blind transported masses $(m_s, m_d, m_\mu, m_e) := (R_q y_s, R_q y_d, R_\ell y_\mu, R_\ell y_e)$ satisfy
     $$
     9\, m_s\, m_e = m_d\, m_\mu.
     $$

4. **Quadratic $\Lambda^2 K^5 \times \Lambda^2 K^5$ charm lock and closed-form top-integral elimination.** For any $y_t, y_c, y_b, y_s, y_\tau, y_\mu, c_{10} \in R$, if $y_b = y_\tau$, $y_\mu = 3 y_s$, and $y_b^2 y_c = c_{10} y_s^2 y_t$, then
   $$
   9\, y_\tau^2\, y_c = c_{10}\, y_\mu^2\, y_t.
   $$
   Furthermore, for any logarithmic slopes and gauge combinations $\delta_t, Y_t, C_{g,t}, \delta_r, c_{b\tau}, \Delta_g \in R$ satisfying $2 \delta_t = 9 Y_t - 2 C_{g,t}$ and $2 \delta_r = -c_{b\tau} Y_t + 2 \Delta_g$, the nonlinear self-coupling $Y_t$ eliminates identically:
   $$
   9 (2 \delta_r) = -c_{b\tau} (2 \delta_t + 2 C_{g,t}) + 18 \Delta_g.
   $$

Every item is an identity in $R$. The physical premises under which the comparison remark reads them (top boundary $y_t(M_R) = g_U$ \cite{zimmermann1985,kubo-mondragon-zoupanos1994-gyu}, bottom--tau equality at the unification scale $M_U = \Lambda_{\mathrm{EWB}}$ \cite{chanowitz-ellis-gaillard1977,buras-ellis-gaillard-nanopoulos1978}, the $q$-Clebsch, the charm lock, and the threshold integers) are not proved here. The coefficient $c_{10} = [3]_q^2$ of the charm lock is not a separate choice: it is derived from [premise B](#conj:bar-even-vertex-conjugate-mass) in [the charm-lock coefficient proposition](#prop:charm-lock-coefficient-from-bar-even-mass).
