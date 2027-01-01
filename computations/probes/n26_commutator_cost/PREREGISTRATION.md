# Pre-registration — N26: is the Borromean word the cheapest zero-linking three-strand body, colour by colour?

Bean `qou-p9vd`. Owner card tap 2026-12-31 (relayed): "A Proof first (Recommended)" — look for a
proof that one word is cheaper in every colour; compute the full sum only if that fails; it would
not derive the whole dictionary. Committed before the comparison below is run.

## Question

`rem:constituent-rule-details` exhibits a 12-crossing, zero-linking, depth-two word that at
q = 1.11 lies closer to the vacuum than the Borromean word in colour 1 of the colour–fidelity chart,
and says the sum over all colours was not computed. Does the same order hold in every colour?

## Fixed in advance

- **Words (no others, now or later).**
  - B = (σ₀σ₁⁻¹)³, the Borromean word.
  - W₁₂ = σ₀² σ₁⁻¹ σ₀ σ₁⁻¹ σ₀ σ₁⁻² σ₀ σ₁⁻¹ σ₀ σ₁⁻¹, as printed in the block (12 crossings).
- **One definition for both.** The centre-averaged chart of `def:mass-tower-colour-fidelity`:
  x_k(W) = J_k(W)² / ([k+1]³ · Σ_J [J+1] t_J²/d_J), t_J the trace of W on the multiplicity space
  M_J of V_k^{⊗3}, computed by `computations/mtower_fusion_engine.py::centre_fidelity` (fusion basis,
  q-6j, arb balls, 360 bits). Same framing normalisation (the engine's unframed J) and same
  normalisation for both words. The chart is a braid-class invariant, so the presentation of each
  word does not matter.
- **What is compared.** x_k(W₁₂) against x_k(B) for k = 1, …, 12. The slot function f is increasing,
  so in colour k the word with the larger x_k has the cost nearer the vacuum (smaller |f(x_k) − f(1)|).
  The weights w_k are positive and the same for both words.
- **Values of q.** q = 1.11 (the value the block quotes), and the proton pin q₀ loaded by
  `_li_2_q_util.load_q_50dps`. Nothing is fitted; no measured mass enters.
- **Convergence.** Not at issue: x_k ∈ (0, 1], 0 ≤ f(1) − f(x_k) ≤ f(1), Σ_k w_k = [2]_q² (stated in
  the definition block; tail bound in `QOU/MassTheory/MTower/ColourTailBound.lean`).

## What counts as an answer

- **Step A (this registration): the sign pattern.** If the arb balls separate and
  x_k(W₁₂) > x_k(B) for every k = 1..12 at both q, the pattern is "same order in every computed
  colour"; a proof for all k is then sought (asymptotics in k or a structural bound). If the order
  flips at some k, no colour-by-colour bound exists: report the colour, and the all-colour sum needs
  its own registration (step B) with a proved tail bound.
- Balls that overlap are reported as undecided, not as equal.
- A check that the engine reproduces the block's colour-1 statement (the deviation of the trace on
  the two-dimensional block from 2: 0.0011 against 0.0058 at q = 1.11) is part of the run; a
  mismatch is reported and stops the comparison.
- Whatever the outcome it is reported, including a result that favours neither reading.

## Scope

This compares two words in one chart. It does not derive the commutator rule, the zero-linking
premise or the dictionary. A computed sign pattern for k ≤ 12 is an evaluation, scope (a), not a
proof for all colours.
