**Relation to the Fermi constant**

Standard Fermi theory sets the decay rate as $\Gamma = G_F^2m_e^5/(2\pi^3) \cdot |M|^2 \cdot f(Z, Q)$. This effective theory formula packages two distinct mass scales. The crossing energy is $\mathfrak{E}_{\times} = \frac{1}{2}(q - q^{-1})$. The weak scale is $v \approx 246$ GeV, entering via $G_F = 1/(\sqrt{2}v^2)$.

With $m_e$ taken as the leptonic mass-scale calibration input rather than derived from a knot ([electron](#meqou-standard-model:def:electron-knot)), the ratio $v / m_e \approx 4.8 \times 10^5$ is an input ratio of measured values.

The half-life depends on the combination

$$
  G_F^2m_e^5
  = 
  \frac{m_e^5}{2v^4}
  = 
  \frac{81\,m_e}{2N_v^4}
  = 
  \frac{81\,q(q-1)}{2N_v^4}
   \cdot  \mu_0,
$$

with effective weak-scale crossing count $N_v = 3v/m_e$ and $m_e = q(q-1)\,\mu_0$, since $\mu_0 = E_0$ ([factor 5 of the half-life proof](#rem:hadron-half-life-derivation)). This reduces to a pure function of $q$ times $\mu_0$: the Fermi constant is not an independent parameter.

**$q$-dependence of the decay rate**

The decay rate depends on $q$ through three channels:

- $|\mathcal{W}(q)|^2$: The $T_{3,5}$ weak vertex form factor.
- $[2]_q = q + q^{-1}$: The weak-vertex dimension.
- $Q^5$: The categorical action difference ([transition energy](#meqou-standard-model:def:Q-value-transition)). This depends on the pair Skein weights $\mathcal{S}_{ab}(q)$, which depend on $q$ through the dressed quark masses $\mu_{\mathfrak{u}}, \mu_{\mathfrak{d}}$. For $q \neq 1$, the $q$-anomaly $\delta_q$ is nonzero and $Q \neq T_e + T_{\nu^{\sigma}} + T_{\mathrm{recoil}}$.

In the classical limit $q = 1$, the Skein coefficient $q - q^{-1}$ vanishes and $[2]_1 = 2$; crossing asymmetry vanishes, isobars become degenerate ($Q = 0$) and beta decay ceases. For $q > 1$, crossing asymmetry splits the isobars, yielding finite $Q$ and finite half-lives. The nuclear matrix element $|\mathcal{M}_q|^2$ is an input, and no $q$-dependence is derived for it.

**Parameter count**

The half-life formula depends on $q$ (the aether deformation parameter, fixed by the proton-to-electron mass ratio), $\mu_0$ (the energy unit; by [no free scale](#meqou-standard-model:prop:no-free-scale) it is $m_e c^2$ times a pure number depending on $q$, not a further choice once $\mathrm{Cal}_e$ is fixed), the nuclear quantum numbers $(p, n)$, and the input matrix element $|\mathcal{M}_q|^2$. In this parametrisation, the scales entering the beta-decay rate are written in terms of $q$ and $\mu_0$: the electron mass is $m_e = q(q-1)\,\mu_0$, the weak scale is $v = N_v m_e/3$ (with the crossing count $N_v$ still open below), and the bare fine structure constant is $\alpha = q^{-1}/([9]_q \cdot [10]_q)$ ([EM coupling projection](#meqou-standard-model:prop:em-coupling-projection)), whose inverse $\alpha^{-1} = q\,[9]_q \cdot [10]_q$ sits $-0.155\%$ from CODATA \cite{codata2022}. The Chern-Simons correction is a separate and conjectural addition, stated in [the Chern-Simons block](#rem:em-coupling-chern-simons) rather than in the projection proposition, and its Gram constant $\kappa$ is unproved; with the candidate $\kappa$ at the proton-pinned $q_0$ it leaves $-468\;\mathrm{ppb}$.

**Open computations**

1. **Weak scale crossing count** $N_v$. This must be derived (equivalently, $v$) from the Skein algebra. The $T_{3,5}$ knot is the weak vertex (an assumption), with the mass scale $v$ emerging from the $10$-crossing structure of the $T_{3,5}$ braid: the vertex form factor $\mathcal{W}(q)$ supplies the coupling and $v$ provides the range.
2. **Weak vertex form factor** $\mathcal{W}_2(q) = t_1 + c_{\mathrm{em}}\,t_2$, the two-term trace of $(\sigma_1\sigma_2)^5$ ([derivation](#rem:hadron-half-life-derivation)); its one-term part $t_1 = \mathcal{W}(q)$ is the Markov trace in $H_3(q)$. The charges on the three vertex strands and $c_{\mathrm{em}}$ are not derived, and that derivation is what remains open. The [half-life rate](#meqou-standard-model:def:hadron-half-life) carries $|\mathcal{W}_2(q)|^2$, with $|\mathcal{M}_q|^2$ an input. Set against a rate that carries the single-crossing coupling $s^2 = [2]_q - 2$ in that place, the one-term factor $|\mathcal{W}(q)|^2/s^2$ multiplies every rate by $129.405\ldots$ at the proton-pinned $q_0$ (witness `computations/weak-vertex-substitution-scale.witness.json`), so this substitution is not the $10$–$17\%$ correction to heavy-nucleus half-life predictions.
