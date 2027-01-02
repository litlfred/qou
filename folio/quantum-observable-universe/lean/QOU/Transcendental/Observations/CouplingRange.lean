import QOU.Observations.CouplingNotFixedByAxioms
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FunProp

set_option autoImplicit false

/-!
# Before `q` is calibrated, every real inverse coupling above `90` occurs

`exists_model_inverseCoupling_eq`: for every real `c > 90` some model of the axioms of a quantum
observable universe has `q · [9] · [10] = c`, with `q = s ^ k` the chosen power (`k ≥ 1`) of its
twist scalar `s > 1`. With `inverseCoupling_ge` the values are exactly the reals above `90`.

This is where the order completeness of `ℝ` is used (intermediate values); the algebra is in
`QOU.Observations.CouplingNotFixedByAxioms`.

Archimedean step: T2 `exists_model_inverseCoupling_eq` (intermediate value theorem).
-/

namespace QOU.Transcendental.Observations.CouplingRange

open QOU.Observations.CouplingNotFixedByAxioms
open QStep (qIntSym)

/-- **Every real `c > 90` is the inverse coupling of some model of the axioms**, because the
inverse coupling is continuous in the twist scalar `s ≥ 1`, is `90` at `s = 1`, and exceeds `s`. -/
theorem exists_model_inverseCoupling_eq (k : ℕ) (hk : k ≠ 0) (c : ℝ) (hc : 90 < c) :
    ContinuousOn (fun s : ℝ => inverseCoupling (s ^ k) (s⁻¹ ^ k)) (Set.Icc 1 c) ∧
    ∃ Q : QOU.QuantumObservableUniverse.{1, 0, 0} ℝ, 1 < Q.twistScalar ∧
      inverseCoupling (Q.twistScalar ^ k) (Q.twistScalarInv ^ k) = c := by
  let g : ℝ → ℝ := fun s => inverseCoupling (s ^ k) (s⁻¹ ^ k)
  have h1c : (1 : ℝ) ≤ c := by linarith
  have hcont : ContinuousOn g (Set.Icc 1 c) := by
    have hinv : ContinuousOn (fun s : ℝ => s⁻¹) (Set.Icc 1 c) :=
      continuousOn_inv₀.mono fun s hs => (one_pos.trans_le hs.1).ne'
    simp only [g, inverseCoupling, qIntSym]
    fun_prop
  have hg1 : g 1 = 90 := by
    simp [g, inverseCoupling, qIntSym]; norm_num
  have hgc : c ≤ g c := by
    have h0 : (0 : ℝ) < c := by linarith
    have hge := inverseCoupling_ge (pow_nonneg h0.le k) (pow_nonneg (inv_nonneg.2 h0.le) k)
      (by rw [← mul_pow, mul_inv_cancel₀ h0.ne', one_pow])
    have := le_self_pow₀ h1c hk
    change c ≤ inverseCoupling (c ^ k) (c⁻¹ ^ k)
    linarith
  obtain ⟨s, hs, hsc⟩ := intermediate_value_Icc h1c hcont ⟨hg1 ▸ hc.le, hgc⟩
  have hs1 : 1 < s := lt_of_le_of_ne hs.1 (by rintro rfl; linarith [hg1.symm.trans hsc])
  obtain ⟨Q, e1, e2⟩ := exists_model_twistScalar (admissible_of_one_lt hs1
    (mul_inv_cancel₀ (one_pos.trans hs1).ne')
    (IsUnit.mk0 _ (sub_pos.2 ((inv_lt_one_of_one_lt₀ hs1).trans hs1)).ne')
    (IsUnit.mk0 _ (by norm_num)))
  exact ⟨hcont, Q, e1 ▸ hs1, by rw [e1, e2]; exact hsc⟩

end QOU.Transcendental.Observations.CouplingRange
