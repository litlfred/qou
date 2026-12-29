import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.ExistsBasisVector

/-!
# Gauss's linking integral under a linear map: `signed_permutation`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- A map that permutes the basis vectors up to sign is an isometry, and its determinant is a
sign. -/
lemma signed_permutation {j : Fin 3 → Fin 3} {s : Fin 3 → ℝ} (hs : ∀ i, s i ^ 2 = 1)
    (h : LinearMap.det (colMap fun i => s i • (Pi.single (j i) 1 : E3)) ≠ 0) :
    (∀ x, colMap (fun i => s i • (Pi.single (j i) 1 : E3)) x ⬝ᵥ
      colMap (fun i => s i • (Pi.single (j i) 1 : E3)) x = x ⬝ᵥ x) ∧
      LinearMap.det (colMap fun i => s i • (Pi.single (j i) 1 : E3)) ^ 2 = 1 := by
  have h2 : LinearMap.det (colMap fun i => s i • (Pi.single (j i) 1 : E3)) =
      (s 0 * s 1 * s 2) * det3 (Pi.single (j 0) 1) (Pi.single (j 1) 1) (Pi.single (j 2) 1) := by
    rw [det_colMap, ← det3_eq_basis_det]
    simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
  have h3 : (s 0 * s 1 * s 2) ^ 2 = 1 := by simp only [mul_pow, hs, mul_one]
  rw [h2] at h
  have h4 := right_ne_zero_of_mul h
  have h0 := hs 0
  have h1 := hs 1
  have h5 := hs 2
  rw [h2, mul_pow, h3, one_mul]
  simp only [colMap_apply]
  generalize j 0 = j₀ at *
  generalize j 1 = j₁ at *
  generalize j 2 = j₂ at *
  fin_cases j₀ <;> fin_cases j₁ <;> fin_cases j₂ <;>
    first
    | (exfalso; apply h4; simp [det3_expand]; done)
    | (refine ⟨fun x => ?_, by simp [det3_expand]⟩
       simp [dotProduct, Fin.sum_univ_three]
       linear_combination x 0 ^ 2 * h0 + x 1 ^ 2 * h1 + x 2 ^ 2 * h5)

end MathlibExt.KhesinClosed
