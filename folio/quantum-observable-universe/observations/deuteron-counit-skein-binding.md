**Conjecture.** The deuteron binding is the bar-even part of the rotational tier with the counit skein carried through the whole channel word $\sigma^3$:

$$
B_d \;=\; \frac{m_e}{3}\,[3]_q[4]_q\;\nabla_{3_1}(q - q^{-1}) \;=\; \frac{m_e}{3}\,[3]_q[4]_q\,\bigl(q^2 - 1 + q^{-2}\bigr).
$$

Everything after the hypothesis is proved. In the Hecke algebra $\sigma^2 = h\sigma + 1$, $h = q - q^{-1}$, the word resolves as $\sigma^3 = h + (1 + h^2)\,\sigma$, and $1 + h^2$ is the Conway polynomial of the trefoil, so the quadratic coefficient is exactly $1$ with no higher terms. The resolution passes through the centre average $E_Z$, and it is the bar-even part of every Markov trace whose parameter is bar-invariant. The hypothesis is the step from the first-order rotational tier, which keeps only the linear counit, to the whole word. The large-colour reading $E^+/\nabla_{3_1}$ is the recorded alternative.

Lean: class `DeuteronCounitSkeinBinding` and theorems `deuteron_binding_closed_form`, `hecke_cube`, `centre_avg_cube`, `even_part_markov_barinvariant` in [`DeuteronConwaySkeinJet.lean`](../lean/QOU/MassTheory/DeuteronConwaySkeinJet.lean). Audit: [`2026-12-04-deuteron-h2-conway-skein-jet.md`](../../../docs/audits/2026-12-04-deuteron-h2-conway-skein-jet.md).
