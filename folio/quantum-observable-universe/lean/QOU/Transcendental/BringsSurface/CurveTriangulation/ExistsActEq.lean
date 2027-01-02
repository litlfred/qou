import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousSymmetries
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Points of equal shape and orientation form one orbit

Archimedean step: T3 `IsModel.exists_act_eq`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **Points of equal shape and orientation form one orbit.** -/
theorem IsModel.exists_act_eq (h : IsModel E) (S : Symmetries E) {x y : X} (hs : shape (E x) = shape (E y)) (hx : 0 ≤ orient (E x))
    (hy : 0 ≤ orient (E y)) : ∃ g, S.act g y = x := by
  have px := perim_pos ((h.isB x).forms_ne (h.ne x))
  have py := perim_pos ((h.isB y).forms_ne (h.ne y))
  obtain ⟨c, hc, hP, hQ⟩ := exists_smul_of_fold_eq ((h.isB y).forms_ne (h.ne y))
    ((h.isB x).forms_ne (h.ne x)) hs
    (by rw [orient] at hy; exact zero_mul (perim _ _ ^ 2) ▸ (le_div_iff₀ (pow_pos py 2)).1 hy)
    (by rw [orient] at hx; exact zero_mul (perim _ _ ^ 2) ▸ (le_div_iff₀ (pow_pos px 2)).1 hx)
  obtain ⟨l, m, g, hl, hm, he⟩ := (h.isB y).exists_scale
    (fun n hn a => IsAlgClosed.exists_pow_nat_eq a hn) (h.isB x) (h.ne y) c hc hP hQ
  obtain ⟨d, hd, h1⟩ := S.act_spec g⁻¹ y
  refine ⟨g⁻¹, h.eq_of (v := E y ∘ g) (d := m⁻¹ * l) (mul_ne_zero (inv_ne_zero hm) hl) (by rw [h1, inv_inv]) ?_⟩
  rw [mul_smul, ← he, smul_smul, inv_mul_cancel₀ hm, one_smul]

end QOU.Brings.CurveChambers
