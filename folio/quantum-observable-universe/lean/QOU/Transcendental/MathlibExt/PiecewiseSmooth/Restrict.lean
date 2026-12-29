import Mathlib.Analysis.Normed.Module.Alternating.Basic
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Differential forms that are smooth on a flat piece of a polyhedron

A flat piece is the image of a set `K` in the plane under the affine map `p ↦ o + L p`. A form `η`
on the ambient space is smooth on the piece when its pullback to `K` is smooth.

`smoothOn_of_subset`: a form that is smooth on a flat piece is smooth on every parallelogram, or
other set with three corners, inside this piece.

Archimedean step: T1 smoothOn_of_subset

-- Ref: [yekutieli2015] arXiv:1007.1250, §§1.4, 4.4
-/

set_option autoImplicit false

open scoped ContDiff

namespace MathlibExt.PiecewiseSmooth

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {r : ℕ}

/-- The pullback of the `r`-form `η` along the affine map `p ↦ o + L p`. -/
def pull (o : E) (L : ℝ × ℝ →L[ℝ] E) (η : E → E [⋀^Fin r]→L[ℝ] F) (p : ℝ × ℝ) :
    (ℝ × ℝ) [⋀^Fin r]→L[ℝ] F :=
  (η (o + L p)).compContinuousLinearMap L

/-- The form `η` is smooth on the image of `K` under the affine map `p ↦ o + L p`. -/
def SmoothOn (o : E) (L : ℝ × ℝ →L[ℝ] E) (η : E → E [⋀^Fin r]→L[ℝ] F) (K : Set (ℝ × ℝ)) : Prop :=
  ContDiffOn ℝ ∞ (pull o L η) K

/-- **Smoothness passes to a smaller piece.** Let `η` be smooth on the image of `K'` under the
injective affine map `o' + L'`. If the image of `K` under `o + L` is inside this image, and `K`
contains `c`, `c + (ε, 0)` and `c + (0, ε)` with `ε ≠ 0`, then `η` is smooth on the image of `K`.

**Why.** The map `o + L` is `o' + L'` after an affine map of the plane, which sends `K` to `K'`. -/
theorem smoothOn_of_subset {o o' : E} {L L' : ℝ × ℝ →L[ℝ] E} {η : E → E [⋀^Fin r]→L[ℝ] F}
    {K K' : Set (ℝ × ℝ)} (hη : SmoothOn o' L' η K') (hL' : Function.Injective L')
    (hsub : ∀ p ∈ K, ∃ p' ∈ K', o' + L' p' = o + L p) {c : ℝ × ℝ} {ε : ℝ} (hε : ε ≠ 0)
    (h0 : c ∈ K) (h1 : c + (ε, 0) ∈ K) (h2 : c + (0, ε) ∈ K) : SmoothOn o L η K := by
  obtain ⟨p0, -, e0⟩ := hsub _ h0
  obtain ⟨p1, -, e1⟩ := hsub _ h1
  obtain ⟨p2, -, e2⟩ := hsub _ h2
  let M : ℝ × ℝ →L[ℝ] ℝ × ℝ :=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight (ε⁻¹ • (p1 - p0)) +
      (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight (ε⁻¹ • (p2 - p0))
  have hM : ∀ p, L' (M p) = L p := by
    intro p
    have hp : p = (p.1 * ε⁻¹) • ((ε, 0) : ℝ × ℝ) + (p.2 * ε⁻¹) • ((0, ε) : ℝ × ℝ) := by
      ext <;> simp [hε]
    have d1 : L' (p1 - p0) = L (ε, 0) := by
      rw [map_add] at e1
      rw [map_sub, eq_sub_of_add_eq' e1, eq_sub_of_add_eq' e0]
      abel
    have d2 : L' (p2 - p0) = L (0, ε) := by
      rw [map_add] at e2
      rw [map_sub, eq_sub_of_add_eq' e2, eq_sub_of_add_eq' e0]
      abel
    conv_rhs => rw [hp]
    simp only [M, ContinuousLinearMap.add_apply, ContinuousLinearMap.smulRight_apply, map_add,
      map_smul, d1, d2, ContinuousLinearMap.coe_fst', ContinuousLinearMap.coe_snd', smul_smul]
  have hA : ∀ p, o' + L' (p0 - M c + M p) = o + L p := by
    intro p
    rw [map_add, map_sub, hM, hM, ← add_sub_cancel_right (o + L p) (L c), ← add_assoc,
      ← add_sub_assoc, e0]
    abel
  have hmaps : Set.MapsTo (fun p => p0 - M c + M p) K K' := by
    intro p hp
    obtain ⟨p', hp', e⟩ := hsub p hp
    rw [← hA p] at e
    have e' := hL' (add_left_cancel e)
    subst e'
    exact hp'
  have hcomp : pull o L η = fun p =>
      (pull o' L' η (p0 - M c + M p)).compContinuousLinearMap M := by
    funext p
    ext v
    simp only [pull, hA, ContinuousAlternatingMap.compContinuousLinearMap_apply]
    congr 1
    funext i
    exact (hM (v i)).symm
  rw [SmoothOn, hcomp]
  have h3 : ContDiffOn ℝ ∞ (fun p => pull o' L' η (p0 - M c + M p)) K :=
    ContDiffOn.comp hη ((contDiff_const.add M.contDiff).contDiffOn) hmaps
  exact (ContinuousAlternatingMap.compContinuousLinearMapCLM M).contDiff.comp_contDiffOn h3

end MathlibExt.PiecewiseSmooth
