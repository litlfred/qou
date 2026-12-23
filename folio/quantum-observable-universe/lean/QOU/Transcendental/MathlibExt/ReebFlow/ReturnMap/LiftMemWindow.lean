import MathlibExt.ReebReturnMap
import QOU.Transcendental.MathlibExt.ReebFlow.Flow.EqOfReparam
import QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsCurve

/-!
# Orbits of a Reeb flow on the 3-sphere that follow a prescribed sequence of points in the plane

`L` is a finite list of smooth functions with compact support on the plane, `M` a radius. `exists_reeb`
gives a contact form on the 3-sphere whose Reeb flow returns to a disc with the composition of the flows of
the list as return map: a sequence of points `P 0, P 1, …` in which `P (k+1)` is reached from `P k` by the
flows of the list is followed by one orbit, and this orbit enters the open set `window N O` exactly when
some `P k` is in `O`.

Step 1 of 7 of `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap`: one archimedean step per module.

Archimedean step: T3 lift_mem_window
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- The point of the sphere over the point `p / N` of the disc. -/
def base (N : ℕ) (p : ℝ × ℝ) : E := Perturbation.lift 0 (toC ((N : ℝ)⁻¹ • p))

theorem lift_mem_window {N : ℕ} {O : Set (ℝ × ℝ)} {θ : ℝ} {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) :
    Perturbation.lift θ Z ∈ window N O ↔ 1 / 2 < Real.cos θ ∧ ((N : ℝ) * Z.re, (N : ℝ) * Z.im) ∈ O := by
  have hs : 0 < √(1 - normSq Z) := Real.sqrt_pos.2 (pos_of_le h)
  set s := √(1 - normSq Z) with hs'
  have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have h1 : ‖(s : ℂ) * cexp (θ * I)‖ = s := by
    rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_eq_abs, abs_of_pos hs]
  have h2 : cexp (θ * I) * conj (cexp (θ * I)) = 1 := by
    rw [mul_conj, normSq_exp]; simp
  have h3 : Z * cexp (θ * I) * conj ((s : ℂ) * cexp (θ * I)) / (s : ℂ) = Z := by
    rw [map_mul, conj_ofReal, div_eq_iff hs0]
    linear_combination Z * s * h2
  have h4 : ((s : ℂ) * cexp (θ * I)).re = s * Real.cos θ := by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  simp only [window, Perturbation.lift, mem_inter_iff, mem_setOf_eq, mem_preimage, ← hs', h1, h3, h4]
  refine and_congr_left fun _ => ⟨fun h => ?_, fun h => ?_⟩ <;> nlinarith

end MathlibExt.SliceFlow

end
