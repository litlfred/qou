import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# Helicity of a field that decays like `(1 + |x|²)⁻²`

Let `A` be a field of class `C²` on `ℝ³` with `|A| ≤ C (1 + |x|²)⁻¹` and
`|curl A| ≤ C (1 + |x|²)⁻²`. Then `∫ curl A · A` is the double integral of Gauss's density
(`helicity_decay`). The compactly supported case is `helicity_eq_gauss`. It is applied to
`χ(x/n) A(x)`, and `n → ∞` by dominated convergence.

Archimedean step: T2 dominated convergence for cut-off potentials

Archimedean step: T3 `fderiv_comp_apply`. The remaining 16 statement(s) of this file are one per module in the `DecayHelicity/` chain; import `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.HelicityDecay` for all of them.

-/

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

local infixl:74 " ⨯₃ " => crossProduct

lemma fderiv_comp_apply {A : E3 → E3} {y : E3} (hA : DifferentiableAt ℝ A y) (v : E3) (k : Fin 3) :
    fderiv ℝ (fun x => A x k) y v = fderiv ℝ A y v k := by
  rw [(hasFDerivAt_pi'.1 hA.hasFDerivAt k).fderiv]; rfl

/-- The product rule `curl (f A) = f curl A + ∇f × A`. -/
lemma curl_smul {f : E3 → ℝ} {A : E3 → E3} {y : E3} (hf : DifferentiableAt ℝ f y)
    (hA : DifferentiableAt ℝ A y) :
    curl (fun z => f z • A z) y = f y • curl A y + (grad f y) ⨯₃ (A y) := by
  have h : ∀ v k, fderiv ℝ (fun z => f z • A z) y v k =
      f y * fderiv ℝ A y v k + fderiv ℝ f y v * A y k := by
    intro v k
    rw [fderiv_fun_smul hf hA]
    simp
  have hfA : DifferentiableAt ℝ (fun z => f z • A z) y := hf.smul hA
  rw [curl_eq_classical hfA, curl_eq_classical hA, cross_apply]
  simp only [h, grad]
  ext k
  fin_cases k <;> simp <;> ring


lemma norm_cross_le (u v : E3) : ‖u ⨯₃ v‖ ≤ 2 * (‖u‖ * ‖v‖) := by
  rw [pi_norm_le_iff_of_nonneg (by positivity)]
  have h : ∀ i j k l : Fin 3, ‖u i * v j - u k * v l‖ ≤ 2 * (‖u‖ * ‖v‖) := by
    intro i j k l
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul, two_mul]
    gcongr <;> exact norm_le_pi_norm _ _
  intro i
  rw [cross_apply]
  fin_cases i
  · exact h 1 2 2 1
  · exact h 2 0 0 2
  · exact h 0 1 1 0


section Cut

/-- A smooth function equal to `1` on the unit ball and to `0` outside the ball of radius `2`. -/
noncomputable def bump : ContDiffBump (0 : E3) := ⟨1, 2, one_pos, by norm_num⟩


end Cut

section Cut
variable {A : E3 → E3} {C c : ℝ}

/-- `χ(r x) A(x)`. -/
noncomputable def cut (A : E3 → E3) (r : ℝ) (x : E3) : E3 := bump (r • x) • A x


end Cut

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma grad_bump (r : ℝ) (x : E3) :
    grad (fun x : E3 => bump (r • x)) x = r • grad (bump : E3 → ℝ) (r • x) := by
  funext i
  have hb : DifferentiableAt ℝ (bump : E3 → ℝ) (r • x) :=
    (bump.contDiff (n := 1)).differentiable le_rfl _
  have h1 : HasFDerivAt (fun x : E3 => r • x) (r • ContinuousLinearMap.id ℝ E3) x :=
    (hasFDerivAt_id x).const_smul r
  have h2 := (hb.hasFDerivAt.comp x h1).fderiv
  unfold grad
  rw [show (fun x : E3 => bump (r • x)) = (bump : E3 → ℝ) ∘ fun x => r • x from rfl, h2]
  simp


end Cut

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma curl_cut (hA : ContDiff ℝ 2 A) (r : ℝ) (x : E3) :
    curl (cut A r) x = bump (r • x) • curl A x + (r • grad (bump : E3 → ℝ) (r • x)) ⨯₃ (A x) := by
  have hb : DifferentiableAt ℝ (fun x : E3 => bump (r • x)) x :=
    ((bump.contDiff (n := 1)).comp (contDiff_const.smul contDiff_id)).differentiable le_rfl _
  rw [← grad_bump]
  exact curl_smul hb (hA.differentiable (by norm_num) x)


end Cut

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma exists_grad_bump_le : ∃ c, 0 ≤ c ∧ ∀ x, ‖grad (bump : E3 → ℝ) x‖ ≤ c := by
  have h1 : Continuous (grad (bump : E3 → ℝ)) := continuous_pi fun i =>
    ((bump.contDiff (n := 1)).continuous_fderiv le_rfl).clm_apply continuous_const
  have h2 : HasCompactSupport (grad (bump : E3 → ℝ)) :=
    (bump.hasCompactSupport.fderiv (𝕜 := ℝ)).comp_left
      (g := fun L : E3 →L[ℝ] ℝ => fun i => L (e i)) (by ext; simp)
  obtain ⟨c, hc⟩ := h2.exists_bound_of_continuous h1
  exact ⟨c, (norm_nonneg _).trans (hc 0), hc⟩


end Cut

section Cut
variable {A : E3 → E3} {C c : ℝ}
variable (hA : ContDiff ℝ 2 A) (hC : 0 ≤ C) (bA : ∀ x, ‖A x‖ ≤ C * h1 x)
  (bJ : ∀ x, ‖curl A x‖ ≤ C * h1 x ^ 2)
include hA hC bA bJ

lemma exists_norm_curl_cut_le : ∃ K, 0 ≤ K ∧ ∀ r, 0 < r → ∀ x,
    ‖curl (cut A r) x‖ ≤ K * (h1 x ^ 2 + r * h1 x) := by
  obtain ⟨c, hc, hg⟩ := exists_grad_bump_le
  refine ⟨C + 2 * (c * C), by positivity, fun r hr x => ?_⟩
  have h0 := h1_pos x
  rw [curl_cut hA]
  refine (norm_add_le _ _).trans ?_
  have a1 : ‖bump (r • x) • curl A x‖ ≤ C * h1 x ^ 2 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg bump.nonneg]
    exact (mul_le_of_le_one_left (norm_nonneg _) bump.le_one).trans (bJ x)
  have a2 : ‖(r • grad (bump : E3 → ℝ) (r • x)) ⨯₃ (A x)‖ ≤ 2 * (r * c * (C * h1 x)) := by
    refine (norm_cross_le _ _).trans ?_
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr]
    gcongr
    · exact hg _
    · exact bA x
  have a3 : 0 ≤ 2 * (c * C) * h1 x ^ 2 := by positivity
  have a4 : 0 ≤ C * (r * h1 x) := by positivity
  linarith


end Cut


end MathlibExt.ArnoldSphere
