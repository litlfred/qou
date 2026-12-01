# F16s pre-registration — R-TL injectivity: TL_n(δ) → End((ℂ²)^{⊗n}) for real q > 1

Written 2026-12-01, before any computation. Owner, verbatim (relayed by the lead): *"prove R-TL as
a theorem"*. Coordinator: F20. My piece is injectivity. Standing rule: formalise first; no
fitting.

## Objects (fixed now)

- V = ℂ² (real entries suffice), e on V⊗V the corpus cup-cap (F6b engine):
  e = [[0,0,0,0],[0,q,−1,0],[0,−1,q⁻¹,0],[0,0,0,0]], with e² = [2]e. The owner's sign convention
  e′ = −e (loop −[2]) only rescales generators by −1, which does not affect injectivity.
- Uᵢ = 1^{⊗(i−1)} ⊗ e ⊗ 1^{⊗(n−i−1)}.
- TL_n has a basis of Catalan(n) reduced words; the map is the algebra hom sending the i-th
  generator to Uᵢ.

## Hypotheses and decision rules

- **H1 (n = 2, 3; Lean).** [Superseded in execution: n = 3 already merged as F12nTL.TL3_faithful (#10708); F20 conventions adopted.]** The images of the Catalan(n) basis words (n = 2: 1, U₁; n = 3:
  1, U₁, U₂, U₁U₂, U₂U₁) are linearly independent over ℝ for every real q > 0. Proof by exhibiting
  matrix entries whose minor is nonzero for q > 0. PROVEN if Lean compiles sorry-free.
- **H2 (n = 4; exact computation, Lean if it fits).** The 14 words for n = 4: compute the rank of
  the 14 × 256 coefficient matrix symbolically in q and find a 14 × 14 minor that is a nonzero
  polynomial with no root q > 1. PROVEN in Lean if it compiles; else exact sympy plus a
  stated gap.
- **H3 (general n; route, cheaper option chosen).** Markov-trace nondegeneracy via Jones–Wenzl:
  the trace form on TL_n is nondegenerate when [k]_q ≠ 0 for k ≤ n+1, and it factors through the
  representation (Markov trace = quantum trace on V^{⊗n}). So ker ρ ⊆ radical = 0. This is
  recorded as the route, with the [k]_q ≠ 0 lemma for q > 1 Lean-proved. The full Gram
  determinant is OPEN-with-route unless it fits.

Verdict per item: PROVEN / OPEN-with-route.
