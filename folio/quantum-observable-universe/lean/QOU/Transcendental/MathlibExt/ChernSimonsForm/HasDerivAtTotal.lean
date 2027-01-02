/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.MathlibExt.ChernSimonsForm.SumFaceIntegral

/-!
# The variation of the Chern–Simons invariant of a manifold with a torus as boundary

Archimedean step: T3 `hasDerivAt_totalIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸] {ι : Type*} [Fintype ι]

/-- The integral of `τ (A ∧ dA + 2/3 A ∧ A ∧ A)` over the manifold. -/
noncomputable def totalIntegral (τ : 𝔸 →L[ℂ] ℂ) (a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (t : ℝ) : ℂ :=
  ∑ c, cubeIntegral τ (a c) t

/-- **A path of flat connections in normal form.** On each cube there is a family of flat one-forms,
which agree on glued sides. On the boundary torus with the coordinates `x`, `y` the connection is
`(α dx + β dy) H` for a fixed element `H`. -/
structure NormalPath (M : CubedManifold ι) (a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (H : 𝔸)
    (α β : ℝ → ℂ) : Prop where
  smooth : ∀ c j, ContDiff ℝ 2 fun p => a c p j
  flat : ∀ c, IsFlat (a c)
  glued : ∀ f, f ∉ M.bdry → ∀ t, ∀ y ∈ Icc (0 : Fin 2 → ℝ) 1, ∀ k,
    restr (fun x => a f.1 (t, x)) f.2 y k = ∑ l, (M.lin f l k : ℂ) •
      restr (fun x => a (M.mate f).1 (t, x)) (M.mate f).2 (M.glue f y) l
  normal : ∀ f ∈ M.bdry, ∀ t, ∀ y ∈ Icc (0 : Fin 2 → ℝ) 1, ∀ k,
    restr (fun x => a f.1 (t, x)) f.2 y k =
      ((M.chart f 0 k : ℂ) * α t + (M.chart f 1 k : ℂ) * β t) • H

/-- **The variation formula of Kirk and Klassen**, for the integral of the Chern–Simons form over a
manifold with a torus as boundary: the derivative along a path of flat connections in normal form is
`(α' β - α β') τ (H²)`. -/
theorem hasDerivAt_totalIntegral [DecidableEq ι] (τ : 𝔸 →L[ℂ] ℂ) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    {M : CubedManifold ι} {a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸} {H : 𝔸} {α β : ℝ → ℂ}
    (h : NormalPath M a H α β) {t : ℝ} {α' β' : ℂ} (hα : HasDerivAt α α' t)
    (hβ : HasDerivAt β β' t) :
    HasDerivAt (totalIntegral τ a) ((α' * β t - α t * β') * τ (H * H)) t := by
  have h1 : ∀ c j, ContDiff ℝ 1 fun p => a c p j := fun c j => (h.smooth c j).of_le (by norm_num)
  have hv : ∀ c x j, HasDerivAt (fun s => a c (s, x) j) (velocity (a c) (t, x) j) t :=
      fun c x j => by
    have h2 : HasDerivAt (fun r : ℝ => (r, x)) ((1 : ℝ), (0 : Fin 3 → ℝ)) t :=
      (hasDerivAt_id t).prodMk (hasDerivAt_const t x)
    exact ((h1 c j).differentiable one_ne_zero (t, x)).hasFDerivAt.comp_hasDerivAt t h2
  have hsum : HasDerivAt (totalIntegral τ a)
      (∑ c, ∑ i, (faceIntegral τ (a c) t i 1 - faceIntegral τ (a c) t i 0)) t :=
    HasDerivAt.fun_sum fun c _ => hasDerivAt_cubeIntegral τ hτ (h.smooth c) (h.flat c) t
  refine hsum.congr_deriv ?_
  set S : ι × Side → ℂ := fun f => (f.2.sgn : ℂ) *
    sideIntegral τ (fun x => a f.1 (t, x)) (fun x => velocity (a f.1) (t, x)) f.2 with hS
  have e : ∑ c, ∑ i, (faceIntegral τ (a c) t i 1 - faceIntegral τ (a c) t i 0) = -∑ f, S f := by
    rw [Fintype.sum_prod_type, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun c _ => sum_faceIntegral τ (a c) t
  have hsq : ∀ s : Side, (s.sgn : ℂ) * s.sgn = 1 := by
    rintro ⟨i, b⟩
    fin_cases i <;> cases b <;> simp [Side.sgn]
  have hcont : ∀ (c : ι) (s : Side), Continuous fun y => τ
      (restr (fun x => a c (t, x)) s y 0 * restr (fun x => velocity (a c) (t, x)) s y 1 -
        restr (fun x => a c (t, x)) s y 1 * restr (fun x => velocity (a c) (t, x)) s y 0) := by
    intro c s
    have hp : Continuous fun y : Fin 2 → ℝ => (t, s.point y) :=
      continuous_const.prodMk (Continuous.finInsertNth _ continuous_const continuous_id)
    have ca : ∀ k, Continuous fun y => restr (fun x => a c (t, x)) s y k := fun k =>
      (h1 c _).continuous.comp hp
    have cv : ∀ k, Continuous fun y => restr (fun x => velocity (a c) (t, x)) s y k := fun k =>
      (((h1 c _).continuous_fderiv one_ne_zero).clm_apply continuous_const).comp hp
    exact τ.continuous.comp (((ca 0).mul (cv 1)).sub ((ca 1).mul (cv 0)))
  have hin : ∀ f ∉ M.bdry, S (M.mate f) = -S f := by
    intro f hf
    have hg := sideIntegral_glue τ (M.glue_square f hf) (hcont (M.mate f).1 (M.mate f).2)
      (A := fun x => a f.1 (t, x)) (B := fun x => velocity (a f.1) (t, x)) (f := f.2)
      (h.glued f hf t) fun y hy k => by
        have d1 := hv f.1 (f.2.point y) (f.2.1.succAbove k)
        have d2 : HasDerivAt (fun s => ∑ l, (M.lin f l k : ℂ) •
            restr (fun x => a (M.mate f).1 (s, x)) (M.mate f).2 (M.glue f y) l) _ t :=
          HasDerivAt.fun_sum fun l _ => (hv (M.mate f).1 ((M.mate f).2.point (M.glue f y))
            ((M.mate f).2.1.succAbove l)).const_smul (M.lin f l k : ℂ)
        exact d1.unique (d2.congr_of_eventuallyEq
          (Filter.Eventually.of_forall fun s => h.glued f hf s y hy k))
    simp only [hS]
    rw [hg, M.glue_orient f hf]
    push_cast
    linear_combination (-((M.mate f).2.sgn : ℂ) * sideIntegral τ
      (fun x => a (M.mate f).1 (t, x)) (fun x => velocity (a (M.mate f).1) (t, x)) (M.mate f).2) *
      hsq f.2
  have hbd : ∀ f ∈ M.bdry, S f =
      ((f.2.sgn * planeDet (M.chart f) : ℝ) : ℂ) * ((α t * β' - α' * β t) * τ (H * H)) := by
    intro f hf
    have hn : ∀ y ∈ Icc (0 : Fin 2 → ℝ) 1, ∀ k, restr (fun x => velocity (a f.1) (t, x)) f.2 y k =
        ((M.chart f 0 k : ℂ) * α' + (M.chart f 1 k : ℂ) * β') • H := fun y hy k => by
      have d1 := hv f.1 (f.2.point y) (f.2.1.succAbove k)
      have d2 := ((hα.const_mul (M.chart f 0 k : ℂ)).add
        (hβ.const_mul (M.chart f 1 k : ℂ))).smul_const H
      exact d1.unique (d2.congr_of_eventuallyEq
        (Filter.Eventually.of_forall fun s => h.normal f hf s y hy k))
    have hi : sideIntegral τ (fun x => a f.1 (t, x)) (fun x => velocity (a f.1) (t, x)) f.2 =
        planeDet (M.chart f) * ((α t * β' - α' * β t) * τ (H * H)) := by
      have hvol : (volume (Icc (0 : Fin 2 → ℝ) 1)).toReal = 1 := by
        rw [Real.volume_Icc_pi]; simp
      rw [sideIntegral, setIntegral_congr_fun (g := fun _ =>
        (planeDet (M.chart f) : ℂ) * ((α t * β' - α' * β t) * τ (H * H))) measurableSet_Icc]
      · rw [setIntegral_const, Measure.real, hvol, one_smul]
      · intro y hy
        beta_reduce
        rw [h.normal f hf t y hy, h.normal f hf t y hy, hn y hy, hn y hy]
        simp only [smul_mul_smul_comm, map_sub, map_smul, smul_eq_mul, planeDet]
        push_cast
        ring
    simp only [hS]
    rw [hi]
    push_cast
    ring
  have hz : ∑ f ∈ M.bdryᶜ, S f = 0 := by
    have hb : ∑ f ∈ M.bdryᶜ, S f = ∑ f ∈ M.bdryᶜ, S (M.mate f) :=
      Finset.sum_nbij' M.mate M.mate
        (fun f hf => Finset.mem_compl.2 (M.mate_mem f (Finset.mem_compl.1 hf)))
        (fun f hf => Finset.mem_compl.2 (M.mate_mem f (Finset.mem_compl.1 hf)))
        (fun f _ => M.mate_mate f) (fun f _ => M.mate_mate f) fun f _ => by rw [M.mate_mate]
    have hm : ∑ f ∈ M.bdryᶜ, S (M.mate f) = -∑ f ∈ M.bdryᶜ, S f := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun f hf => hin f (Finset.mem_compl.1 hf)
    rw [hm] at hb
    linear_combination hb / 2
  have ha := congrArg (fun r : ℝ => (r : ℂ)) M.area
  beta_reduce at ha
  rw [e, ← Finset.sum_add_sum_compl M.bdry, hz, add_zero, Finset.sum_congr rfl hbd,
    ← Finset.sum_mul, ← Complex.ofReal_sum, ha]
  push_cast
  ring

end MathlibExt.ChernSimonsForm
