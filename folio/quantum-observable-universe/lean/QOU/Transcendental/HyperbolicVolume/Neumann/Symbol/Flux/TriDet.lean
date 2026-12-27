import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Complex.Basic

/-!
# The determinant of a vector field and two vector functions

Archimedean step: T3 fderiv_triDet
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

/-- The determinant of a complex vector and two real vectors. -/
def triDet (w : Fin 3 → ℂ) (a b : Fin 3 → ℝ) : ℂ :=
  w 0 * (a 1 * b 2 - a 2 * b 1) + w 1 * (a 2 * b 0 - a 0 * b 2) + w 2 * (a 0 * b 1 - a 1 * b 0)

/-- **The derivative of the determinant.** -/
theorem fderiv_triDet {w : (Fin 3 → ℝ) → Fin 3 → ℂ} {a b : (Fin 3 → ℝ) → Fin 3 → ℝ} {q : Fin 3 → ℝ} (hw : ∀ i, DifferentiableAt ℝ (fun r => w r i) q)
    (ha : ∀ i, DifferentiableAt ℝ (fun r => (a r i : ℂ)) q) (hb : ∀ i, DifferentiableAt ℝ (fun r => (b r i : ℂ)) q) {v : Fin 3 → ℝ} {w' a' b' : Fin 3 → ℂ}
    (ew : ∀ i, fderiv ℝ (fun r => w r i) q v = w' i) (ea : ∀ i, fderiv ℝ (fun r => (a r i : ℂ)) q v = a' i)
    (eb : ∀ i, fderiv ℝ (fun r => (b r i : ℂ)) q v = b' i) :
    fderiv ℝ (fun r => triDet (w r) (a r) (b r)) q v = triDet w' (a q) (b q) +
      (w q 0 * (a' 1 * b q 2 + a q 1 * b' 2 - (a' 2 * b q 1 + a q 2 * b' 1)) + w q 1 * (a' 2 * b q 0 + a q 2 * b' 0 - (a' 0 * b q 2 + a q 0 * b' 2)) +
        w q 2 * (a' 0 * b q 1 + a q 0 * b' 1 - (a' 1 * b q 0 + a q 1 * b' 0))) := by
  have dw := fun i => (hw i).hasFDerivAt
  have da := fun i => (ha i).hasFDerivAt
  have db := fun i => (hb i).hasFDerivAt
  have h := (((dw 0).mul (((da 1).mul (db 2)).sub ((da 2).mul (db 1)))).add ((dw 1).mul (((da 2).mul (db 0)).sub ((da 0).mul (db 2))))).add
    ((dw 2).mul (((da 0).mul (db 1)).sub ((da 1).mul (db 0))))
  have h' : fderiv ℝ (fun r => triDet (w r) (a r) (b r)) q = _ := h.fderiv
  rw [h']
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, triDet, ew, ea, eb, Pi.sub_apply, Pi.mul_apply]
  ring

end QOU.HyperbolicVolume.Neumann
