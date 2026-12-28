import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.IsLiftOfExp

/-!
# The Rogers dilogarithm on the sheets of the cover

If the logarithms `a` and `b` of the point `(z, a, b)` change by `s π i` and `t π i`, the Rogers dilogarithm changes by
`½ π i (t a - s b)` and a multiple of `½ π²`. The multiple depends on the signs `exp a = ± z` and `exp (-b) = ± (1 - z)` only.

Archimedean step: T3 rog_shift
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- **The change of the Rogers dilogarithm.** -/
theorem rog_shift {z a b : ℂ} (h0 : z ≠ 0) (h1 : 1 - z ≠ 0) {p q : ℤ} (ha : exp (a - p * (Real.pi * I)) = z)
    (hb : exp (-(b - q * (Real.pi * I))) = 1 - z) (s t : ℤ) :
    rog (z, a + s * (Real.pi * I), b + t * (Real.pi * I)) =
      rog (z, a, b) + cls (Real.pi * I / 2 * (t * a - s * b) + (t * p + s * q) * Real.pi ^ 2 / 2) := by
  have e1 : exp (a - p * (Real.pi * I)) = exp (log z) := by rw [ha, exp_log h0]
  have e2 : exp (-(b - q * (Real.pi * I))) = exp (log (1 - z)) := by rw [hb, exp_log h1]
  obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 e1
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 e2
  have hI := I_sq
  have key : cls ((s * (Real.pi * I) * log (1 - z) + t * (Real.pi * I) * log z) / 2) =
      cls (Real.pi * I / 2 * (t * a - s * b) + (t * p + s * q) * Real.pi ^ 2 / 2) := by
    refine cls_eq (s * n + t * m - s * q) ?_
    have h2 : log (1 - z) = -b + q * (Real.pi * I) - n * (2 * Real.pi * I) := by linear_combination -hn
    have h3 : log z = a - p * (Real.pi * I) - m * (2 * Real.pi * I) := by linear_combination -hm
    rw [h2, h3]
    push_cast
    linear_combination (Real.pi ^ 2 * (s * q - 2 * s * n - t * p - 2 * t * m) / 2 : ℂ) * hI
  rw [← key]
  unfold rog
  split_ifs with h
  · rw [← map_add]; congr 1; dsimp only; ring
  · rw [← map_add]; congr 1; dsimp only; ring

end ExtendedBloch
