import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ContDiffCirc
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# A smooth half phase near a point where a function is not zero

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_half_phase
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

/-- **A smooth half phase.** A smooth function `G` on an open set `O` with `G p ≠ 0` has a smooth square root of its phase on a neighbourhood. -/
theorem exists_half_phase {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {O : Set E} (hO : IsOpen O) {G : E → ℂ}
    (hG : ContDiffOn ℝ (⊤ : ℕ∞) G O) {p : E} (hp : p ∈ O) (h0 : G p ≠ 0) :
    ∃ U ⊆ O, IsOpen U ∧ p ∈ U ∧ ∃ v : E → Circle, ContDiffOn ℝ (⊤ : ℕ∞) (fun q => (v q : ℂ)) U ∧ ∀ q ∈ U, (v q : ℂ) ^ 2 * ‖G q‖ = G q ∧ G q ≠ 0 := by
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (G p) two_pos
  have hc0 : c ≠ 0 := fun e => h0 (by rw [← hc, e]; ring)
  let H : E → ℂ := fun q => G q * (G p)⁻¹
  have hH : ContDiffOn ℝ (⊤ : ℕ∞) H O := hG.mul contDiffOn_const
  let U : Set E := O ∩ H ⁻¹' {z | 0 < z.re}
  have hU : IsOpen U := hH.continuousOn.isOpen_inter_preimage hO (isOpen_lt continuous_const Complex.continuous_re)
  have hH0 : ∀ q ∈ U, H q ≠ 0 := fun q hq e => by
    have h1 : 0 < (H q).re := hq.2
    rw [e] at h1; exact lt_irrefl _ h1
  let f : E → ℂ := fun q => c * Complex.exp (Complex.log (H q) / 2)
  have hf : ContDiffOn ℝ (⊤ : ℕ∞) f U := by
    refine contDiffOn_const.mul (ContDiffOn.cexp (ContDiffOn.div_const (fun q hq => ?_) 2))
    have h1 : ContDiffAt ℝ (⊤ : ℕ∞) Complex.log (H q) := (Complex.contDiffAt_log (.inl hq.2)).restrict_scalars ℝ
    exact h1.comp_contDiffWithinAt q ((hH.mono inter_subset_left) q hq)
  have hf0 : ∀ q, f q ≠ 0 := fun q => mul_ne_zero hc0 (Complex.exp_ne_zero _)
  have hf2 : ∀ q ∈ U, f q ^ 2 = G q := fun q hq => by
    show (c * _) ^ 2 = _
    rw [mul_pow, hc, ← Complex.exp_nat_mul, Nat.cast_ofNat, mul_div_cancel₀ _ (two_ne_zero' ℂ), Complex.exp_log (hH0 q hq), mul_comm,
      inv_mul_cancel_right₀ h0]
  refine ⟨U, inter_subset_left, hU, ⟨hp, ?_⟩, fun q => circ (f q), contDiffOn_circ hf fun q _ => hf0 q, fun q hq => ⟨?_, ?_⟩⟩
  · show 0 < (G p * (G p)⁻¹).re
    rw [mul_inv_cancel₀ h0]; exact one_pos
  · exact circ_sq (r := 1) (hf0 q) zero_le_one (by rw [Complex.ofReal_one, one_mul, hf2 q hq])
  · rw [← hf2 q hq]; exact pow_ne_zero 2 (hf0 q)

end QOU.HyperbolicVolume.Neumann
