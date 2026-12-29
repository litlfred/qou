import QOU.Transcendental.Observations.BianeConcentration

/-!
# Biane's class `Fⁿ_{c,δ}` without roots of `q`

The two estimates in the definition of the class have the factor `q^{-l/2}`. Both sides of each
estimate are nonnegative, so it is equivalent to its square, and `(q^{-l/2})² q^l = 1`.

Archimedean step: T1 inF_iff_squared

-- Ref: [biane2000] arXiv:math/0006111, Definition 1.3
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Equiv (Perm)

/-- **Biane's definition of approximate factorization, squared.** Let `q ≥ 1`, `c_l ≥ 0` and
`δ ≥ 0`. A complex function `ψ` on `S_q` is in the class `Fⁿ_{c,δ}` exactly when it is central,
positive definite, `ψ(1) = 1`, `|ψ(ρ)|² q^l ≤ c_l²` for every `ρ` with `|ρ| = l ≤ n`, and
`|ψ(ρσ) - ψ(ρ) ψ(σ)|² q^l ≤ δ²` for all `ρ`, `σ` with disjoint supports and `|ρσ| = l ≤ n`.

Cited result: arxiv-math-0006111v2#definition:1.3 -/
-- Ref: [biane2000] Definition 1.3
theorem inF_iff_squared (n : ℕ) {c : ℕ → ℝ} {δ : ℝ} (hc : ∀ l, 0 ≤ c l) (hδ : 0 ≤ δ) {q : ℕ}
    (hq : 0 < q) (ψ : Perm (Fin q) → ℂ) :
    InF n c δ ψ ↔ IsNormalizedCentralPosDef ψ ∧
      (∀ ρ, cycleLength ρ ≤ n →
        ‖ψ ρ‖ ^ 2 * (q : ℝ) ^ cycleLength ρ ≤ c (cycleLength ρ) ^ 2) ∧
      ∀ ρ σ : Perm (Fin q), ρ.Disjoint σ → cycleLength (ρ * σ) ≤ n →
        ‖ψ (ρ * σ) - ψ ρ * ψ σ‖ ^ 2 * (q : ℝ) ^ cycleLength (ρ * σ) ≤ δ ^ 2 := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have key : ∀ (w : ℂ) (b : ℝ) (l : ℕ), 0 ≤ b →
      (‖w‖ ≤ b * (q : ℝ) ^ (-(l : ℝ) / 2) ↔ ‖w‖ ^ 2 * (q : ℝ) ^ l ≤ b ^ 2) := by
    intro w b l hb
    have hp : (0 : ℝ) < (q : ℝ) ^ (-(l : ℝ) / 2) := Real.rpow_pos_of_pos hq' _
    have h1 : ((q : ℝ) ^ (-(l : ℝ) / 2)) ^ 2 * (q : ℝ) ^ l = 1 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hq'.le, ← Real.rpow_natCast, ← Real.rpow_add hq']
      norm_num
    have hl : (0 : ℝ) < (q : ℝ) ^ l := pow_pos hq' l
    rw [← pow_le_pow_iff_left₀ (norm_nonneg w) (mul_nonneg hb hp.le) two_ne_zero, mul_pow,
      ← mul_le_mul_iff_left₀ hl, mul_assoc, h1, mul_one]
  exact and_congr Iff.rfl (and_congr
    (forall_congr' fun ρ => forall_congr' fun _ => key _ _ _ (hc _))
    (forall_congr' fun ρ => forall_congr' fun σ => forall_congr' fun _ => forall_congr' fun _ =>
      key _ _ _ hδ))

end QOU.Observations.BianeConcentration
