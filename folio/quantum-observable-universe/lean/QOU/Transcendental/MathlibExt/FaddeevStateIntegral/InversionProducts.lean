import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.Defs

/-!
# `FaddeevStateIntegral`, step 1 of 4: `inversion_products`

One archimedean step per module; the overview is in `FaddeevStateIntegral.lean`.

Archimedean step: T2 inversion_products
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)
open MathlibExt.JacobiTripleProductAnalytic (jacobiTripleProduct)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)


variable {b w : ℂ}

/-- The product of the two values, for `Im b > 0`, as products in `q = e(b²)` and `q̃ = e(−b⁻²)`. -/
theorem inversion_products (hb : 0 < b.re) (hi : 0 < b.im) (h1 : ‖e (b * w)‖ < 1)
    (h2 : ‖e (b * (b + b⁻¹ - w))‖ < 1) :
    extension b w * extension b (b + b⁻¹ - w) * qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) =
      -(e (b * w))⁻¹ * ((-I * b ^ 2) ^ (1 / 2 : ℂ) *
        e ((b * w + (b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2))) * qPochInf (e (b ^ 2)) (e (b ^ 2)) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
  have hd : dualNome b = e (-1 / b ^ 2) := by
    unfold dualNome e; congr 1; field_simp
  have hq : ‖e (b ^ 2)‖ < 1 := hn ▸ norm_nome_lt_one hb hi
  have hq' : ‖e (-1 / b ^ 2)‖ < 1 := hd ▸ norm_dualNome_lt_one hb hi
  have m1 : ∀ v, expMul b v = e (b * v) := fun v => by unfold expMul e; congr 1; ring
  have m2 : ∀ v, expMul b⁻¹ v = e (v / b) := fun v => by unfold expMul e; congr 1; ring
  have e1 : e 1 = 1 := QOU.QCalculus.GaroufalidisWheelerSlash.e_one
  have ei : ∀ x, e (-x) = (e x)⁻¹ := fun x =>
    eq_inv_of_mul_eq_one_left (by rw [← e_add, neg_add_cancel]; simp [e])
  have n1 : qPochInf (e (b * w)) (e (b ^ 2)) ≠ 0 :=
    MathlibExt.QEulerSeries.pochInf_ne_zero hq h1
  have n2 : qPochInf (e (b * (b + b⁻¹ - w))) (e (b ^ 2)) ≠ 0 :=
    MathlibExt.QEulerSeries.pochInf_ne_zero hq h2
  have x2 : e (b * (b + b⁻¹ - w)) = e (b ^ 2) * (e (b * w))⁻¹ := by
    rw [← ei, ← e_add, show b * (b + b⁻¹ - w) = b ^ 2 + -(b * w) + 1 by field_simp; ring, e_add _ 1,
      e1, mul_one]
  have x3 : e (-1 / b ^ 2) * e ((b + b⁻¹ - w) / b) = (e (w / b))⁻¹ := by
    rw [← ei, ← e_add, show -1 / b ^ 2 + (b + b⁻¹ - w) / b = -(w / b) + 1 by field_simp; ring,
      e_add _ 1, e1, mul_one]
  rw [extension_eq_div hb hi (by rw [m1, hn]; exact n1),
    extension_eq_div hb hi (by rw [m1, hn]; exact n2), hn, hd, m1, m1, m2, m2, x3]
  have t1 := jacobiTripleProduct (e (b * w)) _ (e_ne_zero _) (e_ne_zero (b ^ 2)) hq
  have t2 := jacobiTripleProduct (e (w / b)) _ (e_ne_zero _) (e_ne_zero (-1 / b ^ 2)) hq'
  have hS := th_S (b * w) (pow_ne_zero 2 hb0)
  rw [show b * w / b ^ 2 = w / b by field_simp] at hS
  unfold th at hS
  rw [t1, t2] at hS
  have s1 := qPochInf_eq_mul_shift (e (b * w)) hq
  have s2 := qPochInf_eq_mul_shift (e (b * w))⁻¹ hq
  rw [x2] at n2 ⊢
  rw [mul_comm (e (b * w)) (e (b ^ 2))] at s1
  rw [mul_comm (e (b * w))⁻¹ (e (b ^ 2))] at s2
  have hX := e_ne_zero (b * w)
  rw [div_mul_div_comm, div_mul_eq_mul_div, div_eq_iff (mul_ne_zero n1 n2)]
  generalize qPochInf (e (-1 / b ^ 2) * e (w / b)) (e (-1 / b ^ 2)) = A at *
  generalize qPochInf (e (w / b))⁻¹ (e (-1 / b ^ 2)) = B at *
  generalize qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) = C at *
  generalize qPochInf (e (b ^ 2)) (e (b ^ 2)) = D at *
  rw [hS, s2, s1]
  field_simp
  ring

end Complex.Faddeev
