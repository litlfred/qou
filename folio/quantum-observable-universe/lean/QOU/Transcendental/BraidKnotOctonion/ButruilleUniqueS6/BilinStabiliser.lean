import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.FderivStabiliser

/-!
# The invariant structure of `S⁶` is unique, step 2 of 9: `bilin_stabiliser`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.bilin_stabiliser`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

/-- A bilinear form on `ℝ⁶` that the stabiliser preserves. -/
theorem bilin_stabiliser {B : E6 →L[ℝ] E6 →L[ℝ] ℝ}
    (hB : ∀ g : G2, g • charted.o = charted.o → ∀ v w,
      B (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = B v w) :
    ∃ a b : ℝ, ∀ v w, B v w = a * dotE v w + b * dotE (J₀ v) w := by
  let B' : V7 ℝ →ₗ[ℝ] V7 ℝ →ₗ[ℝ] ℝ := LinearMap.mk₂ ℝ (fun y z => B (tl y) (tl z))
    (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp)
  have h1 {A : V7 ℝ →ₗ[ℝ] V7 ℝ} (hA : ∀ u v w, cross7 (A u) (A v) ⬝ᵥ A w = cross7 u v ⬝ᵥ w)
      (h0 : A e1 = e1) (y z : V7 ℝ) : B' (A y) (A z) = B' y z := by
    obtain ⟨g, rfl⟩ := G2.exists_lin hA
    have h := hB g (Subtype.ext h0) (tl y) (tl z)
    rwa [fderiv_stabiliser h0, fderiv_stabiliser h0] at h
  have h0 (σ : Fin 7 → Fin 7) (ε : Fin 7 → ℝ) (h : ∀ k, σ k = 0 ↔ k = 0) (hε : ε 0 = 1) :
      perm7 σ ε e1 = e1 := (perm7_b7 ε h).trans (by rw [hε, one_smul]; rfl)
  refine ⟨B' (b7 1) (b7 1), B' (b7 1) (b7 2), fun v w => ?_⟩
  have h2 := bilin_eq (isRegular_of_ne_zero two_ne_zero) (B := B')
    (h1 form7_sgn7 (h0 _ _ (by simp) (by simp)))
    (h1 form7_quarter7 (h0 _ _ (by decide) (by simp)))
    (h1 form7_cycle7 (h0 _ _ (by decide) (by simp))) (ins_zero v) (ins_zero w)
  have h3 : B' (ins v) (ins w) = B v w := by
    change B (tl (ins v)) (tl (ins w)) = _
    rw [tl_ins, tl_ins]
  rw [dt_apply, dt_apply, ins_J₀]
  exact h3.symm.trans h2

end QOU.Eightfold.ButruilleNK.S6
