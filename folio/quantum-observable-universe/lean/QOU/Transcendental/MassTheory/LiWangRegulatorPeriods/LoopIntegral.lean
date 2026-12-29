import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionAlongPath

/-!
# `LiWangRegulatorPeriods`, step 47 of 51: `loop_integral`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 loop_integral
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff TensorProduct

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- **the integral along a loop**: `N ∮ log l · dlog m ∈ (2π)²ℤ` when `m = 1` at the base point. -/
theorem loop_integral [T2Space M] [IsManifold 𝓘(ℂ) ∞ M] {S : Set M} (hS : S.Finite)
    {N : ℕ} {l m : M → ℂ} {Φ : M → ℂ → ℂ} (hl : ∀ y ∉ S, DifferentiableAt ℂ (inChart y l) (chartPoint y))
    (hm : ∀ y ∉ S, DifferentiableAt ℂ (inChart y m) (chartPoint y)) (l0 : ∀ y ∉ S, l y ≠ 0) (m0 : ∀ y ∉ S,
        m y ≠ 0)
    (h : FlatOff S N l m Φ) {γ : ℝ → M} (hγ : Continuous γ) (hγS : ∀ t, γ t ∉ S) (h01 : γ 1 = γ 0) (hm1 : m
        (γ 0) = 1)
    {φ ψ A B : ℝ → ℂ} (hA : Continuous A) (hB : Continuous B) (dφ : ∀ t, HasDerivAt φ (A t) t)
    (dψ : ∀ t, HasDerivAt ψ (B t) t) (eφ : ∀ t ∈ Icc (0:ℝ) 1, exp (φ t) = l (γ t))
    (eψ : ∀ t ∈ Icc (0:ℝ) 1, exp (ψ t) = m (γ t)) (ψ0 : ψ 0 = 0)
    (dL : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun t => l (γ t)) (l (γ t) * A t) (Icc 0 1) t) :
    ∃ k : ℤ, N * (∫ t in (0:ℝ)..1, φ t * B t) = k * (4 * Real.pi ^ 2) := by
  have cφ : Continuous φ := continuous_iff_continuousAt.2 fun t => (dφ t).continuousAt
  have cψ : Continuous ψ := continuous_iff_continuousAt.2 fun t => (dψ t).continuousAt
  have c1 : Continuous fun t => ψ t * A t := cψ.mul hA
  have i0 := left_mem_Icc.2 (zero_le_one (α := ℝ)); have i1 := right_mem_Icc.2 (zero_le_one (α := ℝ))
  let J : ℝ → ℂ := fun t => ∫ s in (0:ℝ)..t, ψ s * A s
  have dJ : ∀ t, HasDerivAt J (ψ t * A t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (c1.intervalIntegrable _ _)
        (c1.stronglyMeasurableAtFilter _ _) c1.continuousAt
  have J0 : J 0 = 0 := intervalIntegral.integral_same
  let F : ℝ → ℂ := fun t => Φ (γ t) (ψ t) * exp (-(N * J t / (2 * Real.pi * I)))
  have dF : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt F 0 (Icc 0 1) t := fun t ht => by
    have d1 := section_along_path hS hl hm l0 m0 h hγ hγS cψ eψ ht (dL t ht)
    refine (d1.mul (((dJ t).const_mul (N : ℂ)).div_const
        (2 * Real.pi * I)).neg.cexp.hasDerivWithinAt).congr_deriv ?_
    ring
  have hF := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) dF (fun _ _ =>
      by simp) i0 i1
  rw [zero_mul, norm_le_zero_iff, sub_eq_zero] at hF
  simp only [F] at hF
  have e0 : exp (ψ 0) = m (γ 0) := eψ 0 i0
  have e1 : exp (ψ 1) = m (γ 0) := by rw [eψ 1 i1, h01]
  obtain ⟨a, ha⟩ := Complex.exp_eq_one_iff.1 (e1.trans hm1)
  obtain ⟨b, hb⟩ := Complex.exp_eq_one_iff.1 (show exp (φ 1 - φ 0) = 1 by
    rw [exp_sub, eφ 1 i1, eφ 0 i0, h01, div_self (l0 _ (hγS 0))])
  have sh := h.shift (γ 0) (hγS 0) 0 (by rw [← ψ0]; exact e0) a
  rw [zero_add, ← ha] at sh
  rw [h01, sh, ψ0, J0, ← eφ 0 i0, ← exp_int_mul, mul_assoc, ← exp_add] at hF
  have h2 := mul_left_cancel₀ (h.ne (γ 0) (hγS 0) 0 (by rw [← ψ0]; exact e0)) hF
  rw [mul_zero, zero_div, neg_zero, exp_zero] at h2
  obtain ⟨c, hc⟩ := Complex.exp_eq_one_iff.1 h2
  have p1 := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun t _ => (dφ t).mul (dψ t))
    (((hA.fun_mul cψ).fun_add (cφ.fun_mul hB)).intervalIntegrable _ _)
  rw [intervalIntegral.integral_add ((hA.fun_mul cψ).intervalIntegrable _ _)
      ((cφ.fun_mul hB).intervalIntegrable _ _)] at p1
  have p2 : (∫ t in (0:ℝ)..1, A t * ψ t) = J 1 := intervalIntegral.integral_congr fun t _ => mul_comm _ _
  simp only [Pi.mul_apply, ψ0, mul_zero, sub_zero] at p1
  rw [p2, ha] at p1
  have hpi := two_pi_I_ne
  have h3 : N * J 1 = ((N * a : ℤ) : ℂ) * φ 0 * (2 * Real.pi * I) - c * (2 * Real.pi * I) ^ 2 := by
    have : N * J 1 / (2 * Real.pi * I) = ((N * a : ℤ) : ℂ) * φ 0 - c * (2 * Real.pi * I) :=
        by linear_combination -hc
    rw [div_eq_iff hpi] at this
    rw [this]; ring
  refine ⟨-(N * a * b) - c, ?_⟩
  push_cast at h3 ⊢
  have hI := I_sq
  linear_combination (N : ℂ) * p1 - h3 + N * a * (2 * Real.pi * I) * hb + (N * a * b + c) * 4 * Real.pi ^ 2 * hI

end QOU.MassTheory.LiWangRegulatorPeriods
