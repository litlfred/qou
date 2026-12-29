import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsChamberPoint

/-!
# Crossing a side in the curve

Archimedean step: T3 `IsModel.curvePoint_nb`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The point of the curve with weights `t` in the chamber `i`. -/
noncomputable def Symmetries.curvePoint (S : Symmetries E) (s : (Fin 3 → ℝ) → X) (i : Fin 240) (t : Fin 3 → ℝ) : X :=
  S.act (pm i) (if sg i then S.kappa (s t) else s t)

/-- A chamber and the chamber across a side agree on that side. -/
theorem IsModel.curvePoint_nb (h : IsModel E) (S : Symmetries E) {s : (Fin 3 → ℝ) → X}
    (hstd : ∀ e, ∀ t ∈ Tri, t e = 0 → S.kappa (s t) = S.act (std e) (s t)) {t : Fin 3 → ℝ} (ht : t ∈ Tri) {e : Fin 3} (h0 : t e = 0) (i : Fin 240) :
    S.curvePoint s (nb e i) t = S.curvePoint s i t := by
  have k := hstd e t ht h0
  have hq : std e * std e = 1 := by fin_cases e <;> decide
  rw [Symmetries.curvePoint, Symmetries.curvePoint, pm_nb, sg_nb, (h.act_laws S).2.1]
  cases sg i
  · simp only [Bool.not_false, if_true, Bool.false_eq_true, if_false]
    rw [k, ← (h.act_laws S).2.1 (std e), hq, (h.act_laws S).1]
  · simp only [Bool.not_true, Bool.false_eq_true, if_false, if_true]
    rw [k]

end QOU.Brings.CurveChambers
