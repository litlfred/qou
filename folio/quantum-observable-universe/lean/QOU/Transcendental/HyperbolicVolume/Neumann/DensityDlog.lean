import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient
import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan

/-!
# An explicit primitive of the Chern–Simons density

Let `u` be a map to `SL(2, ℂ)` with the entries `a, b, c, d`. Where `b ≠ 0`, the pullback of `h ∧ e ∧ f` is the derivative of
`(d / b) da ∧ db = a d · dlog a ∧ dlog b`. So the integral of the density over a closed manifold is a sum of contributions of the curves on
which `b = 0`.

Archimedean step: T3 density_eq_div
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The coefficient of `dxᵢ ∧ dxⱼ` in `(d / b) da ∧ db`. -/
noncomputable def dlogCoeff (u : (Fin 3 → ℝ) → SL2C) (i j : Fin 3) (p : Fin 3 → ℝ) : ℂ :=
  u p 1 1 / u p 0 1 * (partialDeriv u p i 0 0 * partialDeriv u p j 0 1 - partialDeriv u p j 0 0 * partialDeriv u p i 0 1)

/-- The vector field of the 2-form `(d / b) da ∧ db`. -/
noncomputable def dlogField (u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![dlogCoeff u 1 2 p, dlogCoeff u 2 0 p, dlogCoeff u 0 1 p]

/-- The density in terms of the derivatives of `a`, `b` and `d`. -/
theorem density_mul_entry {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h1 : ∀ a b, DifferentiableAt ℝ (fun q => u q a b) p) :
    density u p * u p 0 1 = partialDeriv u p 0 1 1 * (partialDeriv u p 1 0 0 * partialDeriv u p 2 0 1 - partialDeriv u p 2 0 0 * partialDeriv u p 1 0 1) +
      partialDeriv u p 1 1 1 * (partialDeriv u p 2 0 0 * partialDeriv u p 0 0 1 - partialDeriv u p 0 0 0 * partialDeriv u p 2 0 1) +
        partialDeriv u p 2 1 1 * (partialDeriv u p 0 0 0 * partialDeriv u p 1 0 1 - partialDeriv u p 1 0 0 * partialDeriv u p 0 0 1) := by
  rw [density_eq_tri, logDeriv_eq_left, logDeriv_eq_left, logDeriv_eq_left]
  exact tri_left (fun k => partialDeriv u p k 0 0) (fun k => partialDeriv u p k 0 1) (fun k => partialDeriv u p k 1 0)
    (fun k => partialDeriv u p k 1 1) ((Matrix.det_fin_two _).symm.trans (u p).2) (trace_logDeriv h1)

/-- **The density is the divergence of `dlogField`** where `b ≠ 0`. -/
theorem density_eq_div {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hu : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) (hb : u p 0 1 ≠ 0) :
    density u p = div (dlogField u) p := by
  have h1 : ∀ a b, DifferentiableAt ℝ (fun q => u q a b) p := fun a b => (hu a b).differentiableAt (by norm_num)
  have h2 : ∀ a b, DifferentiableAt ℝ (fderiv ℝ (fun q => u q a b)) p := fun a b =>
    ((hu a b).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  let D2 : Fin 3 → Fin 3 → Fin 2 → Fin 2 → ℂ := fun k i a b => fderiv ℝ (fderiv ℝ (fun q => u q a b)) p (Pi.single k 1) (Pi.single i 1)
  have hsym : ∀ k i a b, D2 k i a b = D2 i k a b := fun k i a b => (hu a b).isSymmSndFDerivAt (by simp) _ _
  have h3 : ∀ i a b, HasFDerivAt (fun q => partialDeriv u q i a b) ((fderiv ℝ (fderiv ℝ (fun q => u q a b)) p).flip (Pi.single i 1)) p :=
    fun i a b => ((ContinuousLinearMap.apply ℝ ℂ (Pi.single i (1 : ℝ) : Fin 3 → ℝ)).hasFDerivAt.comp p (h2 a b).hasFDerivAt).congr_fderiv rfl
  have hq : HasFDerivAt (fun q => u q 1 1 / u q 0 1) _ p := (h1 1 1).hasFDerivAt.mul ((hasFDerivAt_inv' (𝕜 := ℝ) hb).comp p (h1 0 1).hasFDerivAt)
  have h4 : ∀ i j k, fderiv ℝ (dlogCoeff u i j) p (Pi.single k 1) =
      (partialDeriv u p k 1 1 * u p 0 1 - u p 1 1 * partialDeriv u p k 0 1) / u p 0 1 ^ 2 *
          (partialDeriv u p i 0 0 * partialDeriv u p j 0 1 - partialDeriv u p j 0 0 * partialDeriv u p i 0 1) +
        u p 1 1 / u p 0 1 * (D2 k i 0 0 * partialDeriv u p j 0 1 + partialDeriv u p i 0 0 * D2 k j 0 1 -
          (D2 k j 0 0 * partialDeriv u p i 0 1 + partialDeriv u p j 0 0 * D2 k i 0 1)) := fun i j k => by
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1))
      (hq.mul (((h3 i 0 0).mul (h3 j 0 1)).sub ((h3 j 0 0).mul (h3 i 0 1)))).fderiv).trans ?_
    simp [D2, partialDeriv]
    field_simp
    ring
  have h5 : div (dlogField u) p = fderiv ℝ (dlogCoeff u 1 2) p (Pi.single 0 1) + fderiv ℝ (dlogCoeff u 2 0) p (Pi.single 1 1) +
    fderiv ℝ (dlogCoeff u 0 1) p (Pi.single 2 1) := Fin.sum_univ_three _
  rw [h5, h4, h4, h4, hsym 1 0, hsym 1 0, hsym 2 0, hsym 2 0, hsym 2 1, hsym 2 1]
  refine mul_right_cancel₀ hb ((density_mul_entry h1).trans ?_)
  field_simp
  ring

end QOU.HyperbolicVolume.Neumann
