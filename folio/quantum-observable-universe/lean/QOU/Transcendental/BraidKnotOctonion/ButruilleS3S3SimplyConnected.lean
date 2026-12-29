import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3
import QOU.Transcendental.MathlibExt.DotSphereSimplyConnected
import QOU.Transcendental.MathlibExt.ProductSimplyConnected

/-!
# The model `S³ × S³` is simply connected

The group `SU(2)` is homeomorphic to the sphere `x · x = 1` in `ℝ⁴`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.simplyConnected_modelS3S3`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

/-- **The model `S³ × S³` is simply connected.** -/
theorem simplyConnected_modelS3S3 {t : ℝ} (ht : 3 * t ^ 2 = 1) :
    SimplyConnectedSpace (modelS3S3 ht).X.M := by
  have h1 (x : {x : Fin 4 → ℝ // dotProduct x x = 1}) : x.1 0 * x.1 0 +
      dotProduct ![x.1 1, x.1 2, x.1 3] ![x.1 1, x.1 2, x.1 3] = 1 := by
    refine Eq.trans ?_ x.2
    simp only [dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, ← add_assoc]; rfl
  have h2 (p : SU 2) : dotProduct ![re p, im p 0, im p 1, im p 2] ![re p, im p 0, im p 1, im p 2] =
      1 := by
    refine Eq.trans ?_ (norm p)
    simp only [dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, ← add_assoc]; rfl
  have hx (i : Fin 4) : Continuous fun x : {x : Fin 4 → ℝ // dotProduct x x = 1} => x.1 i :=
    (continuous_apply i).comp continuous_subtype_val
  have hi (i : Fin 3) : Continuous fun p : SU 2 => im p i := (continuous_apply i).comp continuous_im
  let e : {x : Fin 4 → ℝ // dotProduct x x = 1} ≃ₜ SU 2 :=
    { toFun := fun x => mk (x.1 0) ![x.1 1, x.1 2, x.1 3] (h1 x)
      invFun := fun p => ⟨![re p, im p 0, im p 1, im p 2], h2 p⟩
      left_inv := fun x => Subtype.ext (funext fun i => by fin_cases i <;> rfl)
      right_inv := fun p => ext rfl (by
        rw [im_mk]; funext i; fin_cases i <;> rfl)
      continuous_toFun := continuous_mk (hx 0)
        (continuous_pi fun i => by fin_cases i; exacts [hx 1, hx 2, hx 3]) h1
      continuous_invFun := Continuous.subtype_mk (continuous_pi fun i => by
        fin_cases i; exacts [continuous_re, hi 0, hi 1, hi 2]) _ }
  have h3 := simplyConnectedSpace_dotSphere e (by simp)
  exact simplyConnectedSpace_prod (Homeomorph.refl _) h3 h3

end QOU.Eightfold.ButruilleNK.SU2
