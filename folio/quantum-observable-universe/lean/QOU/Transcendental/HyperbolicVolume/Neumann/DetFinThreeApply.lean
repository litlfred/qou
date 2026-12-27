import QOU.Core.SlTwoEntries
import QOU.Core.SlTwoForm
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.BraidsAndKnots.NeumannFrames.DensityTri
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivComp

/-!
# The determinant of a linear map of `ℝ³` in coordinates

Archimedean step: T3 det_fin_three_apply
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The determinant of a linear map of `ℝ³` in coordinates. -/
theorem det_fin_three_apply (L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)) :
    L.det = L (Pi.single 0 1) 0 * L (Pi.single 1 1) 1 * L (Pi.single 2 1) 2 - L (Pi.single 0 1) 0 * L (Pi.single 2 1) 1 *
      L (Pi.single 1 1) 2 - L (Pi.single 1 1) 0 * L (Pi.single 0 1) 1 * L (Pi.single 2 1) 2 + L (Pi.single 1 1) 0 *
      L (Pi.single 2 1) 1 * L (Pi.single 0 1) 2 + L (Pi.single 2 1) 0 * L (Pi.single 0 1) 1 * L (Pi.single 1 1) 2 -
      L (Pi.single 2 1) 0 * L (Pi.single 1 1) 1 * L (Pi.single 0 1) 2 := by
  have n01 : (0 : Fin 3) = 1 ↔ False := ⟨by decide, False.elim⟩
  have n02 : (0 : Fin 3) = 2 ↔ False := ⟨by decide, False.elim⟩
  have n10 : (1 : Fin 3) = 0 ↔ False := ⟨by decide, False.elim⟩
  have n12 : (1 : Fin 3) = 2 ↔ False := ⟨by decide, False.elim⟩
  have n20 : (2 : Fin 3) = 0 ↔ False := ⟨by decide, False.elim⟩
  have n21 : (2 : Fin 3) = 1 ↔ False := ⟨by decide, False.elim⟩
  let T : (Fin 3 → ℝ) [⋀^Fin 3]→ₗ[ℝ] ℝ :=
    { toFun := fun v => v 0 0 * v 1 1 * v 2 2 - v 0 0 * v 2 1 * v 1 2 - v 1 0 * v 0 1 * v 2 2 + v 1 0 * v 2 1 * v 0 2 +
        v 2 0 * v 0 1 * v 1 2 - v 2 0 * v 1 1 * v 0 2
      map_update_add' := fun {inst} v i x y => by
        rw [Subsingleton.elim inst (inferInstance : DecidableEq (Fin 3))]
        match i with
        | 0 => simp only [Function.update_apply, n10, n20, if_true, if_false, Pi.add_apply]; ring
        | 1 => simp only [Function.update_apply, n01, n21, if_true, if_false, Pi.add_apply]; ring
        | 2 => simp only [Function.update_apply, n02, n12, if_true, if_false, Pi.add_apply]; ring
      map_update_smul' := fun {inst} v i c x => by
        rw [Subsingleton.elim inst (inferInstance : DecidableEq (Fin 3))]
        match i with
        | 0 => simp only [Function.update_apply, n10, n20, if_true, if_false, Pi.smul_apply, smul_eq_mul]; ring
        | 1 => simp only [Function.update_apply, n01, n21, if_true, if_false, Pi.smul_apply, smul_eq_mul]; ring
        | 2 => simp only [Function.update_apply, n02, n12, if_true, if_false, Pi.smul_apply, smul_eq_mul]; ring
      map_eq_zero_of_eq' := fun v i j h hij => by
        have h' := fun k => congrFun h k
        match i, j, hij, h' with
        | 0, 1, _, h => simp only [h]; ring
        | 0, 2, _, h => simp only [h]; ring
        | 1, 0, _, h => simp only [h]; ring
        | 1, 2, _, h => simp only [h]; ring
        | 2, 0, _, h => simp only [h]; ring
        | 2, 1, _, h => simp only [h]; ring
        | 0, 0, hij, _ => exact absurd rfl hij
        | 1, 1, hij, _ => exact absurd rfl hij
        | 2, 2, hij, _ => exact absurd rfl hij }
  let e := Pi.basisFun ℝ (Fin 3)
  have h1 : T e = 1 := by
    have h (i j : Fin 3) : e i j = if j = i then 1 else 0 := by rw [Pi.basisFun_apply, Pi.single_apply]
    show e 0 0 * e 1 1 * e 2 2 - e 0 0 * e 2 1 * e 1 2 - e 1 0 * e 0 1 * e 2 2 + e 1 0 * e 2 1 * e 0 2 +
      e 2 0 * e 0 1 * e 1 2 - e 2 0 * e 1 1 * e 0 2 = 1
    simp only [h, n01, n02, n10, n12, n20, n21, if_true, if_false]
    ring
  have h2 := congrArg (fun S : (Fin 3 → ℝ) [⋀^Fin 3]→ₗ[ℝ] ℝ => S (L ∘ e)) (T.eq_smul_basis_det e)
  have h3 : T (L ∘ e) = LinearMap.det (L : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) := by
    have h4 : e.det (L ∘ e) = LinearMap.det (L : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) * e.det e :=
      e.det_comp (L : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) e
    refine h2.trans ?_
    show T e * e.det (L ∘ e) = _
    rw [h1, h4, e.det_self, one_mul, mul_one]
  have h5 : L ∘ e = fun k => L (Pi.single k 1) := funext fun k => congrArg L (Pi.basisFun_apply ℝ (Fin 3) k)
  rw [h5] at h3
  exact h3.symm

end QOU.HyperbolicVolume.Neumann
