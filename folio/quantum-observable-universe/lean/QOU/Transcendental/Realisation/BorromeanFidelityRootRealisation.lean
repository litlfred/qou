import QOU.Core.BorromeanFidelityAlgebra
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Real-place root realisation of the Borromean palindromic sextic `P12` on `(1, 2)`

Real-place intermediate-value step for `QOU.Core.BorromeanFidelityAlgebra.P12`
(tiny-Transcendental `Realisation/` layout, owner card 2026-12-04; bean `qou-tnz0`):
`P12 1 = −4 < 0 < 1393 = P12 2`, so `omegaNum` vanishes at some real `q ∈ (1, 2)`, making
`R̂ = energyNum / omegaNum²` undefined there while `x = omegaNum² / energyNum = 0`.
-/

set_option autoImplicit false

namespace QOU.MTower.NamedChoiceAttack

/-- The Markov-state numerator of the Borromean core has a real zero at some `q > 1`. -/
theorem exists_omegaNum_zero : ∃ q : ℝ, 1 < q ∧ omegaNum q = 0 := by
  have hc : ContinuousOn P12 (Set.Icc 1 2) := by
    unfold P12; fun_prop
  have h1 : P12 1 < 0 := by norm_num [P12]
  have h2 : 0 < P12 2 := by norm_num [P12]
  obtain ⟨q, hq, hz⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2) hc
    (show (0 : ℝ) ∈ Set.Icc (P12 1) (P12 2) from ⟨h1.le, h2.le⟩)
  have hq1 : 1 < q := by
    rcases hq.1.eq_or_lt with h | h
    · rw [← h] at hz; linarith
    · exact h
  refine ⟨q, hq1, ?_⟩
  rw [omegaNum_eq (by linarith), hz]
  simp

/-- At that `q` the fidelity ratio `R̂ = energyNum / omegaNum²` does not exist, while its inverse
`x = omegaNum² / energyNum` does and equals `0`. -/
theorem fidelity_ratio_undefined_x_defined :
    ∃ q : ℝ, 1 < q ∧ (¬ ∃ R : ℝ, energyNum q = R * omegaNum q ^ 2) ∧
      omegaNum q ^ 2 / energyNum q = 0 := by
  obtain ⟨q, hq, hz⟩ := exists_omegaNum_zero
  refine ⟨q, hq, ?_, by simp [hz]⟩
  rintro ⟨R, hR⟩
  have := energyNum_pos (by linarith : 0 < q)
  rw [hz] at hR
  simp at hR
  linarith

end QOU.MTower.NamedChoiceAttack
