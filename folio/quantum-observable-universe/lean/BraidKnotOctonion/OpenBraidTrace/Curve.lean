import BraidKnotOctonion.OpenBraidTrace.FiveTermCore

/-!
# The saddle curve of the open trace

`curve`: the identity of `FiveTermCore.core` on the curve `g (1 - t)(t g + t + 1) = 1 + t`, which parametrizes the
saddle points of the open trace of `σ₀ⁿ σ₁⁻¹` for every `n` at once.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {R G : Type*} [CommRing R] [AddCommGroup G] {L : Rˣ → G}

/-! A relation `1 - z = w` between signed quotients of units, checked after multiplying by the denominators. -/

theorem rel_pp {N D N' D' X Y : Rˣ} (hX : X = N / D) (hY : Y = N' / D') (h : ((D : R) - N) * D' = N' * D) :
    1 - (X : R) = Y := by
  rw [hX, hY, div_eq_mul_inv, div_eq_mul_inv, Units.val_mul, Units.val_mul]
  have e := D.mul_inv
  have e' := D'.mul_inv
  linear_combination (D⁻¹ : Rˣ) * (D'⁻¹ : Rˣ) * h - ((D : R) - N) * (D⁻¹ : Rˣ) * e' + (N' * (D'⁻¹ : Rˣ) - 1) * e

theorem rel_np {N D N' D' X Y : Rˣ} (hX : X = -(N / D)) (hY : Y = N' / D') (h : ((D : R) + N) * D' = N' * D) :
    1 - (X : R) = Y :=
  rel_pp (N := -N) (hX.trans (by mono)) hY (by push_cast; linear_combination h)

theorem rel_pn {N D N' D' X Y : Rˣ} (hX : X = N / D) (hY : Y = -(N' / D')) (h : ((D : R) - N) * D' = -(N' * D)) :
    1 - (X : R) = Y :=
  rel_pp (N' := -N') hX (hY.trans (by mono)) (by push_cast; linear_combination h)

theorem rel_nn {N D N' D' X Y : Rˣ} (hX : X = -(N / D)) (hY : Y = -(N' / D')) (h : ((D : R) + N) * D' = -(N' * D)) :
    1 - (X : R) = Y :=
  rel_pp (N := -N) (N' := -N') (hX.trans (by mono)) (hY.trans (by mono)) (by push_cast; linear_combination h)

set_option maxHeartbeats 1000000 in
/-- The identity on the curve `g (1 - t) (t g + t + 1) = 1 + t`. -/
theorem curve (hL : IsDilog L) {t g S t1 q m k n r : Rˣ}
    (eS : (S : R) = -(t * g + t + 1)) (et : (t1 : R) = 1 - t) (eq : (q : R) = g ^ 2 + g - 1) (em : (m : R) = g - 1)
    (ek : (k : R) = t * g + 1) (en : (n : R) = 1 + t) (er : (r : R) = t * g + 1 + t * (1 + t))
    (K : (g : R) * (1 - t) * (t * g + t + 1) = 1 + t) :
    (-2 : ℤ) • L (r / k) + (-2 : ℤ) • L (-(t / (r / k))) + (2 : ℤ) • L (-((g * (r / k)) / S)) +
      (2 : ℤ) • L (-((g * t * (r / k)) / (-(t * n / k)))) + (2 : ℤ) • L (1 / (q / m)) +
      (2 : ℤ) • L (-(S / (t ^ 2 * (q / m)))) +
      (-2 : ℤ) • L (-(S / (t ^ 2 * (g / q) * (q / m) ^ 2))) = 0 := by
  refine core hL (S := S) (g := g) (t := t) (e := g / q) (f := q / m) (p := -(t * n / k)) (P := r / k) (t1 := t1)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · -- r2
    exact rel_np (N := S * m ^ 2) (D := g * q * t ^ 2) (N' := g) (D' := q) (by mono) (by mono) (by
      push_cast; rw [eS, eq, em]; linear_combination (-g ^ 3 + 2 * g - 1) * K)
  · -- r3
    exact rel_pn (N := S * m) (D := g * t * t1) (N' := S * g * k) (D' := n) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en]; linear_combination (-g ^ 2 * t ^ 2 - g * t + t + 1) * K)
  · -- r6
    exact rel_nn (N := S * m) (D := g * t ^ 2) (N' := g) (D' := 1) (by mono) (by mono) (by
      push_cast; rw [eS, em]; linear_combination (-1) * K)
  · -- r7
    exact rel_nn (N := m) (D := g ^ 2 * t * t1) (N' := S * k) (D' := g * n) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en]; linear_combination (-g ^ 2 * t ^ 2 + g) * K)
  · -- r9
    exact rel_np (N := m) (D := S * g ^ 2 * t1) (N' := k) (D' := g * n) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en]; linear_combination (-g ^ 2 + g) * K)
  · -- r13
    exact rel_np (N := m * n * t) (D := S * g * k * t1) (N' := n) (D' := k) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en]; linear_combination (-g ^ 2 * t ^ 2 + g * t ^ 2 - g * t + t) * K)
  · -- r19
    exact rel_pp (N := m) (D := g) (N' := 1) (D' := g) (by mono) (by mono) (by
      push_cast; rw [em]; ring)
  · -- r21
    exact rel_nn (N := S * m) (D := q * t ^ 2) (N' := 1) (D' := q) (by mono) (by mono) (by
      push_cast; rw [eS, eq, em]; linear_combination (-g ^ 2 - g + 1) * K)
  · -- r23
    exact rel_pp (N := m) (D := q) (N' := g ^ 2) (D' := q) (by mono) (by mono) (by
      push_cast; rw [eq, em]; ring)
  · -- r34
    exact rel_nn (N := 1) (D := g * t) (N' := S * k * t1) (D' := n * t) (by mono) (by mono) (by
      push_cast; rw [eS, et, ek, en]; linear_combination (-g * t ^ 2 - t) * K)
  · -- r35
    exact rel_pn (N := g * t1) (D := 1) (N' := g * t) (D' := S) (by mono) (by mono) (by
      push_cast; rw [eS, et]; linear_combination (1) * K)
  · -- r37
    exact rel_nn (N := S * g * t1) (D := 1) (N' := t) (D' := 1) (by mono) (by mono) (by
      push_cast; rw [eS, et]; linear_combination (-1) * K)
  · -- r39
    exact rel_np (N := g * r) (D := S * k) (N' := n * t) (D' := S ^ 2 * k) (by mono) (by mono) (by
      push_cast; rw [eS, ek, en, er]; linear_combination (g ^ 3 * t ^ 3 + g ^ 2 * t ^ 3 + 3 * g ^ 2 * t ^ 2 + 2 * g * t ^ 2 + 3 * g * t + t + 1) * K)
  · -- r40
    exact rel_nn (N := k * t) (D := r) (N' := S * n) (D' := r) (by mono) (by mono) (by
      push_cast; rw [eS, ek, en, er]; ring)
  · -- r41
    exact rel_pn (N := r) (D := k) (N' := n * t) (D' := k) (by mono) (by mono) (by
      push_cast; rw [ek, en, er]; ring)
  · -- r42
    exact rel_nn (N := S * k ^ 2) (D := n ^ 2) (N' := m * r) (D' := g * n * t * t1) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en, er]; linear_combination (-g ^ 2 * t ^ 4 - g ^ 2 * t ^ 3 - 2 * g * t ^ 3 - 2 * g * t ^ 2 + t ^ 3 + 2 * t ^ 2 + 2 * t + 1) * K)
  · -- r43
    exact rel_pn (N := S * k) (D := n) (N' := S * m) (D' := g ^ 2 * t ^ 2 * t1) (by mono) (by mono) (by
      push_cast; rw [eS, et, em, ek, en]; linear_combination (g ^ 2 * t ^ 3 + g * t ^ 2 - t - 1) * K)
  · -- r44
    exact rel_pp (N := S ^ 2 * k * t1) (D := n * t) (N' := S) (D' := t) (by mono) (by mono) (by
      push_cast; rw [eS, et, ek, en]; linear_combination (-g * t ^ 3 - t ^ 3 - 2 * t ^ 2) * K)
  · -- r47
    exact rel_pp (N := t1) (D := 1) (N' := t) (D' := 1) (by mono) (by mono) (by
      push_cast; rw [et]; ring)
  · -- r54
    exact rel_np (N := m) (D := g * t1) (N' := g * k) (D' := n) (by mono) (by mono) (by
      push_cast; rw [et, em, ek, en]; linear_combination (1 - g) * K)
  · -- r61
    exact rel_pn (N := g * k * t1) (D := n) (N' := t) (D' := S) (by mono) (by mono) (by
      push_cast; rw [eS, et, ek, en]; linear_combination (g * t + 1) * K)
  · -- r62
    exact rel_pp (N := g * r) (D := n) (N' := S * k * t) (D' := n) (by mono) (by mono) (by
      push_cast; rw [eS, ek, en, er]; linear_combination (-t ^ 2 - 2 * t - 1) * K)
  · -- r63
    exact rel_pp (N := g * r * t1) (D := n) (N' := t ^ 2) (D' := S) (by mono) (by mono) (by
      push_cast; rw [eS, et, en, er]; linear_combination (g * t + t ^ 2 + t + 1) * K)

end BraidKnotOctonion.OpenBraidTrace
