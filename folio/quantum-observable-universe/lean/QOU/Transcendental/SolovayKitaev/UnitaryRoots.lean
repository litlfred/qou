import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Unitary
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Instances
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Isometric
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Spectrum

/-!
# Roots of a unitary with finite spectrum

Apply the function `z ↦ exp (i arg z / n)` to the unitary. On a finite spectrum every function is
continuous, so the branch cut of the argument does no harm.

Archimedean step: T3 `exists_near_one_prod_eq`
-/

namespace QOU.InformationTheory

/-- A unitary with finite spectrum is a power of a unitary as near to the identity as one likes. -/
theorem exists_near_one_prod_eq {A : Type*} [CStarAlgebra A] {u : A} (hu : u ∈ unitary A)
    (hfin : (spectrum ℂ u).Finite) {r : ℝ} (hr : 0 < r) :
    ∃ (n : ℕ) (v : unitary A), ‖(v : A) - 1‖ ≤ r ∧ (v : A) ^ n = u := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * Real.pi / r + Real.pi)
  have hp := Real.pi_pos
  have hn1 : 2 * Real.pi / r < n := by linarith
  have hn2 : Real.pi < n := lt_of_le_of_lt (by linarith [show 0 ≤ 2 * Real.pi / r by positivity]) hn
  have hn0 : (0 : ℝ) < n := hp.trans hn2
  have : IsStarNormal u := ⟨by rw [Commute, SemiconjBy, (unitary.mem_iff.1 hu).1, (unitary.mem_iff.1 hu).2]⟩
  let f : ℂ → ℂ := fun z => Complex.exp (Complex.I * ((z.arg / n : ℝ) : ℂ))
  have hf : ContinuousOn f (spectrum ℂ u) := hfin.continuousOn f
  have hf1 : ∀ z, ‖f z - 1‖ ≤ r := by
    intro z
    have h1 : ‖Complex.I * ((z.arg / n : ℝ) : ℂ)‖ = |z.arg| / n := by
      rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs, abs_div,
        abs_of_pos hn0]
    have h2 := Complex.abs_arg_le_pi z
    refine (Complex.norm_exp_sub_one_le (by rw [h1, div_le_one hn0]; linarith)).trans ?_
    rw [h1, ← mul_div_assoc, div_le_iff₀ hn0]
    rw [div_lt_iff₀ hr] at hn1
    linarith
  have hv : cfc f u ∈ unitary A := by
    rw [cfc_unitary_iff f u]
    intro z _
    simp only [f]
    rw [Complex.star_def, ← Complex.exp_conj, ← Complex.exp_add]
    simp
  refine ⟨n, ⟨cfc f u, hv⟩, ?_, ?_⟩
  · change ‖cfc f u - 1‖ ≤ r
    rw [← cfc_const_one ℂ u, ← cfc_sub f (fun _ => 1) u]
    exact norm_cfc_le hr.le fun z _ => hf1 z
  · change cfc f u ^ n = u
    rw [← cfc_pow f n u]
    conv_rhs => rw [← cfc_id ℂ u]
    refine cfc_congr fun z hz => ?_
    have hz1 : ‖z‖ = 1 := by
      simpa using spectrum.subset_circle_of_unitary hu hz
    simp only [f, id]
    rw [← Complex.exp_nat_mul]
    have : (n : ℂ) * (Complex.I * ((z.arg / n : ℝ) : ℂ)) = z.arg * Complex.I := by
      have : (n : ℂ) ≠ 0 := by exact_mod_cast hn0.ne'
      push_cast; field_simp
    rw [this]
    have := Complex.norm_mul_exp_arg_mul_I z
    rwa [hz1, Complex.ofReal_one, one_mul] at this
end QOU.InformationTheory
