/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.Realisation.BoseFromQSymmetric
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity

/-!
# The two-loop slot needs exactly one Bose mode

A thermal line whose log-trace has weights `cₙ` gives the slot
`Σ cₙ (1 − q^{−2n}) / n³` (`modeSlot`). One Bose mode, `cₙ = 1`, gives `Δ_{B₃}`. The quantum plane,
whose weights are forced to `cₙ = 2` by its graded ranks, gives `2 Δ_{B₃}`; one Fermi mode gives
less than `Δ_{B₃}`. For `q > 1` the last two contradict the two-loop conjecture. So the conjecture
needs a line with one Bose mode, and the statistics alone do not supply the count.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Transcendental.BoseFromQSymmetric
open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- The thermal slot of a line with log-trace weights `c`. -/
noncomputable def modeSlot (c : ℕ → ℤ) (q : ℝ) : ℝ :=
  ∑' n : ℕ, (c (n + 1) : ℝ) * ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3)

theorem modeSlot_bose (q : ℝ) : modeSlot (fun _ => 1) q = deltaB3 q := by
  simp [modeSlot, deltaB3]

/-- **The quantum plane gives twice the defect**, for any weights that fit its graded ranks. -/
theorem modeSlot_qplane {R : Type*} [CommRing R] [Nontrivial R] (r : R) {c : ℕ → ℤ}
    (h : NewtonLog c (fun k => (QuantumPlane.gradedRank r k : ℤ))) (q : ℝ) :
    modeSlot c q = 2 * deltaB3 q := by
  unfold modeSlot deltaB3
  rw [← tsum_mul_left]
  congr 1; funext n
  rw [qplane_weights_eq_two r h n]; norm_num

/-- **One Fermi mode gives less than the defect.** -/
theorem modeSlot_fermi_lt {q : ℝ} (hq : 1 < q) :
    modeSlot (fun n => (-1) ^ (n + 1)) q < deltaB3 q := by
  have hs := deltaB3_summable hq.le
  have hnn := deltaB3_term_nonneg hq.le
  have habs : ∀ n : ℕ, |(((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ)| = 1 := fun n => by
    push_cast; rw [abs_pow, abs_neg, abs_one, one_pow]
  have hle : ∀ n : ℕ, (((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ) *
      ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3) ≤
      (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := fun n =>
    mul_le_of_le_one_left (hnn n) ((le_abs_self _).trans (habs n).le)
  have hsf : Summable fun n : ℕ => (((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ) *
      ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3) := by
    refine Summable.of_norm_bounded hs (fun n => ?_)
    rw [Real.norm_eq_abs, abs_mul, habs, one_mul, abs_of_nonneg (hnn n)]
  refine hsf.tsum_lt_tsum (i := 1) hle ?_ hs
  have hu : (q ^ 2)⁻¹ ^ (1 + 1) < 1 := by
    apply pow_lt_one₀ (by positivity) _ (by norm_num)
    exact inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq (by norm_num))
  have hp : 0 < (1 - (q ^ 2)⁻¹ ^ (1 + 1)) / ((1 + 1 : ℕ) : ℝ) ^ 3 :=
    div_pos (by linarith) (by positivity)
  norm_num at hp ⊢
  linarith

/-- **The two-loop conjecture fixes the mode content.** If the slot of a line with weights `c`
satisfies the same fixed-point equation as the conjecture, its value is `Δ_{B₃}`. In particular the
quantum plane and a single Fermi mode are excluded. -/
theorem formC_excludes_two_modes_and_fermi {q α : ℝ} (hC : FormCPinned q α) :
    (∀ {R : Type*} [CommRing R] [Nontrivial R] (r : R) {c : ℕ → ℤ},
      NewtonLog c (fun k => (QuantumPlane.gradedRank r k : ℤ)) →
        ¬ AlphaEmTwoLoopBlochSchwingerClass q (modeSlot c q) α) ∧
    ¬ AlphaEmTwoLoopBlochSchwingerClass q (modeSlot (fun n => (-1) ^ (n + 1)) q) α := by
  have hq : 1 < q := hC.one_lt_q
  refine ⟨fun r c hc h => ?_, fun h => ?_⟩
  · have e := delta_unique h hC
    rw [modeSlot_qplane r hc] at e
    have := deltaB3_pos hq
    linarith
  · exact (modeSlot_fermi_lt hq).ne (delta_unique h hC)

end QOU.Archimedean.FormCTwoLoopIndependence
