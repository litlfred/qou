All statements are proved in `PionKaonMassLaws` by ring identities.

*Content.* Adding the $K^0$ and $K^+$ laws and substituting the strange ratio and the two pion laws gives the
relation (`Laws.relation`). Conversely, with $2$ a unit, take $B = 1$, $\Delta = p_+ - p_0$ and solve the three remaining
linear equations for $m_u, m_d, m_s$ (`laws_iff`). With $\varepsilon$ free, the relation can be solved for $\varepsilon$ when
$p_+ - p_0$ is a unit (`laws_free_share`). Without the strange ratio, every four masses fit for every $\varepsilon$
(`laws_without_ratio`).

*Form.* Reading at $q^{-1}$ swaps the two strands (`pair_conj`). Comparing coefficients of $a$ and $b$ in
$S_q(a, b) = B(a + b)$ gives $q - q^{-1} = 0$, and conversely (`pair_form_iff`). Adding the two readings symmetrises the
coefficients (`pair_even_form`). The separation of the pions is `pair_split`. The general mechanism is `form_of_even`:
a mass $\alpha a + \beta b$ that is invariant under the antiparticle reading and bar-even has $\beta = \alpha$.

*Word.* With $k_+ = p_+$ and $k_0 = p_0$, the relation gives $(\rho + 1)p_0 + \varepsilon(p_+ - p_0) = p_+ + p_0$, which the order
hypotheses contradict (`word_mass_refutes`).

*Addend.* Substitute $k_+ = r\,p_+ + e$ into the laws (`addend_eq`). The sign statements are `share_gt_core` and
`addend_neg_of_dashen`. With $t = q + q^{-1}$, $[2] = t$, $[3] = t^2 - 1$ and $[4] = t^3 - 2t$, the comparison of the shares with
the core is a polynomial inequality for $t \ge 2$ (`core_gt_shares`). Combining `share_gt_core` with `core_gt_shares` excludes the
three shares.
