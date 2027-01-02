*This remark records a reading of the model, not a derived statement.*

**The reading.** Given the electroweak fixed point ($G_F = \alpha_v^2/(\sqrt2\,m_p^2)$, [ident:electroweak-vev-fixed-point](#ident:electroweak-vev-fixed-point)), the free-neutron decay rate is read as the Fermi golden rule on the model couplings,
$$\Gamma_n \cdot 4p^3\hbar\,m_p^4 = \alpha_v^4\,m_e^5\,|V_{ud}(q)|^2\bigl(1 + 3\,g_A^{(0)}(q)^2\bigr)\,f\,(1+\delta_R')(1+\Delta_R^V),$$
with phase-space factor $f$, radiative factor $(1+\delta_R')(1+\Delta_R^V)$, and $\tau_n\Gamma_n = 1$.

**Why it is a reading.** The model gives the couplings $\alpha_v$, $V_{ud}(q)$ and $g_A^{(0)}(q)$. It does not define a decay rate of its own, so the statement that these couplings enter the standard rate law unchanged cannot be proved or refuted inside the model. The phase space $f$ (bare, or with the Behrens–Bühring Coulomb factor) and the radiative factor (outer $\delta_R'$, read as [Sirlin's function](#rem:neutron-outer-radiative-dressing), and inner $\Delta_R^V$, Czarnecki–Marciano–Sirlin 2018) are inputs of the rate law, not of the model. Without the radiative factor the law is the tree-level law, not the standard one.

**What follows from it.** Under the reading, the width and the lifetime are positive and the inverse-lifetime identity holds (Lean `neutron_lifetime_weak_bridge_derived`). The neutron-lifetime rows of the accuracy scorecard rest on this reading and stay conditional on it.
