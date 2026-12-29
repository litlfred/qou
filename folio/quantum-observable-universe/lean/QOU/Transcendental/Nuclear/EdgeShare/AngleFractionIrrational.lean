import Mathlib.NumberTheory.Real.Irrational
import QOU.Core.EdgeShareTraceAlgebra
import QOU.Transcendental.Nuclear.EdgeShare.Endpoints

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The angle fraction is irrational on every partly closed FCC edge class

`arccos (1/3)/π` is irrational (Chebyshev: `3ⁿ cos(nθ)` is an integer prime to 3,
`QOU.Core.EdgeShareTraceAlgebra.three_pow_mul_eq_u`), so `angleFraction t o` is irrational
whenever `t ≠ o`: the classes t1o0, t2o0, t2o1.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Real QOU.Core.EdgeShareTraceAlgebra

theorem angleFraction_irrational {t o : ℕ} (hto : t ≠ o) : Irrational (angleFraction t o) := by
  have hirr : Irrational (arccos (1 / 3) / π) := by
    rintro ⟨r, hr⟩
    set θ := arccos (1 / 3) with hθdef
    have hcos : cos θ = 1 / 3 := cos_arccos (by norm_num) (by norm_num)
    have hden : (r.den : ℝ) ≠ 0 := by exact_mod_cast r.den_nz
    have hmul : (r.den : ℝ) * θ = (r.num : ℝ) * π := by
      have : (r : ℝ) = r.num / r.den := by exact_mod_cast (Rat.num_div_den r).symm
      have hπ : π ≠ 0 := pi_ne_zero
      field_simp at hr
      rw [this] at hr
      field_simp at hr
      linarith
    have hsin : sin ((r.den : ℝ) * θ) = 0 := by rw [hmul]; exact sin_int_mul_pi _
    have hsq : cos ((r.den : ℝ) * θ) ^ 2 = 1 := by
      nlinarith [sin_sq_add_cos_sq ((r.den : ℝ) * θ)]
    have hu := (three_pow_mul_eq_u (c := cos θ) (by rw [hcos]; norm_num)
      (fun n => cos ((n : ℝ) * θ)) (by simp) (by simp)
      (fun n => by
        have e1 : ((n + 2 : ℕ) : ℝ) * θ = ((n + 1 : ℕ) : ℝ) * θ + θ := by push_cast; ring
        have e2 : (n : ℝ) * θ = ((n + 1 : ℕ) : ℝ) * θ - θ := by push_cast; ring
        (try simp only [])
        rw [e1, e2, cos_add, cos_sub]; ring) r.den).1
    have hint : (u r.den : ℝ) ^ 2 = (9 : ℝ) ^ r.den := by
      rw [← hu, mul_pow, hsq, mul_one, ← pow_mul, show (9 : ℝ) = 3 ^ 2 by norm_num, ← pow_mul,
        mul_comm]
    exact u_sq_ne r.den r.den_nz (by exact_mod_cast hint)
  have heq : angleFraction t o =
      ((o : ℚ) / 2 : ℚ) + (((t : ℚ) - o) / 2 : ℚ) * (arccos (1 / 3) / π) := by
    unfold angleFraction
    have hπ : π ≠ 0 := pi_ne_zero
    push_cast
    field_simp
    ring
  rw [heq]
  have hq : (((t : ℚ) - o) / 2 : ℚ) ≠ 0 := by
    have : (t : ℚ) ≠ o := by exact_mod_cast hto
    intro h; apply this; linarith [h]
  exact (hirr.ratCast_mul hq).ratCast_add _

end QOU.Nuclear.EdgeShareTraceNoGo
