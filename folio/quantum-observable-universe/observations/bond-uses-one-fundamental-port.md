**Backup, retired 2026-12-04 (owner card "Retire W6 to a backup").** With six ports per nucleon and one port per bond, the complete graph $K_5$, $K_6$ and $K_7$ fit, which contradicts the corpus reading of ${}^4\mathrm{He}$ as exact saturation of $K_4$ with one strand pair per bond (`strand_pair_stops_at_four`, `one_port_admits_seven` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean)). Kept as a documented alternative only; its row is not scored.

**Conjecture (W6).** Each nuclear bond uses one of the six fundamental ports of the baryon density web, so a nucleon of degree $d$ gives each bond the share $\min(1, 6/d)$.

Production uses one conjugate strand pair per bond, which is the share $\min(1, 3/d)$ of the three-strand port cap. Under W6 a nucleon of degree at least six gives each bond exactly twice the production share, and nucleons of degree at most three are unchanged; both are proved. Which port count a bond uses is not derived.

Lean: class `BondUsesOneFundamentalPort` and theorems `share_of_W6`, `share_eq_two_mul_cap3Strand_of_W6` in [`BondFundamentalPortConjecture.lean`](../lean/QOU/Nuclear/BondFundamentalPortConjecture.lean).

**Valence-rule obstruction (2026-12-05).** The corpus valence rule (out − in ≡ 0 mod 3 at a node) makes a single strand between two nodes non-neutral, so a two-body bond is at least a conjugate pair; with one strand per bond, $K_4$ has no neutral orientation while $K_3, K_5, K_7$ do. Lean: [`BondPortNeutrality.lean`](../lean/QOU/Nuclear/BondPortNeutrality.lean); audit `docs/audits/2026-12-05-bond-port-count-valence-rule.md`.
