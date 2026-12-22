import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsFlatSection
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsFlatOffExtension
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.PeriodIdentities
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsPathLog
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatOffOfSection
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.LoopIntegral
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartDifferentiableAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExpLogAddArgLW
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Defs
import Mathlib.Geometry.Manifold.MFDeriv.Basic

/-!
# `LiWangRegulatorPeriods`, step 50 of 51: `regulator_periods`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 regulator_periods
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff TensorProduct

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- **Li–Wang, Theorem 3.3**, both clauses, for functions `l,
    m` on the complement of a finite set `S` whose symbol is
killed by `N` over the complement of a larger finite set `T`. -/
theorem regulator_periods [T2Space M] [IsManifold 𝓘(ℂ) ∞ M] {U V : TopologicalSpace.Opens M} (hU : ((U :
    Set M)ᶜ).Finite)
    (hV : ((V : Set M)ᶜ).Finite) (hVU : V ≤ U) {l m : U → ℂ} (hl : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) l)
    (hm : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) m) (l0 : ∀ y, l y ≠ 0) (m0 : ∀ y, m y ≠ 0) {N : ℕ} (hN : 0 < N) {f g :
        HoloUnits V}
    (hf : ∀ y : V, (f.1 y : ℂ) = l ⟨y, hVU y.2⟩) (hg : ∀ y : V, (g.1 y : ℂ) = m ⟨y, hVU y.2⟩)
    (hs : N • (Additive.ofMul f ⊗ₜ[ℤ] Additive.ofMul g) ∈ steinberg V) {γ : ℝ → U} (hγ : Continuous γ)
        (h01 : γ 1 = γ 0)
    (hm1 : m (γ 0) = 1) (cL : ContDiffOn ℝ 1 (fun t => l (γ t)) (Icc 0 1)) (cM : ContDiffOn ℝ 1 (fun t => m
        (γ t)) (Icc 0 1)) :
    etaPeriod (fun t => l (γ t)) (fun t => m (γ t)) = 0 ∧
    ∃ k : ℤ, xiPeriod (fun t => l (γ t)) (fun t => m (γ t)) / (4 * Real.pi ^ 2) = (k : ℝ) / N := by
  classical
  let l' : M → ℂ := fun y => if h : y ∈ U then l ⟨y, h⟩ else 1
  let m' : M → ℂ := fun y => if h : y ∈ U then m ⟨y, h⟩ else 1
  have el : ∀ y : U, l' y = l y := fun y => dif_pos y.2
  have em : ∀ y : U, m' y = m y := fun y => dif_pos y.2
  obtain ⟨Φ, hΦ⟩ := exists_flat_section hs
  obtain ⟨Ψ, hΨ⟩ := flatOff_of_section hΦ (l := l') (m := m') (fun y => by rw [hf]; exact el ⟨y, hVU y.2⟩)
    fun y => by rw [hg]; exact em ⟨y, hVU y.2⟩
  have hl' : ∀ y ∉ (U : Set M)ᶜ, DifferentiableAt ℂ (inChart y l') (chartPoint y) := fun y hy =>
    inChart_differentiableAt hl el ⟨y, not_not.1 hy⟩
  have hm' : ∀ y ∉ (U : Set M)ᶜ, DifferentiableAt ℂ (inChart y m') (chartPoint y) := fun y hy =>
    inChart_differentiableAt hm em ⟨y, not_not.1 hy⟩
  have l0' : ∀ y ∉ (U : Set M)ᶜ, l' y ≠ 0 := fun y hy => by rw [el ⟨y, not_not.1 hy⟩]; exact l0 _
  have m0' : ∀ y ∉ (U : Set M)ᶜ, m' y ≠ 0 := fun y hy => by rw [em ⟨y, not_not.1 hy⟩]; exact m0 _
  obtain ⟨Ψ', hΨ'⟩ := exists_flatOff_extension hV (compl_subset_compl.2 hVU) hl' hm' l0' m0' hΨ
  set L : ℝ → ℂ := fun t => l (γ t) with hL
  set K : ℝ → ℂ := fun t => m (γ t) with hK
  have hargs := exp_log_add_argLW (L 0) (l0 _)
  obtain ⟨A, φ, cA, dφ, eφ, φ0, dL, qL, iφ⟩ := exists_path_log cL (fun t => l0 _) _ hargs
  obtain ⟨B, ψ, cB, dψ, eψ, ψ0, dK, qK, -⟩ := exists_path_log cM (fun t => m0 _) 0
      (by rw [exp_zero]; exact hm1.symm)
  have eL : (fun t => l' (γ t : M)) = L := funext fun t => el _
  have eK : (fun t => m' (γ t : M)) = K := funext fun t => em _
  obtain ⟨k, hk⟩ := loop_integral hU hl' hm' l0' m0' hΨ' (γ := fun t => (γ t : M))
      (continuous_subtype_val.comp hγ)
    (fun t => not_not.2 (γ t).2) (congrArg _ h01) (by rw [em]; exact hm1) cA cB dφ dψ
    (fun t ht => by rw [el]; exact eφ t ht) (fun t ht => by rw [em]; exact eψ t ht) ψ0
    (fun t ht => by rw [eL, el]; exact dL t ht)
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have i0 := left_mem_Icc.2 (zero_le_one (α := ℝ)); have i1 := right_mem_Icc.2 (zero_le_one (α := ℝ))
  -- real parts are logarithms of absolute values
  have re_log : ∀ {a b : ℂ}, exp a = b → a.re = Real.log ‖b‖ := fun {a b} h =>
      by rw [← h, norm_exp, Real.log_exp]
  have r0 : (ψ 0).re = 0 := by rw [ψ0, zero_re]
  have r1 : (ψ 1).re = 0 := by
    rw [re_log (eψ 1 i1)]; simp only [K]; rw [h01, hm1, norm_one, Real.log_one]
  obtain ⟨p1, p2⟩ := period_identities cA cB dφ dψ r0 r1
  have hv : (∫ t in (0:ℝ)..1, φ t * B t) = ((k * (4 * Real.pi ^ 2) / N : ℝ) : ℂ) := by
    push_cast; rw [eq_div_iff hN', mul_comm]; exact hk
  have ae : ∀ {F G : ℝ → ℝ}, (∀ t ∈ Ioo (0:ℝ) 1, F t = G t) → (∫ t in (0:ℝ)..1, F t) = ∫ t in (0:ℝ)..1,
      G t := by
    intro F G h
    rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one,
      MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.integral_Ioc_eq_integral_Ioo]
    exact MeasureTheory.setIntegral_congr_fun measurableSet_Ioo h
  -- the continued argument is the imaginary part of the logarithm
  have ac : ∀ t ∈ Ioo (0:ℝ) 1, argCont L t = (φ t).im := by
    intro t ht
    have h1 : (∫ s in (0:ℝ)..t, (deriv L s / L s).im) = ∫ s in (0:ℝ)..t, (A s).im := by
      rw [intervalIntegral.integral_of_le ht.1.le, intervalIntegral.integral_of_le ht.1.le,
        MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.integral_Ioc_eq_integral_Ioo]
      exact MeasureTheory.setIntegral_congr_fun measurableSet_Ioo fun s hs => by
        rw [qL s ⟨hs.1, hs.2.trans ht.2⟩]
    have h2 : (∫ s in (0:ℝ)..t, A s).im = ∫ s in (0:ℝ)..t, (A s).im :=
      (Complex.imCLM.intervalIntegral_comp_comm (cA.intervalIntegrable 0 t)).symm
    rw [argCont, h1, iφ t, add_im, h2]; simp
  constructor
  · have : etaPeriod L K = ∫ t in (0:ℝ)..1, ((φ t).re * (B t).im - (ψ t).re * (A t).im) := ae fun t ht => by
      have ht' := Ioo_subset_Icc_self ht
      rw [qL t ht, qK t ht, re_log (eφ t ht'), re_log (eψ t ht')]
    rw [this, p1, hv, ofReal_im]
  · have : xiPeriod L K = ∫ t in (0:ℝ)..1, ((ψ t).re * (A t).re + (φ t).im * (B t).im) := ae fun t ht => by
      have ht' := Ioo_subset_Icc_self ht
      rw [qL t ht, qK t ht, ac t ht, re_log (eψ t ht')]
    refine ⟨-k, ?_⟩
    rw [this, p2, hv, ofReal_re]
    have h1 := Real.pi_ne_zero
    have h2 : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    push_cast; field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
