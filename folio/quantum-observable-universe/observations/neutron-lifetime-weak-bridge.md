**Conjecture.** Given the electroweak fixed point ($G_F = \alpha_v^2/(\sqrt2\,m_p^2)$, [conj:electroweak-vev-fixed-point](#conj:electroweak-vev-fixed-point)), the free-neutron decay rate obeys the Fermi golden rule on the model couplings,
$$\Gamma_n \cdot 4p^3\hbar\,m_p^4 = \alpha_v^4\,m_e^5\,|V_{ud}(q)|^2\bigl(1 + 3\,g_A^{(0)}(q)^2\bigr)\,f\,(1+\delta_R')(1+\Delta_R^V),$$
with phase-space factor $f$, radiative factor $(1+\delta_R')(1+\Delta_R^V)$, and $\tau_n\Gamma_n = 1$.

Under the conjecture the width and lifetime are positive and the inverse-lifetime identity holds. The hypothesis is that the model couplings enter the standard rate law unchanged; the phase space $f$ (bare, or with the Behrens–Bühring Coulomb factor) and the radiative factor (outer $\delta_R'$ and inner $\Delta_R^V$, Czarnecki–Marciano–Sirlin 2018) are inputs of the rate law, not of the model. Without the radiative factor the law is the tree-level law, not the standard one (owner card 2026-12-04).

Lean: class `NeutronLifetimeWeakBridgeClass` and theorem `neutron_lifetime_weak_bridge_derived` in [`WeakDecayKMSPassivityAndCouplings.lean`](../lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean).
