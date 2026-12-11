# Gluon colour block: ψ-breaker search, pre-registration

Owner, verbatim: *"Meson = Hopf (Rec.),Seek swap-breaker"* (#10757). Background: H₄(q) has two 3×3 blocks, (3,1) and
(2,1,1), which ψ: T_s ↦ h − T_s = −T_s⁻¹ swaps (#10726). Any ψ-breaker found here is a candidate and goes to the owner
on a card. Nothing is adopted.

## Candidates (fixed here)

- **B1, the mass trace (convention D, already ruled).** τ factors through Temperley–Lieb (f10j / f9d register). TL is
  the image of H_n in End((ℂ²)^{⊗n}) under the corpus generator S, which is q on v₊v₊ and v₋v₋ with the block
  [[0,1],[1,h]] (f18b Lean `S_eq_quasiR`).
  - Prediction: that representation kills every block with ≥ 3 rows, so it kills e_(2,1,1) and keeps e_(3,1).
  - Test: the image of each H₄ central idempotent under S^{⊗} (16×16, exact, q = 2), with its rank and its quantum
    trace weight.
- **B2, the ψ-image generator S′ = h − S.** Prediction: it kills (3,1) and keeps (2,1,1). So the selection is exactly
  the choice of S vs ψ(S). F18d showed that choice is R vs R₂₁⁻¹, i.e. P+ (already adopted).
- **B3, the canonical trace τ₀ (z = 0).** It is ψ-invariant up to bar, so it is not expected to break the swap.
  Report its block weights 1/Schur(λ) for (3,1) and (2,1,1).

## Decision rule

If B1 and B2 hold exactly, the block choice is reported as DERIVED from the existing rulings (the corpus generator,
convention D and P+), conditional on the reading "the octet must be visible to the mass trace". That reading is a
named principle for the card. Otherwise, report what each candidate does.
