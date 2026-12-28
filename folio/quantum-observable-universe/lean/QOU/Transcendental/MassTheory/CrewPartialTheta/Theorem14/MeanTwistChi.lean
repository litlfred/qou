import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12

/-!
# Resurgence of partial theta series: Theorem 1.4: `mean_twist_chi`

A step of `Theorem14`.

Archimedean step: T2 mean_twist_chi
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- The mean values of `χ(k) e(k² r)` vanish, for every rational number `r`. -/
theorem mean_twist_chi (hst : s.Coprime t) (hn : 0 < n) (hn' : n < s) (hm : 0 < m) (hm' : m < t)
    (r : ℚ) : ∑ k ∈ Finset.range (2 * s * t * r.den), twist (chi ℂ s t n m) r k = 0 := by
  obtain ⟨e, h1, h2, h3⟩ := exists_flip hst r.den r.den_ne_zero
  have hP : 0 < 2 * s * t * r.den := by
    have := r.den_pos
    have : 0 < s := by omega
    have : 0 < t := by omega
    positivity
  have h4 : ((2 * s * t : ℕ) : ℤ) ∣ e ^ 2 - 1 :=
    (Dvd.intro (2 * r.den : ℤ) (by push_cast; ring)).trans h3
  have h5 : ((2 * s * t * r.den : ℕ) : ℤ) ∣ e ^ 2 - 1 :=
    (Dvd.intro (2 : ℤ) (by push_cast; ring)).trans h3
  have hr : (r : ℂ) * r.den = r.num := by exact_mod_cast Rat.mul_den_eq_num r
  refine sum_eq_zero_of_flip (fun (x : ℂ) => (self_eq_neg (a := x)).1) hP (F := twist (chi ℂ s t n m) r)
      (fun k j => ?_) h5 fun k => ?_
  · rw [twist, twist, show k + ((2 * s * t * r.den : ℕ) : ℤ) * j =
      k + (2 * s * t : ℕ) * (r.den * j) by push_cast; ring, chi_add_mul]
    congr 1
    refine exp_eq_exp_iff_exists_int.2
      ⟨(2 * k * (2 * s * t) * j + (2 * s * t) ^ 2 * r.den * j ^ 2) * r.num, ?_⟩
    push_cast
    linear_combination (2 * π * I * (2 * k * (2 * s * t) * j +
      (2 * s * t) ^ 2 * r.den * j ^ 2)) * hr
  · obtain ⟨j, hj⟩ := h5
    have hj' : (e : ℂ) ^ 2 - 1 = 2 * s * t * r.den * j := by exact_mod_cast hj
    rw [twist, twist, chi_flip hn hn' hm hm' h1 h2 h4, neg_mul]
    congr 2
    refine exp_eq_exp_iff_exists_int.2 ⟨2 * s * t * j * k ^ 2 * r.num, ?_⟩
    push_cast
    linear_combination (2 * π * I * k ^ 2 * r) * hj' + (2 * π * I * (2 * s * t * j * k ^ 2)) * hr

end QOU.MassTheory.CrewPartialTheta
