*Let $R$ be a commutative ring and $B, m_u, m_d, m_s, \Delta, \kappa \in R$. Take as squared meson masses*

$$
  M^2_{\pi^0} = B(m_u + m_d), \quad M^2_{\pi^\pm} = B(m_u + m_d) + \Delta, \quad M^2_{K^0} = B(m_d + m_s), \quad M^2_{K^\pm} = B(m_u + m_s) + \kappa\Delta .
$$

1. *$(M^2_{K^0} - M^2_{K^\pm}) - (M^2_{\pi^0} - M^2_{\pi^\pm}) = B(m_d - m_u) - (\kappa - 1)\Delta$.*
2. *Let $B = 1$ and $\delta \in R$. Replacing $(m_d, \kappa)$ by $(m_d + \delta\Delta,\ \kappa + \delta)$ leaves $M^2_{\pi^0} - M^2_{\pi^\pm}$ and $M^2_{K^0} - M^2_{K^\pm}$ unchanged and adds $\delta\Delta$ to $m_d - m_u$.*
3. *Replacing $(m_u, m_d)$ by $(m_u + s, m_d + s)$ leaves $m_d - m_u$ unchanged and adds $2s$ to $m_u + m_d$. If $\alpha\alpha' = 1$, replacing $(B, m_u + m_d)$ by $(\alpha B, \alpha'(m_u + m_d))$ leaves $B(m_u + m_d)$ unchanged; with $m_d - m_u$ held fixed it adds $(\alpha' - 1)(m_u + m_d)$ to $2m_u$.*
4. *If a nucleon splitting is written as $3(m_n - m_p) = a - k$ with a strong part $a$ and an electromagnetic part $k$, then $(a + \delta, k + \delta)$ gives the same splitting for every $\delta$.*

So the two meson splittings determine $B(m_d - m_u)$, and the one nucleon splitting determines its strong part $a$, only after $\kappa$, or $k$, is known from elsewhere. Dashen's theorem supplies $\kappa = 1$ at leading order in the chiral expansion \cite{dashen1969}, and then item 1 reads $B(m_d - m_u)$ off the measured masses. Item 3 says that a pion mass fixes only the product $B(m_u + m_d)$, so it does not give the two quark masses separately unless the condensate scale $B$ is known.

> **Scope.** The mass formulas are the leading-order formulas of chiral perturbation theory, as in [the strange-quark ratio](#prop:strange-ratio-from-kaon-pion-core), with an electromagnetic shift added. They are assumed, not derived. In item 2 all four squared masses increase by $\delta\Delta$, and only the splittings are fixed. No value of $\kappa$ is derived. The corresponding premise class in the Lean development only records, for given numbers, that the pion difference is $-\Delta$ and that item 1 holds. It does not fix $\kappa$, and no instance is declared. The masses here are current-quark masses. The dressed masses of the model are different quantities: under [the flavor-split identification](#meqou-standard-model:ident:flavor-split-aether-mass) and the pair skein formula, their split has the numerator $(q - 1)^2(q^4 - 1)(q^2 + 1)$, which vanishes at $q = 1$ and is positive for $q > 1$ (`conventionDDressedSplit_at_one_and_pos_of_gt_one`), and it does not determine $m_d - m_u$.
