import Mathlib.Tactic
import QOU.Core.SharpBandPeaks

/-!
# The algebraic part of the Borromean sharp band

Moved out of `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` by the
per-theorem strangler (owner ruling 2026-12-06: count the archimedean excess as debt and
rewrite it).  Every statement here is over a generic commutative ring `R`, division-free:
the angle unit `p` and the step `h = p/N` enter as ring elements tied by `N·h = p` (the
archimedean step instantiates `p := π`, `h := π/N`), and halves enter as elements `p2`, `t`,
`e` tied by `2·p2 = p`, `2·t = 3·p2`, `2·e = 4l₀+4−3N`.

* `borU_peak_add_alg`, `borU_peak_sub_alg` — the step angle `u_{l₀±j}` against `p/2`;
* `borH_bounds_alg` — `0 < h`, `4h ≤ p`, `h < 1` from `N·h = p`, `0 < p < 4`, `4 ≤ N`;
* `borTheta_offsets_alg` — the peak offsets from `3p/4` and `p/2`;
* `sum_split_peak` — the split of a sum at the peak (any additive monoid);
* `tan_half_add_cot_alg`, `tan_half_add_cot_shift_alg` — the two cotangent-sum identities,
  cross-multiplied, for the sine/cosine pair `(s₁, c₁)` of the half angle and `(S, C)` of the
  shifted angle.

No limit, no transcendental function, no division.
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

section Peak

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- `u_{l₀+j} = p/2 + (2j + ε)·h`, `u_l = (2l+2−N)·h`, `N·h = p`, `2·p2 = p`,
`2·e = 4l₀+4−3N`. -/
theorem borU_peak_add_alg {p h p2 e : R} {N j : ℕ} (hN : 4 ≤ N)
    (hNh : (N : R) * h = p) (hp2 : 2 * p2 = p) (he : 2 * e = 4 * (borPeak N : R) + 4 - 3 * N) :
    (((2 * (borPeak N + j) + 2 - N : ℕ) : R)) * h = p2 + (2 * (j : R) + e) * h := by
  have h1 : N ≤ 2 * (borPeak N + j) + 2 := by unfold borPeak; omega
  refine mul_left_cancel₀ (two_ne_zero : (2 : R) ≠ 0) ?_
  rw [Nat.cast_sub h1]
  push_cast
  linear_combination hNh - hp2 - h * he

/-- `u_{l₀−j} = p/2 + (ε − 2j)·h` for `j ≤ l₀` (index range `N ≤ 2(l₀−j)+2`). -/
theorem borU_peak_sub_alg {p h p2 e : R} {N j : ℕ} (hN : 4 ≤ N)
    (hj : 2 * j + N ≤ 2 * borPeak N + 2)
    (hNh : (N : R) * h = p) (hp2 : 2 * p2 = p) (he : 2 * e = 4 * (borPeak N : R) + 4 - 3 * N) :
    (((2 * (borPeak N - j) + 2 - N : ℕ) : R)) * h = p2 + (e - 2 * (j : R)) * h := by
  have h1 : N ≤ 2 * (borPeak N - j) + 2 := by omega
  refine mul_left_cancel₀ (two_ne_zero : (2 : R) ≠ 0) ?_
  rw [Nat.cast_sub h1, Nat.cast_add, Nat.cast_mul, Nat.cast_sub (by omega : j ≤ borPeak N)]
  push_cast
  linear_combination hNh - hp2 - h * he

end Peak

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem borH_bounds_alg {p h : R} {N : ℕ} (hNh : (N : R) * h = p) (hp0 : 0 < p) (hp4 : p < 4)
    (hN : 4 ≤ N) : 0 < h ∧ 4 * h ≤ p ∧ h < 1 := by
  have hN4 : (4 : R) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : R) < N := by linarith
  have hh : 0 < h := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  refine ⟨hh, by nlinarith, ?_⟩
  by_contra hge
  push_neg at hge
  nlinarith

/-- Natural-number facts about the peak `l₀ = ⌊(3N−1)/4⌋`: `2ε = 4l₀+4−3N ∈ [0, 3]`. -/
theorem borPeak_eps_nat {N : ℕ} (hN : 4 ≤ N) :
    3 * N ≤ 4 * borPeak N + 4 ∧ 4 * borPeak N + 1 ≤ 3 * N := by
  unfold borPeak; omega

/-- Offsets of the peak angles `θ₀ = l₀h`, `θᵢ = (2l₀+1−N)h` from `3p/4` (`t`, `2t = 3·p2`)
and `p/2` (`2·p2 = p`). -/
theorem borTheta_offsets_alg {p h p2 t : R} {N : ℕ} (hN : 4 ≤ N)
    (hNh : (N : R) * h = p) (hp2 : 2 * p2 = p) (ht : 2 * t = 3 * p2) (hh : 0 < h) :
    -h ≤ (borPeak N : R) * h - t ∧ 4 * ((borPeak N : R) * h - t) ≤ -h
      ∧ ((2 * borPeak N + 1 - N : ℕ) : R) * h - p2 = 2 * ((borPeak N : R) * h - t) + h := by
  obtain ⟨a, b⟩ := borPeak_eps_nat hN
  have hge := borPeak_ge hN
  have a' : (3 * N : R) ≤ 4 * (borPeak N : R) + 4 := by exact_mod_cast a
  have b' : 4 * (borPeak N : R) + 1 ≤ 3 * N := by exact_mod_cast b
  refine ⟨?_, ?_, ?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.2 a') hh.le]
  · nlinarith [mul_nonneg (sub_nonneg.2 b') hh.le]
  · rw [Nat.cast_sub (by omega)]
    push_cast
    linear_combination -hNh + hp2 + ht

end Ordered

/-- **The split at the peak** for any additive monoid-valued `f`:
`Σ_{l=⌊N/2⌋}^{N−1} f l = Σ_{x<A} f(l₀−(x+1)) + Σ_{m<N−l₀} f(l₀+m)`, `A = l₀ − ⌊N/2⌋`. -/
theorem sum_split_peak {M : Type*} [AddCommMonoid M] (f : ℕ → M) {N : ℕ} (hN : 4 ≤ N) :
    ∑ l ∈ Finset.Icc (N / 2) (N - 1), f l
      = ∑ x ∈ Finset.range (borPeak N - N / 2), f (borPeak N - (x + 1))
        + ∑ m ∈ Finset.range (N - borPeak N), f (borPeak N + m) := by
  have hge := borPeak_ge hN
  have hlt := borPeak_lt hN
  rw [show Finset.Icc (N / 2) (N - 1) = Finset.Ico (N / 2) N by
    ext j; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega, Finset.sum_Ico_eq_sum_range,
    show N - N / 2 = (borPeak N - N / 2) + (N - borPeak N) by omega, Finset.sum_range_add]
  congr 1
  · rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have := Finset.mem_range.mp hx
    congr 1; omega
  · refine Finset.sum_congr rfl fun x _ => ?_
    congr 1; omega

section Trig

variable {R : Type*} [CommRing R]

/-- `tan(u/2) + cot u = 1/sin u`, cross-multiplied: with `(s₁, c₁) = (sin u/2, cos u/2)` and
`(s, c) = (sin u, cos u)`: `s₁·s + c₁·c = c₁`. -/
theorem tan_half_add_cot_alg {s₁ c₁ s c : R}
    (hsu : s = 2 * s₁ * c₁) (hcu : c = c₁ ^ 2 - s₁ ^ 2) (hpy : s₁ ^ 2 + c₁ ^ 2 = 1) :
    s₁ * s + c₁ * c = c₁ := by
  subst hsu hcu
  linear_combination c₁ * hpy

/-- `tan(u/2) + cot(u+h) = cos(u/2+h)/(cos(u/2)·sin(u+h))`, cross-multiplied: with
`X = cos(u/2+h)` and `(S, C) = (sin(u+h), cos(u+h))`, `X = C·c₁ + S·s₁` (`cos(a − b)`)
gives `s₁·S + c₁·C = X`. -/
theorem tan_half_add_cot_shift_alg {s₁ c₁ S C X : R} (hX : X = C * c₁ + S * s₁) :
    s₁ * S + c₁ * C = X := by
  rw [hX]; ring

end Trig

end QOU.Knot.FigureEightVolume
