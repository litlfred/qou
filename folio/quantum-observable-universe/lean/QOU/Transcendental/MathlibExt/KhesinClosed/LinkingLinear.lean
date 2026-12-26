import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation
import Mathlib.LinearAlgebra.Matrix.Transvection

/-!
# Gauss's linking integral under a linear map

An invertible linear map of `ℝ³` multiplies Gauss's linking integral of two disjoint closed curves
by the sign of its determinant (`gaussInt_linear`). An invertible matrix is a product of
transvections, which are deformed to the identity, and of a diagonal matrix, which is deformed to
a diagonal matrix of signs.

Archimedean step: T2 Gauss's linking integral under linear maps
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The image of a closed curve under a matrix is a closed curve. -/
lemma closedCurve_mulVec {a : ℝ} {γ : ℝ → E3} (h : ClosedCurve a γ)
    (A : Matrix (Fin 3) (Fin 3) ℝ) : ClosedCurve a (fun s => A *ᵥ γ s) := by
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap (Matrix.mulVecLin A)
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨h.nonneg, l.continuous.comp_continuousOn h.cont, congrArg (A *ᵥ ·) h.closed,
    C, hC, ‖l‖ * B, fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have h3 : HasDerivAt (fun s => A *ᵥ γ s) (l (deriv γ t)) t :=
    l.hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, h3.deriv ▸ l.le_opNorm_of_le h2⟩

lemma mulVec_ne {A : Matrix (Fin 3) (Fin 3) ℝ} (hA : A.det ≠ 0) {x y : E3} (h : x ≠ y) :
    A *ᵥ x ≠ A *ᵥ y := fun e =>
  h (Matrix.mulVec_injective_of_isUnit ((Matrix.isUnit_iff_isUnit_det A).2 hA.isUnit) e)

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

/-- Gauss's linking integral is constant along a path of invertible matrices. -/
lemma gaussInt_path {A : ℝ → Matrix (Fin 3) (Fin 3) ℝ} (hA : Continuous A)
    (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, (A τ).det ≠ 0) :
    gaussInt a b (fun s => A 0 *ᵥ γ s) (fun s => A 0 *ᵥ η s) =
      gaussInt a b (fun s => A 1 *ᵥ γ s) (fun s => A 1 *ᵥ η s) := by
  refine gaussInt_deform (Γ := fun τ s => A τ *ᵥ γ s) (H := fun τ s => A τ *ᵥ η s) ?_ ?_
    (fun τ _ => closedCurve_mulVec hγ _) (fun τ _ => closedCurve_mulVec hη _)
    fun τ hτ s hs t ht => mulVec_ne (h0 τ hτ) (hd s hs t ht)
  · have h1 : Continuous fun p : ℝ × E3 => A p.1 *ᵥ p.2 := by fun_prop
    exact h1.comp_continuousOn (continuousOn_fst.prodMk
      (hγ.cont.comp continuousOn_snd fun p hp => hp.2))
  · have h1 : Continuous fun p : ℝ × E3 => A p.1 *ᵥ p.2 := by fun_prop
    exact h1.comp_continuousOn (continuousOn_fst.prodMk
      (hη.cont.comp continuousOn_snd fun p hp => hp.2))

omit hd in
/-- Gauss's linking integral under a diagonal matrix of signs. -/
lemma gaussInt_signs {D : Fin 3 → ℝ} (hD : ∀ i, D i ^ 2 = 1) :
    gaussInt a b (fun s => diagonal D *ᵥ γ s) (fun s => diagonal D *ᵥ η s) =
      (diagonal D).det * gaussInt a b γ η := by
  have hn : ∀ z : E3, nrm (diagonal D *ᵥ z) = nrm z := fun z => by
    have h1 : (diagonal D *ᵥ z) ⬝ᵥ (diagonal D *ᵥ z) = z ⬝ᵥ z := by
      simp only [dotProduct, mulVec_diagonal]
      exact Finset.sum_congr rfl fun i _ => by linear_combination (z i ^ 2) * hD i
    have h2 := nrm_sq z
    have h3 := nrm_sq (diagonal D *ᵥ z)
    exact (pow_left_inj₀ (nrm_nonneg _) (nrm_nonneg _) two_ne_zero).1 (by rw [h2, h3, h1])
  have hdet : (diagonal D).det = D 0 * D 1 * D 2 := by
    rw [det_diagonal, Fin.prod_univ_three]
  have hg : ∀ x y u v : E3, gauss (diagonal D *ᵥ x) (diagonal D *ᵥ y) (diagonal D *ᵥ u)
      (diagonal D *ᵥ v) = (diagonal D).det * gauss x y u v := fun x y u v => by
    rw [gauss, gauss, ← mulVec_sub, bsK, bsK, hn, hdet, smul_dotProduct, smul_dotProduct]
    generalize (4 * π)⁻¹ * (nrm (x - y))⁻¹ ^ 3 = c
    generalize x - y = z
    simp only [smul_eq_mul, dotProduct, Fin.sum_univ_three, mulVec_diagonal, cross_apply,
      cons_val_zero, cons_val_one, cons_val_two, head_cons, tail_cons]
    ring
  obtain ⟨C, hC, _, hB⟩ := hγ.ex
  obtain ⟨C', hC', _, hB'⟩ := hη.ex
  let l : E3 →L[ℝ] E3 := LinearMap.toContinuousLinearMap (Matrix.mulVecLin (diagonal D))
  have hder : ∀ (c : ℝ → E3) (t : ℝ), DifferentiableAt ℝ c t →
      deriv (fun s => diagonal D *ᵥ c s) t = diagonal D *ᵥ deriv c t := fun c t h =>
    (l.hasFDerivAt.comp_hasDerivAt t h.hasDerivAt).deriv
  rw [gaussInt, gaussInt, ← integral_const_mul]
  refine setIntegral_congr_ae (measurableSet_Ioc.prod measurableSet_Ioc) ?_
  have e1 : ∀ᵐ p : ℝ × ℝ, p.1 ∉ insert a C :=
    Measure.quasiMeasurePreserving_fst.ae ((hC.insert a).ae_notMem volume)
  have e2 : ∀ᵐ p : ℝ × ℝ, p.2 ∉ insert b C' :=
    Measure.quasiMeasurePreserving_snd.ae ((hC'.insert b).ae_notMem volume)
  filter_upwards [e1, e2] with p h1 h2 hp
  rw [mem_insert_iff, not_or] at h1 h2
  rw [hder γ _ (hB p.1 ⟨⟨hp.1.1, lt_of_le_of_ne hp.1.2 h1.1⟩, h1.2⟩).1,
    hder η _ (hB' p.2 ⟨⟨hp.2.1, lt_of_le_of_ne hp.2.2 h2.1⟩, h2.2⟩).1, hg]

end

lemma sign_mul_self_pos {x : ℝ} (hx : x ≠ 0) : 0 < SignType.sign x * x := by
  rw [sign_mul_self]; exact abs_pos.2 hx

/-- **An invertible linear map multiplies Gauss's linking integral by the sign of its
determinant.** -/
theorem gaussInt_linear (A : Matrix (Fin 3) (Fin 3) ℝ) (hA : A.det ≠ 0) :
    ∀ {a b : ℝ} {γ η : ℝ → E3}, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      gaussInt a b (fun s => A *ᵥ γ s) (fun s => A *ᵥ η s) =
        SignType.sign A.det * gaussInt a b γ η := by
  refine Matrix.diagonal_transvection_induction_of_det_ne_zero (fun A => ∀ {a b : ℝ}
    {γ η : ℝ → E3}, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      gaussInt a b (fun s => A *ᵥ γ s) (fun s => A *ᵥ η s) =
        SignType.sign A.det * gaussInt a b γ η) A hA ?_ ?_ ?_
  · intro D hD a b γ η hγ hη hd
    have hDi : ∀ i, D i ≠ 0 := fun i h => hD (by
      rw [det_diagonal]; exact Finset.prod_eq_zero (Finset.mem_univ i) h)
    let S : Fin 3 → ℝ := fun i => SignType.sign (D i)
    have hS : ∀ i, S i ^ 2 = 1 := fun i => by
      rcases (hDi i).lt_or_gt with h | h <;> simp [S, sign_neg, sign_pos, h]
    let P : ℝ → Matrix (Fin 3) (Fin 3) ℝ := fun τ => diagonal fun i => (1 - τ) * S i + τ * D i
    have hP : Continuous P := by unfold P; fun_prop
    have h1 := gaussInt_path hγ hη hd hP fun τ hτ => by
      rw [det_diagonal]
      refine Finset.prod_ne_zero_iff.2 fun i _ h => ?_
      have h2 : 0 < S i * D i := sign_mul_self_pos (hDi i)
      have h3 := hS i
      have h4 : (1 - τ) + τ * (S i * D i) = 0 := by linear_combination S i * h - (1 - τ) * h3
      rcases hτ.1.eq_or_lt with h5 | h5
      · rw [← h5] at h4; norm_num at h4
      · have := mul_pos h5 h2
        linarith [hτ.2]
    have e0 : P 0 = diagonal S := by simp [P]
    have e1 : P 1 = diagonal D := by simp [P]
    rw [e0, e1] at h1
    rw [← h1, gaussInt_signs hγ hη hS, det_diagonal, det_diagonal]
    congr 1
    simp only [S, Fin.prod_univ_three, sign_mul, SignType.coe_mul]
  · intro t a b γ η hγ hη hd
    let P : ℝ → Matrix (Fin 3) (Fin 3) ℝ := fun τ => 1 + τ • Matrix.single t.i t.j t.c
    have hP : Continuous P := by unfold P; fun_prop
    have hPt : ∀ τ, P τ = transvection t.i t.j (τ * t.c) := fun τ => by
      simp [P, transvection, Matrix.smul_single]
    have h1 := gaussInt_path hγ hη hd hP fun τ _ => by
      rw [hPt, det_transvection_of_ne _ _ t.hij]; exact one_ne_zero
    have e0 : P 0 = 1 := by simp [P]
    have e1 : P 1 = t.toMatrix := by rw [hPt, one_mul]; rfl
    rw [e0, e1] at h1
    simp only [one_mulVec] at h1
    rw [← h1, TransvectionStruct.det, sign_one, SignType.coe_one, one_mul]
  · intro A B hA hB iA iB a b γ η hγ hη hd
    have h1 := iA (closedCurve_mulVec hγ B) (closedCurve_mulVec hη B)
      fun s hs t ht => mulVec_ne hB (hd s hs t ht)
    simp only [mulVec_mulVec] at h1
    rw [h1, iB hγ hη hd, det_mul, sign_mul, SignType.coe_mul, mul_assoc]

end MathlibExt.KhesinClosed
