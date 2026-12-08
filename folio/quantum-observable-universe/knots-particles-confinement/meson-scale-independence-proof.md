**Proof.** A ratio does not change when numerator and denominator are multiplied by the same factor. So any condition that speaks only of ratios is blind to a common rescaling of all the masses, and rescaling moves $m_\pi$.

*Ratio conditions without division.* A condition $m_i/m_j = a/b$ is the same as the relation $b\, m_i = a\, m_j$, which needs no division and makes sense over any commutative ring. Each Hecke character ratio fixed by adding crossings to the meson word is a condition of this form.

*Rescaling.* Multiply every mass by the same $c$. Both sides of $b\, m_i = a\, m_j$ are multiplied by $c$, so the relation still holds (`RatioConstraint.Holds.smul`). If $c > 0$ and every mass is positive, every rescaled mass $c\, m_i$ is positive too (`ratio_rescale`).

*A different pion mass.* Take $c = 2$. The rescaled assignment satisfies every ratio condition that $m$ satisfies and has pion mass $2 m_\pi$. If $2 m_\pi = m_\pi$, then $m_\pi = 0$, which is impossible for a positive mass. So two positive assignments satisfy the same ratio conditions and differ in $m_\pi$, and the conditions do not determine it (`meson_scale_independence`). $\square$
