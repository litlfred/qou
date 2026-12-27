import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.Conformal
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.WedgeField
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SheetOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity

/-!
# The forms of an invariant frame are bounded on a cocompact set

Archimedean step: T1 exists_form_bound
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Bounded forms.** Let a set `G` of isometries preserve an open set `M`, the frame up to sign, and a linear form up to a scale, and let every
point of `M₁ ⊆ M` have an image in a compact set `A ⊆ M`. Then the diagonal form of the frame, the derivative of the logarithm of the form, and the
density are bounded on `M₁` in the hyperbolic metric. -/
theorem exists_form_bound {u : (Fin 3 → ℝ) → SL2C} {M M₁ A : Set (Fin 3 → ℝ)} (hMu : M ⊆ upperHalfSpace) {β : (Fin 3 → ℝ) → SL2C}
    (hβ : IsSheet u M β) {l : (Fin 3 → ℝ) → ℂ} (hl : ContDiffOn ℝ 2 l M) {x : Fin 2 → ℂ} (hx : ∀ p ∈ M, columnForm x β p = Complex.exp (l p)) {G : Set SL2C}
    (hG : ∀ γ ∈ G, ∀ p ∈ M, γ • p ∈ M ∧ SameFrame (u (γ • p)) (γ * u p)) (hGx : ∀ γ ∈ G, ∃ e : ℂ, ∀ j, x 0 * γ 0 j + x 1 * γ 1 j = e * x j)
    (hA : IsCompact A) (hAM : A ⊆ M) (hM₁ : M₁ ⊆ M) (hcov : ∀ p ∈ M₁, ∃ γ ∈ G, γ • p ∈ A) :
    ∃ K : ℝ, ∀ p ∈ M₁, (∀ i, ‖diagForm β p i‖ * p 2 ≤ K) ∧ (∀ i, ‖fderiv ℝ l p (Pi.single i 1)‖ * p 2 ≤ K) ∧ ‖density β p‖ * p 2 ^ 3 ≤ K := by
  have hc2 : ContinuousOn (fun p : Fin 3 → ℝ => p 2) M := (continuous_apply 2).continuousOn
  have hdf : ∀ i j, ContinuousOn (fderiv ℝ fun q => β q i j) M := fun i j => (hβ.smooth i j).continuousOn_fderiv_of_isOpen hβ.isOpen (by norm_num)
  have c1 : ∀ i, ContinuousOn (fun p => diagForm β p i) M := fun k => by
    have a : ∀ i j, ContinuousOn (fun q => fderiv ℝ (fun q => β q i j) q (Pi.single k 1)) M := fun i j => (hdf i j).clm_apply continuousOn_const
    exact ((hβ.smooth 1 1).continuousOn.mul (a 0 0)).sub ((hβ.smooth 0 1).continuousOn.mul (a 1 0))
  have c2 : ∀ i, ContinuousOn (fun p => fderiv ℝ l p (Pi.single i 1)) M := fun i =>
    (hl.continuousOn_fderiv_of_isOpen hβ.isOpen (by norm_num)).clm_apply continuousOn_const
  have c3 : ContinuousOn (density β) M := fun p hp =>
    (continuousAt_density fun i j => (hβ.smooth i j).contDiffAt (hβ.isOpen.mem_nhds hp)).continuousWithinAt
  have hbd : ∀ {f : (Fin 3 → ℝ) → ℝ}, ContinuousOn f M → ∃ C, 0 ≤ C ∧ ∀ p ∈ A, f p ≤ C := fun hf => by
    obtain ⟨C, hC⟩ := hA.exists_bound_of_continuousOn (hf.mono hAM)
    exact ⟨|C|, abs_nonneg _, fun p hp => (le_abs_self _).trans ((hC p hp).trans (le_abs_self _))⟩
  choose C₁ k1 b1 using fun i => hbd ((c1 i).norm.mul hc2)
  choose C₂ k2 b2 using fun i => hbd ((c2 i).norm.mul hc2)
  obtain ⟨C₃, k3, b3⟩ := hbd (c3.norm.mul (hc2.pow 3))
  let K : ℝ := C₃ + ∑ i, C₁ i + ∑ i, C₂ i
  have s1 : 0 ≤ ∑ i, C₁ i := Finset.sum_nonneg fun i _ => k1 i
  have s2 : 0 ≤ ∑ i, C₂ i := Finset.sum_nonneg fun i _ => k2 i
  -- the size of a pulled back form
  have hpull : ∀ {γ : SL2C} {p : Fin 3 → ℝ}, p ∈ upperHalfSpace → ∀ {b : Fin 3 → ℂ} {C : Fin 3 → ℝ}, (∀ i, 0 ≤ C i) → (∀ i, ‖b i‖ * (γ • p) 2 ≤ C i) → ∀ j,
      ‖∑ i, b i * (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p (Pi.single j 1) i : ℂ)‖ * p 2 ≤ ∑ i, C i := fun {γ p} hp {b C} hC hb j => by
    have hp2 : 0 < p 2 := hp
    refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) hp2.le).trans ?_
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, mul_assoc]
    exact (mul_le_mul_of_nonneg_left (abs_fderiv_smul_le γ hp j i) (norm_nonneg _)).trans (hb i)
  refine ⟨K, fun p hp₁ => ?_⟩
  have hp := hM₁ hp₁
  obtain ⟨γ, hγ, hγA⟩ := hcov p hp₁
  have hγM := hAM hγA
  have hev : ∀ᶠ q in 𝓝 p, q ∈ M := hβ.isOpen.mem_nhds hp
  have hφ := (det_fderiv_smul γ (hMu hp))
  refine ⟨fun j => ?_, fun j => ?_, ?_⟩
  · rw [diagForm_smul (hMu hp) (hβ.isLift hp) (hβ.isLift hγM) (hev.mono fun q hq => (hG γ hγ q hq).2) j]
    exact (hpull (hMu hp) k1 (fun i => b1 i _ hγA) j).trans (by simp only [K]; linarith)
  · -- the logarithm changes by a constant
    obtain ⟨e, he⟩ := hGx γ hγ
    have h1 : ∀ᶠ q in 𝓝 p, Complex.exp (2 * l (γ • q)) = e ^ 2 * Complex.exp (2 * l q) := by
      filter_upwards [hev] with q hq
      obtain ⟨hq1, hq2⟩ := hG γ hγ q hq
      have h2 : ∀ q, Complex.exp (2 * l q) = Complex.exp (l q) ^ 2 := fun q => by rw [sq, ← Complex.exp_add, two_mul]
      have h3 : columnForm x (fun q => γ * β q) q = e * columnForm x β q := by
        simp only [columnForm, mul_entry]
        linear_combination β q 0 1 * he 0 + β q 1 1 * he 1
      rw [h2, h2, ← hx _ hq1, ← hx q hq, ← mul_pow, ← h3]
      have h4 : SameFrame (β (γ • q)) (γ * β q) := ((hβ.same _ hq1).symm.trans hq2).trans ((hβ.same q hq).imp (fun e => by rw [e]) fun e => by rw [e, mul_neg])
      rcases h4 with h4 | h4
      · simp only [columnForm, h4]
      · simp only [columnForm, h4]
        show (x 0 * -(γ * β q) 0 1 + x 1 * -(γ * β q) 1 1) ^ 2 = _
        ring
    have hd : ∀ {q}, q ∈ M → HasFDerivAt l (fderiv ℝ l q) q := fun hq => ((hl.contDiffAt (hβ.isOpen.mem_nhds hq)).differentiableAt (by norm_num)).hasFDerivAt
    have h5 := ((((hd hγM).comp p hφ.1).const_mul (2 : ℂ)).cexp).congr_of_eventuallyEq (h1.mono fun q hq => hq.symm)
    have h6 := h5.unique (((hd hp).const_mul (2 : ℂ)).cexp.const_mul (e ^ 2))
    have h7 : fderiv ℝ l p (Pi.single j 1) = fderiv ℝ l (γ • p) (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p (Pi.single j 1)) := by
      have h8 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single j 1)) h6
      simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply, smul_eq_mul, Function.comp] at h8
      rw [h1.self_of_nhds] at h8
      have h9 : e ^ 2 * Complex.exp (2 * l p) ≠ 0 := by rw [← h1.self_of_nhds]; exact Complex.exp_ne_zero _
      refine mul_left_cancel₀ (mul_ne_zero h9 two_ne_zero) ?_
      linear_combination -h8
    have h10 : ∀ w : Fin 3 → ℝ, fderiv ℝ l (γ • p) w = ∑ i, fderiv ℝ l (γ • p) (Pi.single i 1) * (w i : ℂ) := fun w => by
      have h3 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
        funext k; simp [Finset.sum_apply, Pi.single_apply]
      conv_lhs => rw [h3]
      rw [map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, Complex.real_smul, mul_comm]
    rw [h7, h10]
    exact (hpull (hMu hp) k2 (fun i => b2 i _ hγA) j).trans (by simp only [K]; linarith)
  · have hdβ : ∀ {q}, q ∈ M → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) q := fun hq i j =>
      ((hβ.smooth i j).contDiffAt (hβ.isOpen.mem_nhds hq)).differentiableAt (by norm_num)
    have h1 : density β p = (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p).det * density β (γ • p) := by
      rcases IsLift.smul (hMu hp) ((hβ.isLift hp).mul_left γ) (hβ.isLift hγM) (hev.mono fun q hq => (hG γ hγ q hq).2) with h2 | h2
      · exact density_of_comp γ hφ.1 (hdβ hγM) (hdβ hp) h2
      · exact density_of_comp (-γ) hφ.1 (hdβ hγM) (hdβ hp) (h2.mono fun q hq => hq.trans (neg_mul _ _).symm)
    have hp2 : 0 < p 2 := hMu hp
    have h3 : ‖density β p‖ * p 2 ^ 3 = ‖density β (γ • p)‖ * (γ • p) 2 ^ 3 := by
      rw [h1, norm_mul, Complex.norm_real, Real.norm_of_nonneg hφ.2.2.le, ← hφ.2.1]; ring
    rw [h3]
    exact (b3 _ hγA).trans (by simp only [K]; linarith)

end QOU.HyperbolicVolume.Neumann
