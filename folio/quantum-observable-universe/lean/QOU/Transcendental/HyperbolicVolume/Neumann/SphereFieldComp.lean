import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply

/-!
# The radial field transforms as a 2-form

Archimedean step: T3 sphereField_of_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm

/-- **The field of `X' ∘ φ` is the pullback of the field of `X'`.** -/
theorem sphereField_of_comp {ψ : ℝ → ℝ} {X X' : (Fin 3 → ℝ) → Fin 4 → ℝ} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)}
    {p : Fin 3 → ℝ} (hφ : HasFDerivAt φ L p) (hX' : ∀ i, DifferentiableAt ℝ (fun q => X' q i) (φ p)) (h : ∀ᶠ q in 𝓝 p, X' (φ q) = X q)
    (i : Fin 3) : (L.det : ℂ) * sphereField ψ X' (φ p) i = ∑ j, (L (Pi.single j 1) i : ℂ) * sphereField ψ X p j := by
  have e : ∀ k m, dX X p k m = ∑ n, L (Pi.single k 1) n * dX X' (φ p) n m := fun k m => by
    have h1 : HasFDerivAt (fun q => X q m) ((fderiv ℝ (fun q => X' q m) (φ p)).comp L) p :=
      ((hX' m).hasFDerivAt.comp p hφ).congr_of_eventuallyEq (h.mono fun q hq => congrFun hq.symm m)
    have h2 : L (Pi.single k 1) = ∑ n, L (Pi.single k 1) n • (Pi.single n (1 : ℝ) : Fin 3 → ℝ) := by
      funext t; simp [Finset.sum_apply, Pi.single_apply]
    show fderiv ℝ (fun q => X q m) p (Pi.single k 1) = _
    rw [h1.fderiv, ContinuousLinearMap.comp_apply]
    conv_lhs => rw [h2]
    rw [map_sum]
    exact Finset.sum_congr rfl fun n _ => by rw [map_smul]; rfl
  rw [det_fin_three_apply, Fin.sum_univ_three]
  simp only [sphereField, sphereCoeff, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
    h.self_of_nhds, tri, tail, vec_zero, vec_one, vec_two, e, Fin.sum_univ_three]
  push_cast
  fin_cases i <;> simp <;> ring

end QOU.HyperbolicVolume.Neumann
