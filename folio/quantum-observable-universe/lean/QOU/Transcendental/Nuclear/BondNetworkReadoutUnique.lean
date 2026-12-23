import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# What the trace fixes about the bond weight

Networks form a commutative monoid under disjoint union, and the trace ratio `ρ` (bonded over free) is
multiplicative on it. A binding readout that is additive over separate networks, and does not decrease
when the ratio gets smaller, is a multiple of `-log ρ`. The multiple is one energy unit, and nothing in
the trace fixes it. The logarithm needs the real numbers.
-/

namespace QOU.Nuclear.BondNetwork

/-- **The readout is unique up to one unit.** For any two networks with ratio below one, the readouts
are in the proportion of the logarithms of the ratios. -/
theorem readout_proportional {M : Type*} [CommMonoid M] (ρ : M →* ℝ) (hρ : ∀ x, 0 < ρ x)
    (B : M → ℝ) (hadd : ∀ x y, B (x * y) = B x + B y) (hmono : ∀ x y, ρ x ≤ ρ y → B y ≤ B x)
    {x y : M} (hx : ρ x < 1) (hy : ρ y < 1) :
    B x * Real.log (ρ y) = B y * Real.log (ρ x) := by
  have hone : B 1 = 0 := by have := hadd 1 1; rw [mul_one] at this; linarith
  have hpow : ∀ (z : M) (n : ℕ), B (z ^ n) = n * B z := by
    intro z n
    induction n with
    | zero => simp [hone]
    | succ n ih => rw [pow_succ, hadd, ih]; push_cast; ring
  -- one inequality; the other follows by exchanging `x` and `y`
  have key : ∀ {u v : M}, ρ u < 1 → ρ v < 1 →
      B v * Real.log (ρ u) ≤ B u * Real.log (ρ v) := by
    intro u v hu hv
    have ha : 0 < -Real.log (ρ u) := neg_pos.2 (Real.log_neg (hρ u) hu)
    have hb : 0 < -Real.log (ρ v) := neg_pos.2 (Real.log_neg (hρ v) hv)
    have hBu : 0 ≤ B u := by
      have := hmono u 1 (by rw [map_one]; exact hu.le)
      linarith
    set a := -Real.log (ρ u) with hadef
    set b := -Real.log (ρ v) with hbdef
    -- `n a ≤ m b` implies `n B u ≤ m B v`
    have cmp : ∀ m n : ℕ, (n : ℝ) * a ≤ m * b → (n : ℝ) * B u ≤ m * B v := by
      intro m n h
      have h' : ρ (v ^ m) ≤ ρ (u ^ n) := by
        rw [map_pow, map_pow, ← Real.log_le_log_iff (pow_pos (hρ v) m) (pow_pos (hρ u) n),
          Real.log_pow, Real.log_pow]
        simp only [hadef, hbdef] at h
        linarith
      have := hmono _ _ h'
      rwa [hpow, hpow] at this
    suffices h : B u * b ≤ B v * a by simp only [hadef, hbdef] at h; linarith
    by_contra hlt
    push_neg at hlt
    have hBv : 0 ≤ B v := by
      have := hmono v 1 (by rw [map_one]; exact hv.le)
      linarith
    obtain ⟨n, hn⟩ := exists_nat_gt (B v * b / (B u * b - B v * a))
    have hd : 0 < B u * b - B v * a := by linarith
    rw [div_lt_iff₀ hd] at hn
    set m := ⌈(n : ℝ) * a / b⌉₊ with hm
    have h1 : (n : ℝ) * a ≤ m * b := by
      have := Nat.le_ceil ((n : ℝ) * a / b)
      rwa [div_le_iff₀ hb] at this
    have h2 : (m : ℝ) * b < n * a + b := by
      have := Nat.ceil_lt_add_one (show 0 ≤ (n : ℝ) * a / b by positivity)
      calc (m : ℝ) * b < ((n : ℝ) * a / b + 1) * b := mul_lt_mul_of_pos_right this hb
        _ = n * a + b := by field_simp
    have h3 := mul_le_mul_of_nonneg_right (cmp m n h1) hb.le
    have h4 := mul_le_mul_of_nonneg_left h2.le hBv
    nlinarith
  exact le_antisymm (key hy hx) (key hx hy)

/-- **No trace fixes the unit.** Any nonnegative multiple of a readout is again a readout. -/
theorem readout_rescale {M : Type*} [CommMonoid M] (ρ : M →* ℝ) (B : M → ℝ)
    (hadd : ∀ x y, B (x * y) = B x + B y) (hmono : ∀ x y, ρ x ≤ ρ y → B y ≤ B x)
    (c : ℝ) (hc : 0 ≤ c) :
    (∀ x y, c * B (x * y) = c * B x + c * B y) ∧ ∀ x y, ρ x ≤ ρ y → c * B y ≤ c * B x :=
  ⟨fun x y => by rw [hadd, mul_add], fun x y h => mul_le_mul_of_nonneg_left (hmono x y h) hc⟩

end QOU.Nuclear.BondNetwork
