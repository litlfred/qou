import MathlibExt.SlicePerturbation
import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnectedOfAreaEq
import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.HasDerivAtLift
import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockOfBNeZero

/-!
# Finitely many plane flows, one after the other, as one small time-dependent Hamiltonian

`h 0, …, h (n - 1)` are smooth functions with compact support on the plane. For every large scale `N` the
time-dependent Hamiltonian `(2/N²) ∑ b_j(e) h_j(N Z)` is a `Perturbation` (`exists_perturbation`), and its flow
over one turn of the circle is, up to the scale, the flow of `h 0`, then that of `h 1`, and so on
(`exists_curve`).

Step 1 of 5 of `QOU.Transcendental.MathlibExt.ReebFlow.Slices`: one archimedean step per module.

Archimedean step: T3 exists_perturbation
-/

set_option autoImplicit false

open Set Complex Topology

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

variable {n h}

/-- **For every large scale the Hamiltonian is a perturbation.** -/
theorem exists_perturbation (hg : ∀ j, Good (h j)) : ∃ N₀ : ℕ, 0 < N₀ ∧ ∀ N : ℕ, N₀ ≤ N →
    ∃ K : Perturbation, K.κ = ham n h N := by
  have exists_bound : ∀ {f : ℝ × ℝ → ℝ}, Good f → ∃ C, ∀ w, |g f w| ≤ C := fun {f} hf => by
    have hd : ∀ v, Continuous fun w => fderiv ℝ f w v := fun v =>
      (hf.1.continuous_fderiv (by simp)).clm_apply continuous_const
    have hc : Continuous (g f) := by
      unfold g field
      have := hf.1.continuous
      have h1 := hd (0, 1)
      have h2 := hd (1, 0)
      fun_prop
    obtain ⟨C, hC⟩ := hf.2.isCompact.exists_bound_of_continuousOn hc.continuousOn
    refine ⟨max C 0, fun w => ?_⟩
    by_cases hw : w ∈ tsupport f
    · exact (hC w hw).trans (le_max_left _ _)
    · have h1 : fderiv ℝ f w = 0 := fderiv_of_notMem_tsupport (𝕜 := ℝ) hw
      simp [g, field, h1, image_eq_zero_of_notMem_tsupport hw]
  choose C hC using fun j => exists_bound (hg j)
  choose B hB using exists_bound_b n
  choose r hr using fun j => exists_radius (hg j)
  obtain ⟨N₀, hN₀⟩ := exists_nat_ge (max 1 (max (8 * ∑ j ∈ Finset.range n, B j * C j)
    (4 * ∑ j ∈ Finset.range n, |r j|)))
  have h1 : (1 : ℝ) ≤ N₀ := (le_max_left _ _).trans hN₀
  refine ⟨N₀, by exact_mod_cast h1, fun N hN => ?_⟩
  have hN' : (N₀ : ℝ) ≤ N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := h1.trans hN'
  have hC' : 8 * ∑ j ∈ Finset.range n, B j * C j ≤ N :=
    ((le_max_left _ _).trans ((le_max_right _ _).trans hN₀)).trans hN'
  have hr' : 4 * ∑ j ∈ Finset.range n, |r j| ≤ N :=
    ((le_max_right _ _).trans ((le_max_right _ _).trans hN₀)).trans hN'
  have hN0 : (N : ℝ) ≠ 0 := by linarith
  refine ⟨⟨ham n h N, contDiff_ham hg N, fun e Z hZ => ?_, fun e Z he => ?_⟩, rfl⟩
  · rw [ham, Finset.sum_eq_zero, mul_zero]
    intro j hj
    rw [hr j, mul_zero]
    have h2 : |r j| ≤ ∑ j ∈ Finset.range n, |r j| :=
      Finset.single_le_sum (f := fun j => |r j|) (fun _ _ => abs_nonneg _) hj
    have h3 := norm_toC_le (scale N (e, Z))
    have h4 : toC (scale N (e, Z)) = (N : ℝ) • Z := by apply Complex.ext <;> simp [scale_apply]
    rw [h4, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)] at h3
    have := le_abs_self (r j)
    nlinarith
  · have key : ham n h N (e, Z) + (conj Z * halfField (ham n h N) (e, Z)).im =
        (∑ j ∈ Finset.range n, b n j e * g (h j) (scale N (e, Z))) / N ^ 2 := by
      rw [halfField_ham hg hN0]
      simp only [mul_im, conj_re, conj_im, toC_re, toC_im, Prod.smul_fst, Prod.smul_snd, Prod.fst_sum,
        Prod.snd_sum, smul_eq_mul, ham, Finset.mul_sum, Finset.sum_div, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [g, scale_apply]
      grind
    rw [key, abs_div, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (N : ℝ) ^ 2), div_le_iff₀ (by positivity)]
    calc |∑ j ∈ Finset.range n, b n j e * g (h j) (scale N (e, Z))|
        ≤ ∑ j ∈ Finset.range n, |b n j e * g (h j) (scale N (e, Z))| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ j ∈ Finset.range n, B j * C j := Finset.sum_le_sum fun j _ => by
          rw [abs_mul]
          exact mul_le_mul (hB j e he) (hC j _) (abs_nonneg _) ((abs_nonneg _).trans (hB j e he))
      _ ≤ 1 / 8 * N ^ 2 := by nlinarith

end MathlibExt.SliceFlow

end
