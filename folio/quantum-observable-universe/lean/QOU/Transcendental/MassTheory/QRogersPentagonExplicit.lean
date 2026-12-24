import QOU.Transcendental.MassTheory.LiTwoTwoSided
import QOU.Transcendental.MassTheory.QLogTwoSided

/-!
# The `q`-Rogers pentagon with an explicit remainder

`QRogersPentagonEstimate` bounds the remainder by `C_K (q-1)²` on a compact `K ⊆ (0,1)²`, for `q ≥ 1/2`,
with a constant obtained from a maximum on `K`. Here the bound is a closed formula in `u, v, q`, valid for
every `q > 0` and every `(u, v) ∈ (0,1)²`. With `x = (q-1)²/q`, `α = u(1-v)/(1-uv)`, `β = v(1-u)/(1-uv)`,
`g(z) = z/(1-z) - Li₂ z` and `e(y) = y/(1-y)² + log(1-y)`, the remainder `Rem` satisfies

    -(x/6)(g(u) + g(v)) ≤ Rem ≤ (x/6)(g(uv) + g(α) + g(β) - log(1-α) e(β) - log(1-β) e(α)).

This is a corollary of the two one-variable bounds and Abel's five-term relation; no new analysis enters.

Archimedean step: T2 qRogers_pentagon_explicit
-/

namespace QOU.Transcendental.MassTheory.QRogersPentagonExplicit

open QRogersPentagonEstimate LiTwoTwoSided QLogTwoSided LiTwoFiveTermLogForm
open QPochhammer (LiTwo)

/-- `g(z) = z/(1-z) - Li₂ z = ∑ (1 - 1/n²) zⁿ`. -/
noncomputable def g (z : ℝ) : ℝ := z / (1 - z) - LiTwo z

/-- `e(y) = y/(1-y)² + log(1-y) = ∑ (n - 1/n) yⁿ`. -/
noncomputable def e (y : ℝ) : ℝ := y / (1 - y) ^ 2 + Real.log (1 - y)

/-- **The `q`-Rogers pentagon, explicit two-sided remainder.** -/
theorem qRogers_pentagon_explicit {q u v : ℝ} (hq : 0 < q) (hu0 : 0 < u) (hu1 : u < 1)
    (hv0 : 0 < v) (hv1 : v < 1) {α β Rem : ℝ} (hα : α = u * (1 - v) / (1 - u * v))
    (hβ : β = v * (1 - u) / (1 - u * v))
    (hRem : Rem = Li2q q u + Li2q q v - Li2q q (u * v) - Li2q q α - Li2q q β
      - logq q ((1 - u) / (1 - u * v)) * logq q ((1 - v) / (1 - u * v))) :
    -((q - 1) ^ 2 / q / 6 * (g u + g v)) ≤ Rem ∧
      Rem ≤ (q - 1) ^ 2 / q / 6 *
        (g (u * v) + g α + g β - Real.log (1 - α) * e β - Real.log (1 - β) * e α) := by
  have huv : u * v < 1 := by nlinarith
  have hd : 0 < 1 - u * v := by linarith
  have hα0 : 0 < α := by rw [hα]; exact div_pos (mul_pos hu0 (by linarith)) hd
  have hβ0 : 0 < β := by rw [hβ]; exact div_pos (mul_pos hv0 (by linarith)) hd
  have hα1 : α < 1 := by rw [hα, div_lt_one hd]; nlinarith
  have hβ1 : β < 1 := by rw [hβ, div_lt_one hd]; nlinarith
  have hxa : (1 - u) / (1 - u * v) = 1 - α := by rw [hα, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq hd.ne']; ring
  have hxb : (1 - v) / (1 - u * v) = 1 - β := by rw [hβ, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq hd.ne']; ring
  have hcl := liTwo_fiveTerm hu0 hu1 hv0 hv1
  rw [← hα, ← hβ, hxa, hxb] at hcl
  rw [hxa, hxb] at hRem
  obtain ⟨u0, u1⟩ := liTwo_sub_bounds hq hu0.le hu1
  obtain ⟨v0, v1⟩ := liTwo_sub_bounds hq hv0.le hv1
  obtain ⟨w0, w1⟩ := liTwo_sub_bounds hq (mul_pos hu0 hv0).le huv
  obtain ⟨a0, a1⟩ := liTwo_sub_bounds hq hα0.le hα1
  obtain ⟨b0, b1⟩ := liTwo_sub_bounds hq hβ0.le hβ1
  obtain ⟨la0, la1⟩ := log_sub_bounds hq hα0.le hα1
  obtain ⟨lb0, lb1⟩ := log_sub_bounds hq hβ0.le hβ1
  have hA : 0 ≤ -Real.log (1 - α) := neg_nonneg.2 (Real.log_nonpos (by linarith) (by linarith))
  have hB : 0 ≤ -Real.log (1 - β) := neg_nonneg.2 (Real.log_nonpos (by linarith) (by linarith))
  have hA' : 0 ≤ -logq q (1 - α) := by
    rw [logq, ← tsum_neg]
    refine tsum_nonneg fun n => ?_
    have hs := (SymQIntReciprocalBound.inv_symQInt_bound hq (n := n + 1) (by omega)).1
    have h1 : ((-1 : ℝ) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
    have h2 : -((-1) ^ n * (1 - α - 1) ^ (n + 1) / SymQIntReciprocalBound.symQInt q (n + 1)) =
        α ^ (n + 1) * (SymQIntReciprocalBound.symQInt q (n + 1))⁻¹ := by
      rw [show (1 - α - 1) = -1 * α by ring, mul_pow, pow_succ (-1 : ℝ) n, div_eq_mul_inv]
      linear_combination α ^ (n + 1) * (SymQIntReciprocalBound.symQInt q (n + 1))⁻¹ * h1
    rw [h2]; positivity
  have eα : e α = α / (1 - α) ^ 2 + Real.log (1 - α) := rfl
  have eβ : e β = β / (1 - β) ^ 2 + Real.log (1 - β) := rfl
  rw [← eα] at la1
  rw [← eβ] at lb1
  have G : ∀ z, z / (1 - z) - LiTwo z = g z := fun _ => rfl
  rw [G] at u1 v1 w1 a1 b1
  generalize (q - 1) ^ 2 / q / 6 = t at *
  generalize Real.log (1 - α) = A at *
  generalize Real.log (1 - β) = B at *
  generalize logq q (1 - α) = a at *
  generalize logq q (1 - β) = b at *
  -- the product difference `AB - ab = A(B - b) + b(A - a)`
  have p0 : 0 ≤ A * B - a * b := by linarith [mul_nonneg hB la0, mul_nonneg hA' lb0]
  have p1 : A * B - a * b ≤ -A * (t * e β) + -B * (t * e α) := by
    linarith [mul_le_mul_of_nonneg_left lb1 hA, mul_le_mul_of_nonneg_left la1 hB,
      mul_nonneg la0 lb0]
  constructor <;> linarith

end QOU.Transcendental.MassTheory.QRogersPentagonExplicit
