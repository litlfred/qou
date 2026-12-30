After the $\sigma$-bond framework is assembled, there remain 6 unpaired electrons, one from each carbon's $2p_z$ orbital. [The proposition on the threading link](#prop:benzene-threading-emergence) compares the ways of placing them.

| Configuration | Braid structure | Crossings in the word |
|:-------------|:---------------|:----------------|
| Kekulé: 3 alternating double bonds | 3 localised $\pi$ pairs | $3 \times 2 = 6$ |
| Dewar: 2 double bonds and 1 bond across the ring | 3 localised $\pi$ pairs | 6, up to conjugation |
| :refterm[Threading link]{#threading-link} $T(2, 6)$ | Non-local torus link | $2 \times 5 = 10$ |

The number of crossings is not what decides. $T(2,6)$ has the smaller trace because removing a strand from it costs a factor $\mathrm{tr}(\sigma^{-1})$, which is small, while removing a strand from a localised pair costs a factor $\mathrm{tr}(\sigma^{-2})$, which is close to $1$. The two localised arrangements differ by a braid, so they have the same $\Phi_1$:

$$
  \Phi_1^{T(2,6)} < \Phi_1^{\text{Kekulé}} = \Phi_1^{\text{Dewar}}
$$

The difference is read as the resonance stabilisation of benzene:

$$
  E_{\mathrm{res}} = \alpha \bigl(
    \Phi_1^{\text{Kekulé}} - \Phi_1^{T(2,6)}
  \bigr),
$$

where the energy scale $\alpha$ is chosen, not derived. The proposition gives its sign, $E_{\mathrm{res}} > 0$ for $\alpha > 0$.

The observed resonance energy is $\approx 1.56 \;\mathrm{eV}$ ({{ qou.computations.molecular-experimental-refs.data.benzene_resonance_kcal | precision: 2 }} kcal/mol).
