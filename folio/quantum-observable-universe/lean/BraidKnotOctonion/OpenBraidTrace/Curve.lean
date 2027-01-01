import BraidKnotOctonion.OpenBraidTrace.FiveTermCore

/-!
# The saddle curve of the open trace

`curve`: the identity of `FiveTermCore.core` on the curve `g (1 - t)(t g + t + 1) = 1 + t`, which parametrizes the
saddle points of the open trace of `σ₀ⁿ σ₁⁻¹` for every `n` at once.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {F G : Type*} [Field F] [AddCommGroup G] {L : F → G}

/-- The identity on the curve `g (1 - t) (t g + t + 1) = 1 + t`. -/
theorem curve (hL : IsDilog L) {t g S p P t1 q m k n : F} (ht : t ≠ 0) (hg : g ≠ 0) (hS0 : S ≠ 0) (hP : P ≠ 0)
    (ht1 : t1 ≠ 0) (hq : q ≠ 0) (hm : m ≠ 0) (hk : k ≠ 0) (hn : n ≠ 0)
    (eS : S = -(t * g + t + 1)) (et : t1 = 1 - t) (eq : q = g ^ 2 + g - 1) (em : m = g - 1) (ek : k = t * g + 1)
    (en : n = 1 + t) (ep : p = -(t * n / k)) (eP : P = 1 - p) (K : g * (1 - t) * (t * g + t + 1) = 1 + t) :
    (-2 : ℤ) • L P + (-2 : ℤ) • L (-(t / P)) + (2 : ℤ) • L (-((g * P) / S)) +
      (2 : ℤ) • L (-((g * t * P) / p)) + (2 : ℤ) • L (1 / (q / m)) +
      (2 : ℤ) • L (-(S / (t ^ 2 * (q / m)))) +
      (-2 : ℤ) • L (-(S / (t ^ 2 * (g / q) * (q / m) ^ 2))) = 0 := by
  have hP' : P = (k + t * n) / k := by rw [eP, ep]; field_simp; ring
  have hr : k + t * n ≠ 0 := by intro h; rw [h, zero_div] at hP'; exact hP hP'
  generalize er : k + t * n = r at hP' hr
  refine core hL (S := S) (g := g) (t := t) (e := g / q) (f := q / m) (p := p)
    (P := P) (t1 := t1) hS0 hg ht (div_ne_zero hg hq) (div_ne_zero hq hm)
    (by rw [ep]; exact neg_ne_zero.2 (div_ne_zero (mul_ne_zero ht hn) hk)) hP ht1
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · -- r2
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (1 - g) * K
  · -- r3
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-g ^ 2 * t ^ 2 - g * t + t + 1) * K
  · -- r6
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-1) * K
  · -- r7
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-g * t ^ 2 + 1) * K
  · -- r9
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (1 - g) * K
  · -- r13
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-t*(g - 1)) * K
  · -- r19
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    ring1
  · -- r21
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-1) * K
  · -- r23
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    ring1
  · -- r34
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-g * t - 1) * K
  · -- r35
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (1) * K
  · -- r37
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-1) * K
  · -- r39
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-g * t - 1) * K
  · -- r40
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    ring1
  · -- r41
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    ring1
  · -- r42
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-g ^ 2 * t ^ 3 - 2*g * t ^ 2 + t ^ 2 + t + 1) * K
  · -- r43
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (g ^ 2 * t ^ 3 + g * t ^ 2 - t - 1) * K
  · -- r44
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-t*(g * t + t + 2)) * K
  · -- r47
    clear eP; clear hP' ep; field_simp
    subst er eS et eq em ek en
    ring1
  · -- r54
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (1 - g) * K
  · -- r61
    clear eP; rw [ep]; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (g * t + 1) * K
  · -- r62
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (-t - 1) * K
  · -- r63
    clear eP; rw [ep]; rw [hP']; clear hP' ep; field_simp
    subst er eS et eq em ek en
    linear_combination (g * t + t ^ 2 + t + 1) * K

end BraidKnotOctonion.OpenBraidTrace
