# Preregistration: which network the aether is, and its shunt m² (2026-12-07)

Owner "Go" 17:43:34Z on the offer in thread "Give the nuclear model its own length". Committed before any code below runs.
Not blind: I know m² = [2]_q − 2 (colour ladder, `MassiveKenyonChain.mass_sq`), the ruled a/d = 1/3, and q₀.

Corpus first: the aether is a categorical object A (`def:aether-parameter`, intro-substrate-parameter); no block identifies
it with a graph. The networks the corpus does carry: the colour ladder (A_∞ fusion graph of U_q(sl₂), sites = colour
levels, `rem:colour-tower-ladder`, `colour-ladder-massive-kenyon-chain`) and the nucleon FCC lattice (binding).

Fact used (to be proved in Lean, ring-first): on a chain with hop weight 1 and shunt m², a geometric profile tⁿ solves the
source-free equation iff t² − (2 + m²)t + 1 = 0, i.e. m² = t + t⁻¹ − 2. So a shunt fixes the decay per hop and back.

Readings and predictions:
- **R1 colour ladder.** Hop = one colour level, t = q, m² = [2] − 2 (derived in the corpus). Prediction: consistent; it
  carries no length, so it says nothing about the nuclear spacing.
- **R2 nucleon lattice, same per-hop rule.** Hop = one nucleon spacing d, t = q₀. Then the bond range in units of d is
  1/ln q₀. Prediction: **fails** against the ruled a/d = 1/3 (it gives about 9.6, a factor near 29).
- **R3 nucleon hop = n colour levels.** t = qⁿ with n = d/a·... fixed by the ruled pair bond e^{−2r/λ̄}: per spacing the
  bond falls by e^{−3}, so n = 3/ln q₀. Prediction: n is **not** within 0.05 of an integer, so no integer count of colour
  levels per nucleon spacing reproduces the ruled range.
- **R4 sl₃ fusion graph (colour).** By the same Perron-value rule the shunt would be [3] − 3 = (q − q⁻¹)². Recorded as an
  algebraic identity only; its hop is a colour weight, again with no length. Prediction: no length follows.

Nothing is wired. Any identification of the aether with a network stays a named choice for the owner.
