import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.Flip

/-!
# A smooth solution of the Koszul formula

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.exists_koszul`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **The Koszul formula has a smooth solution.** -/
theorem exists_koszul {g : E → E →L[ℝ] E →L[ℝ] ℝ} {T : Set E} (hT : IsOpen T)
    (hg : ContDiffOn ℝ ∞ g T) (symm : ∀ y ∈ T, ∀ v w, g y v w = g y w v)
    (pos : ∀ y ∈ T, ∀ v, v ≠ 0 → 0 < g y v v) :
    ∃ Γ : E → E →L[ℝ] E →L[ℝ] E, ContDiffOn ℝ ∞ Γ T ∧ ∀ y ∈ T, ∀ u v c, 2 * g y (Γ y u v) c =
      fderiv ℝ g y u v c + fderiv ℝ g y v u c - fderiv ℝ g y c u v := by
  haveI := FiniteDimensional.complete ℝ E
  let b := Module.finBasis ℝ E
  let co (i) : E →L[ℝ] ℝ := (b.coord i).toContinuousLinearMap
  let gc (i) (y : E) : E →L[ℝ] ℝ := (g y).flip (b i)
  let K (i) (y : E) : E →L[ℝ] E →L[ℝ] ℝ :=
    (2⁻¹ : ℝ) • (fderiv ℝ (gc i) y + (fderiv ℝ (gc i) y).flip - fderiv ℝ g y (b i))
  let w (i) (y : E) : E := (g y).inverse (co i)
  let Γ (y : E) : E →L[ℝ] E →L[ℝ] E :=
    ∑ i, ((ContinuousLinearMap.smulRightL ℝ E E).flip (w i y)).comp (K i y)
  have hgy (y) (hy : y ∈ T) : ContDiffAt ℝ ∞ g y := hg.contDiffAt (hT.mem_nhds hy)
  have inv (y) (hy : y ∈ T) : (g y).IsInvertible := by
    have hi : Function.Injective (g y).toLinearMap := by
      refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
      by_contra h
      have h1 := pos y hy v h
      have h2 : g y v v = 0 := DFunLike.congr_fun hv v
      exact h1.ne' h2
    have hd : Module.finrank ℝ E = Module.finrank ℝ (E →L[ℝ] ℝ) := by
      rw [← (LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := E) (F' := ℝ)).finrank_eq]
      exact (Subspace.dual_finrank_eq (K := ℝ) (V := E)).symm
    refine ⟨(LinearEquiv.ofInjectiveOfFinrankEq _ hi hd).toContinuousLinearEquiv, ?_⟩
    exact ContinuousLinearMap.ext fun v => rfl
  have hgc (i) (y) (hy : y ∈ T) : ContDiffAt ℝ ∞ (gc i) y :=
    ((ContinuousLinearMap.apply ℝ (E →L[ℝ] ℝ) (b i)).contDiff.contDiffAt.comp y (hgy y hy)
      |>.congr_of_eventuallyEq (by
        filter_upwards [hT.mem_nhds hy] with z hz
        exact ContinuousLinearMap.ext fun v => symm z hz v (b i)))
  have hgc' (i) (y) (hy : y ∈ T) (a v : E) : fderiv ℝ (gc i) y a v = fderiv ℝ g y a v (b i) := by
    have dg := ((hgy y hy).differentiableAt (by simp)).hasFDerivAt
    have h1 := ((hgc i y hy).differentiableAt (by simp)).hasFDerivAt.clm_apply
      (hasFDerivAt_const v y)
    have h2 := (dg.clm_apply (hasFDerivAt_const v y)).clm_apply (hasFDerivAt_const (b i) y)
    simpa using DFunLike.congr_fun (h1.unique h2) a
  have hw (i) (y) (hy : y ∈ T) : g y (w i y) = co i := by
    obtain ⟨e, he⟩ := inv y hy
    change g y ((g y).inverse (co i)) = _
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.apply_symm_apply _
  -- the Koszul formula
  have kos (y) (hy : y ∈ T) (u v c : E) : 2 * g y (Γ y u v) c =
      fderiv ℝ g y u v c + fderiv ℝ g y v u c - fderiv ℝ g y c u v := by
    have h1 : Γ y u v = ∑ i, K i y u v • w i y := by
      simp only [Γ, ContinuousLinearMap.sum_apply]; rfl
    have h2 (i) : 2 * K i y u v = fderiv ℝ g y u v (b i) + fderiv ℝ g y v u (b i) -
        fderiv ℝ g y (b i) u v := by
      change 2 * (2⁻¹ * (fderiv ℝ (gc i) y u v + fderiv ℝ (gc i) y v u -
        fderiv ℝ g y (b i) u v)) = _
      rw [hgc' i y hy, hgc' i y hy]; ring
    have h3 : c = ∑ i, co i c • b i := (b.sum_repr c).symm
    have h4 : 2 * g y (Γ y u v) c = ∑ i, co i c * (2 * K i y u v) := by
      rw [h1, map_sum, ContinuousLinearMap.sum_apply, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, hw i y hy, ContinuousLinearMap.smul_apply, smul_eq_mul]; ring
    rw [h4]
    simp only [h2]
    conv_rhs => rw [h3]
    simp only [map_sum, map_smul, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
      smul_eq_mul, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  refine ⟨Γ, fun y hy => ContDiffAt.contDiffWithinAt ?_, kos⟩
  · refine ContDiffAt.sum fun i _ => ContDiffAt.clm_comp ?_ ?_
    · refine (ContinuousLinearMap.contDiff _).contDiffAt.comp y ?_
      obtain ⟨e, he⟩ := inv y hy
      have h1 : ContDiffAt ℝ ∞ ContinuousLinearMap.inverse (g y) := he ▸ contDiffAt_map_inverse e
      exact (h1.comp y (hgy y hy)).clm_apply contDiffAt_const
    · show ContDiffAt ℝ ∞ (fun y => (2⁻¹ : ℝ) • (fderiv ℝ (gc i) y + (fderiv ℝ (gc i) y).flip - fderiv ℝ g y (b i))) y
      apply ContDiffAt.const_smul
      apply ContDiffAt.sub
      · apply ContDiffAt.add
        · exact (hgc i y hy).fderiv_right (m := ∞) (by simp)
        · exact contDiffAt_flip ((hgc i y hy).fderiv_right (m := ∞) (by simp))
      · exact ((hgy y hy).fderiv_right (m := ∞) (by simp)).clm_apply contDiffAt_const

end MathlibExt.InvariantFrames
