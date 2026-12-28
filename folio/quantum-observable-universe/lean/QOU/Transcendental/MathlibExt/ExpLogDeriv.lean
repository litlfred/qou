import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.LinearAlgebra.Dual.Lemmas
import QOU.Transcendental.MathlibExt.ExpConjMem
import QOU.Transcendental.MathlibExt.LogDerivMaurerCartan

/-!
# The logarithmic derivative of the exponential has values in the Lie algebra

Let `S` be a Lie algebra of elements of a finite-dimensional algebra. For `a` and `h` in `S` the
element `exp(-a) (D exp)(a) h` is in `S` (`logDeriv_exp_mem`).

Archimedean step: T3 `MathlibExt.logDeriv_exp_mem`
-/

namespace MathlibExt

open NormedSpace Filter Topology

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]

/-- **The logarithmic derivative of the exponential has values in the Lie algebra.** For a linear
form `l` that vanishes on `S`, the function `t ↦ l (exp(-t a) exp(t (a + s h)))` has a derivative of
order `o(s)`, by `exp_conj_mem`. -/
theorem logDeriv_exp_mem [FiniteDimensional ℝ 𝔸] {S : Submodule ℝ 𝔸}
    (hS : ∀ a ∈ S, ∀ b ∈ S, a * b - b * a ∈ S) {a h : 𝔸} (ha : a ∈ S) (hh : h ∈ S) :
    logDeriv exp (fun a => exp (-a)) a h ∈ S := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  by_contra hne
  obtain ⟨l₀, h1, h2⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hne inferInstance
  refine h1 ?_
  let l : 𝔸 →L[ℝ] ℝ := LinearMap.toContinuousLinearMap l₀
  have hl (x : 𝔸) (hx : x ∈ S) : l x = 0 :=
    (Submodule.mem_bot ℝ).mp (h2 ▸ Submodule.mem_map_of_mem hx)
  have ce : Continuous (exp : 𝔸 → 𝔸) := continuous_iff_continuousAt.2 fun x => (exp_analytic (𝕂 := ℝ) x).continuousAt
  -- the derivative in `t`
  let f (s t : ℝ) : ℝ := l (exp (-(t • a)) * exp (t • (a + s • h)))
  have df (s t : ℝ) : HasDerivAt (f s)
      (s * l (exp (-(t • a)) * h * exp (t • (a + s • h)))) t := by
    have d1 : HasDerivAt (fun t : ℝ => exp (-(t • a))) (-(exp (-(t • a)) * a)) t := by
      have := hasDerivAt_exp_smul_const (𝕂 := ℝ) (-a) t
      simpa only [smul_neg, mul_neg] using this
    refine (l.hasFDerivAt.comp_hasDerivAt t
      (d1.mul (hasDerivAt_exp_smul_const' (a + s • h) t))).congr_deriv ?_
    refine Eq.trans ?_ (l.map_smul s _)
    refine congrArg l ?_
    simp only [mul_add, add_mul, neg_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
    abel
  have bound (ε : ℝ) (hε : 0 < ε) : ‖l (logDeriv exp (fun a => exp (-a)) a h)‖ ≤ ε := by
    have small : ∀ᶠ s : ℝ in 𝓝 0, ∀ t ∈ Set.Icc (0 : ℝ) 1,
        ‖l (exp (-(t • a)) * h * exp (t • (a + s • h)))‖ < ε := by
      refine isCompact_Icc.eventually_forall_of_forall_eventually fun t _ => ?_
      have c : Continuous fun p : ℝ × ℝ =>
          ‖l (exp (-(p.2 • a)) * h * exp (p.2 • (a + p.1 • h)))‖ :=
        (l.continuous.comp (((ce.comp (continuous_snd.smul continuous_const).neg).mul
          continuous_const).mul (ce.comp (continuous_snd.smul
            (continuous_const.add (continuous_fst.smul continuous_const)))))).norm
      refine c.tendsto (0, t) (gt_mem_nhds ?_)
      simp only [zero_smul, add_zero]
      rw [hl _ (exp_conj_mem (fun x hx => hS x hx a ha) hh t), norm_zero]
      exact hε
    have d2 : HasDerivAt (fun s => f s 1) (l (logDeriv exp (fun a => exp (-a)) a h)) 0 := by
      have k1 : HasDerivAt (fun s : ℝ => a + s • h) h 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const h).const_add a
      have k2 : HasFDerivAt exp (fderiv ℝ exp a) (a + (0 : ℝ) • h) := by
        rw [zero_smul, add_zero]
        exact (exp_analytic (𝕂 := ℝ) a).differentiableAt.hasFDerivAt
      have k3 := l.hasFDerivAt.comp_hasDerivAt (0 : ℝ)
        ((k2.comp_hasDerivAt (0 : ℝ) k1).const_mul (exp (-a)))
      refine k3.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
      simp only [f, one_smul, Function.comp_apply]
    refine d2.le_of_lip' hε.le ?_
    filter_upwards [small] with s hs
    have k1 := norm_image_sub_le_of_norm_deriv_le_segment_01' (f := f s) (C := ε * ‖s‖)
      (fun t _ => (df s t).hasDerivWithinAt) fun t ht => by
        rw [norm_mul, mul_comm]
        exact mul_le_mul_of_nonneg_right (hs t ⟨ht.1, ht.2.le⟩).le (norm_nonneg _)
    have k2 : f 0 1 = f s 0 := by
      simp only [f, zero_smul, add_zero, neg_zero, exp_zero, one_mul, one_smul]
      rw [← exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl a).neg_left
        (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top]), neg_add_cancel, exp_zero]
    rwa [sub_zero, k2]
  exact norm_eq_zero.mp (le_antisymm (le_of_forall_pos_le_add fun ε hε => by
    rw [zero_add]; exact bound ε hε) (norm_nonneg _))

end MathlibExt
