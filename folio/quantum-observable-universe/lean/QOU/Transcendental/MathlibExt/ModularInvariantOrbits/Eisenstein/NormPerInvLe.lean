import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.PerPair

/-!
# `G₄` and `G₆` in theta nullvalues: `norm_per_inv_le`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `norm_per_inv_le`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- The bound for the summands in a vertical strip. -/
theorem norm_per_inv_le (A : ℝ) {B : ℝ} (hB : 0 < B) : ∃ C : ℝ, ∀ τ : ℂ, |τ.re| ≤ A → B ≤ τ.im →
    ∀ (k : ℕ) (v : Fin 2 → ℤ), ‖(per τ v ^ k)⁻¹‖ ≤ C ^ k * ‖v‖ ^ (-(k : ℝ)) := by
  refine ⟨(r ⟨⟨A, B⟩, hB⟩)⁻¹, fun τ h1 h2 k v => ?_⟩
  have h := summand_bound_of_mem_verticalStrip (z := ⟨τ, hB.trans_le h2⟩) (Nat.cast_nonneg k) v hB
    ⟨h1, h2⟩
  rw [Real.rpow_neg (norm_nonneg _), Real.rpow_natCast] at h
  rw [norm_inv, norm_pow, per_apply]
  refine h.trans (le_of_eq ?_)
  rw [Real.rpow_neg (r_pos _).le, Real.rpow_natCast, inv_pow]

end

end MathlibExt.ModularInvariantOrbits
