import MathlibExt.BoxIsotopy
import MathlibExt.ReebSpherePerturbed
import MathlibExt.TimeSlots

/-!
# Finitely many plane Hamiltonians as one time-dependent Hamiltonian

`h 0, …, h (n - 1)` are smooth functions with compact support on the plane, `N` is a scale. The file
computes the field of `ham n h N = (2/N²) ∑ b_j(e) h_j(N Z)`, with the time slots `b_j`. That it is a
`Perturbation` for large `N`, and that its flow follows the flows of the list one after the other, is
proved in `QOU/Transcendental/MathlibExt/ReebFlow/Slices/`.
-/

set_option autoImplicit false

open Set Complex Topology
open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

/-- The point of `ℂ` with given coordinates. -/
def toC (w : ℝ × ℝ) : ℂ := ⟨w.1, w.2⟩

@[simp] theorem toC_re (w : ℝ × ℝ) : (toC w).re = w.1 := rfl
@[simp] theorem toC_im (w : ℝ × ℝ) : (toC w).im = w.2 := rfl

theorem toC_eq (w : ℝ × ℝ) : toC w = equivRealProdCLM.symm w := by
  apply equivRealProdCLM.injective; rw [ContinuousLinearEquiv.apply_symm_apply]; rfl

theorem norm_toC_le (w : ℝ × ℝ) : ‖toC w‖ ≤ 2 * ‖w‖ := by
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  have h1 := norm_fst_le w
  have h2 := norm_snd_le w
  rw [Real.norm_eq_abs] at h1 h2
  simp only [toC_re, toC_im]; linarith

/-- The scaling `(e, Z) ↦ N Z`, in coordinates. -/
def scale (N : ℝ) : ℂ × ℂ →L[ℝ] ℝ × ℝ :=
  (N • reCLM.comp (ContinuousLinearMap.snd ℝ ℂ ℂ)).prod (N • imCLM.comp (ContinuousLinearMap.snd ℝ ℂ ℂ))

theorem scale_apply (N : ℝ) (x : ℂ × ℂ) : scale N x = (N * x.2.re, N * x.2.im) := rfl

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

/-- The time-dependent Hamiltonian. -/
def ham (N : ℝ) (x : ℂ × ℂ) : ℝ := 2 / N ^ 2 * ∑ j ∈ Finset.range n, b n j x.1 * h j (scale N x)

variable {n h}

theorem contDiff_ham (hg : ∀ j, Good (h j)) (N : ℝ) : ContDiff ℝ ∞ (ham n h N) :=
  contDiff_const.mul (ContDiff.sum fun j _ => ((contDiff_b n j).comp contDiff_fst).mul
    ((hg j).1.comp (scale N).contDiff))

theorem fderiv_ham (hg : ∀ j, Good (h j)) (N : ℝ) (e Z a : ℂ) :
    fderiv ℝ (ham n h N) (e, Z) (0, a) = 2 / N ^ 2 * ∑ j ∈ Finset.range n,
      b n j e * fderiv ℝ (h j) (scale N (e, Z)) (N * a.re, N * a.im) := by
  have H : HasFDerivAt (ham n h N) _ (e, Z) := (HasFDerivAt.fun_sum (u := Finset.range n) fun j _ =>
    ((((contDiff_b n j).differentiable (by simp)).differentiableAt (x := e)).hasFDerivAt.comp (e, Z)
      (hasFDerivAt_fst (𝕜 := ℝ) (p := (e, Z)))).mul
    ((((hg j).1.differentiable (by simp)).differentiableAt (x := scale N (e, Z))).hasFDerivAt.comp (e, Z)
      (scale N).hasFDerivAt)).const_mul (2 / N ^ 2)
  rw [H.fderiv]
  simp [scale_apply]

theorem halfField_ham (hg : ∀ j, Good (h j)) {N : ℝ} (hN : N ≠ 0) (e Z : ℂ) :
    halfField (ham n h N) (e, Z) =
      toC (N⁻¹ • ∑ j ∈ Finset.range n, b n j e • field (h j) (scale N (e, Z))) := by
  have hs : ∀ (j : ℕ) (u v : ℝ), fderiv ℝ (h j) (scale N (e, Z)) (N * u, N * v) =
      N * fderiv ℝ (h j) (scale N (e, Z)) (u, v) := fun j u v => by
    rw [← smul_eq_mul (a := N) (b := fderiv ℝ (h j) (scale N (e, Z)) (u, v)), ← map_smul]; rfl
  apply Complex.ext
  · simp only [halfField, fderiv_ham hg, toC_re, Prod.smul_fst, Prod.fst_sum, smul_eq_mul, field, hs,
      I_re, I_im, Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun j _ => ?_
    grind
  · simp only [halfField, fderiv_ham hg, toC_im, Prod.smul_snd, Prod.snd_sum, smul_eq_mul, field, hs,
      one_re, one_im, Finset.mul_sum, Finset.sum_div, neg_div, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    grind

/-- The function that has to be small. -/
def g (f : ℝ × ℝ → ℝ) (w : ℝ × ℝ) : ℝ := 2 * f w + (w.1 * (field f w).2 - w.2 * (field f w).1)

theorem exists_bound_b (n j : ℕ) : ∃ C, ∀ e : ℂ, normSq e = 1 → |b n j e| ≤ C := by
  obtain ⟨C, hC⟩ := (isCompact_sphere (0 : ℂ) 1).exists_bound_of_continuousOn
    (contDiff_b n j).continuous.continuousOn
  refine ⟨C, fun e he => hC e ?_⟩
  rw [normSq_eq_norm_sq] at he
  rw [mem_sphere_zero_iff_norm]
  nlinarith [norm_nonneg e]

theorem exists_radius {f : ℝ × ℝ → ℝ} (hf : Good f) : ∃ r, ∀ w, r < ‖w‖ → f w = 0 := by
  obtain ⟨r, hr⟩ := hf.2.isCompact.isBounded.exists_norm_le
  exact ⟨r, fun w hw => image_eq_zero_of_notMem_tsupport fun h' => (hr w h').not_gt hw⟩

section curve

variable {P : ℕ → ℝ × ℝ} {γ : ℕ → ℝ → ℝ × ℝ} {M : ℝ}

/-- At most one piece is under way: the earlier ones are finished, the later ones have not begun. -/
theorem sum_pieces_eq {n : ℕ} {s : ℕ → ℝ} (h0 : ∀ j < n, γ j 0 = P j) (h1 : ∀ j < n, γ j 1 = P (j + 1))
    {J : ℕ} (hJ : J < n) (hl : ∀ i < J, s i = 1) (hr : ∀ i < n, J < i → s i = 0) :
    P 0 + ∑ j ∈ Finset.range n, (γ j (s j) - P j) = γ J (s J) := by
  have e1 : ∑ j ∈ Finset.range J, (γ j (s j) - P j) = P J - P 0 := by
    rw [← Finset.sum_range_sub]
    exact Finset.sum_congr rfl fun j hj => by
      rw [Finset.mem_range] at hj; rw [hl j hj, h1 j (hj.trans hJ)]
  have e2 : ∑ j ∈ Finset.Ico (J + 1) n, (γ j (s j) - P j) = 0 := Finset.sum_eq_zero fun j hj => by
    rw [Finset.mem_Ico] at hj
    rw [hr j hj.2 hj.1, h0 j hj.2, sub_self]
  rw [← Finset.sum_range_add_sum_Ico _ (Nat.succ_le_of_lt hJ), Finset.sum_range_succ, e1, e2]
  abel

end curve

end MathlibExt.SliceFlow
