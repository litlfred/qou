import QOU.Core.FccRadialFaulhaber
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Tactic

/-!
# The plane profiles of the ball summed over the integers

For `R ≥ 0` and `M ≥ R + 1`, with `φ(y) = R³ − 3Ry² + 2|y|³` for `|y| ≤ R` and `0` otherwise,
`|∑_{−M < y ≤ M} φ(y) − R⁴| ≤ R + 1`, in any ordered commutative ring with a floor. The sum is
`R³ + 2∑_{y=1}^{⌊R⌋}(R³ − 3Ry² + 2y³)` (the profile is even and vanishes past `R`), which the ring
identity `radial_profile_sum` evaluates exactly as `R⁴ − R t(2t − 1)(t − 1) + t²(t − 1)²` with
`t = R − ⌊R⌋ ∈ [0, 1)`; both correction terms are at most `1` in size. This is Step C of the
radial lattice-point estimate `QOU.Radial.radial_little_o` (bean qou-5m3c), where `(π/6)φ(y)` is the
ball profile integrated over a plane.
-/

open Finset

namespace QOU.Core.FccRadialProfileSum

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [FloorSemiring 𝕜]

set_option maxHeartbeats 2000000 in
/-- **The plane profiles summed over the integers**: within `R + 1` of `R⁴`. -/
theorem profile_sum_bound (R : 𝕜) (hR : 0 ≤ R) (M : ℕ) (hM : R + 1 ≤ M) (φ : ℤ → 𝕜)
    (hφ : ∀ y : ℤ, φ y =
      if |(y : 𝕜)| ≤ R then R ^ 3 - 3 * R * (y : 𝕜) ^ 2 + 2 * |(y : 𝕜)| ^ 3 else 0) :
    |∑ y ∈ Ioc (-(M : ℤ)) M, φ y - R ^ 4| ≤ R + 1 := by
  have sum_Ioc_refl : ∀ (f : ℤ → 𝕜) (b : ℤ) (n : ℕ), ∑ m ∈ Ioc (b - n) b, f m = ∑ j ∈ range n, f (b - j) := by
    intro f b n
    symm
    apply Finset.sum_nbij' (fun j : ℕ => b - j) (fun m => (b - m).toNat)
    · intro j hj; simp at hj ⊢; omega
    · intro m hm; simp at hm ⊢; omega
    · intro j _; simp
    · intro m hm; simp at hm ⊢; omega
    · intro j _; rfl
  have sum_Ico_shift : ∀ (f : ℤ → 𝕜) (a : ℤ) (n : ℕ), ∑ m ∈ Ico a (a + n), f m = ∑ j ∈ range n, f (a + j) := by
    intro f a n
    symm
    apply Finset.sum_nbij' (fun j : ℕ => a + j) (fun m => (m - a).toNat)
    · intro j hj; simp at hj ⊢; omega
    · intro m hm; simp at hm ⊢; omega
    · intro j _; simp
    · intro m hm; simp at hm ⊢; omega
    · intro j _; rfl
  have hsplit : Ioc (-(M : ℤ)) M = Ioc ((0 : ℤ) - M) 0 ∪ Ico 1 (1 + (M : ℤ)) := by
    ext y; simp only [mem_Ioc, mem_Ico, mem_union]; omega
  have hdisj : Disjoint (Ioc ((0 : ℤ) - M) 0) (Ico 1 (1 + (M : ℤ))) :=
    Finset.disjoint_left.2 (by intro y h1 h2; simp only [mem_Ioc, mem_Ico] at h1 h2; omega)
  rw [hsplit, sum_union hdisj, sum_Ioc_refl, sum_Ico_shift]
  have hev : ∀ j : ℕ, φ (0 - j) = φ ((j : ℕ) : ℤ) := by
    intro j; rw [hφ, hφ]; push_cast; rw [zero_sub, abs_neg, neg_sq]
  have hsh : ∀ j : ℕ, φ (1 + j) = φ ((j + 1 : ℕ) : ℤ) := by
    intro j; congr 1; push_cast; ring
  rw [sum_congr rfl (fun j _ => hev j), sum_congr rfl (fun j _ => hsh j)]
  obtain ⟨M', rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by
    have : (1 : 𝕜) ≤ M := by linarith
    have : 1 ≤ M := by exact_mod_cast this
    omega⟩
  rw [sum_range_succ', sum_range_succ]
  have hφM : φ ((M' + 1 : ℕ) : ℤ) = 0 := by
    rw [hφ, if_neg]; push_cast at hM ⊢
    rw [not_le, abs_of_nonneg (by positivity)]; linarith
  rw [hφM, add_zero]
  set m := ⌊R⌋₊ with hm
  have hmR : (m : 𝕜) ≤ R := Nat.floor_le hR
  have hRm : R < m + 1 := Nat.lt_floor_add_one R
  have hmM : m ≤ M' := by
    have : (m : 𝕜) ≤ M' := by push_cast at hM; linarith
    exact_mod_cast this
  have htrunc : ∑ j ∈ range M', φ ((j + 1 : ℕ) : ℤ) =
      ∑ j ∈ range m, (R ^ 3 - 3 * R * ((j : 𝕜) + 1) ^ 2 + 2 * ((j : 𝕜) + 1) ^ 3) := by
    rw [← sum_range_add_sum_Ico _ hmM]
    rw [sum_eq_zero (s := Ico m M') (fun j hj => by
      simp only [mem_Ico] at hj
      rw [hφ, if_neg]; push_cast
      rw [not_le, abs_of_nonneg (by positivity)]
      have : (m : 𝕜) ≤ j := by exact_mod_cast hj.1
      linarith), add_zero]
    refine sum_congr rfl fun j hj => ?_
    simp only [mem_range] at hj
    rw [hφ]; push_cast
    have hj' : (j : 𝕜) + 1 ≤ m := by exact_mod_cast hj
    rw [if_pos (by rw [abs_of_nonneg (by positivity)]; linarith),
      abs_of_nonneg (by positivity)]
  have h0 : φ ((0 : ℕ) : ℤ) = R ^ 3 := by
    rw [hφ]; push_cast; rw [if_pos (by simpa using hR)]; simp
  have key := QOU.Core.FccRadialFaulhaber.radial_profile_sum R m
  have hsum : ∑ j ∈ range M', φ ((j + 1 : ℕ) : ℤ) + φ ((0 : ℕ) : ℤ) +
      ∑ j ∈ range M', φ ((j + 1 : ℕ) : ℤ) =
      R ^ 3 + 2 * ∑ j ∈ range m, (R ^ 3 - 3 * R * ((j : 𝕜) + 1) ^ 2 + 2 * ((j : 𝕜) + 1) ^ 3) := by
    rw [htrunc, h0]; ring
  rw [hsum, key]
  set t := R - m with ht
  have ht0 : 0 ≤ t := by linarith
  have ht1 : t < 1 := by linarith
  have a1 : |t * (2 * t - 1) * (t - 1)| ≤ 1 := by
    rw [abs_le]; constructor <;> nlinarith [mul_nonneg ht0 ht0, mul_nonneg ht0 (sub_nonneg.2 ht1.le)]
  have a2 : t ^ 2 * (t - 1) ^ 2 ≤ 1 := by nlinarith [mul_nonneg ht0 (sub_nonneg.2 ht1.le)]
  have a3 : 0 ≤ t ^ 2 * (t - 1) ^ 2 := by positivity
  have e : R ^ 4 - R * t * (2 * t - 1) * (t - 1) + t ^ 2 * (t - 1) ^ 2 - R ^ 4 =
      -(R * (t * (2 * t - 1) * (t - 1))) + t ^ 2 * (t - 1) ^ 2 := by ring
  rw [e]
  calc _ ≤ |R * (t * (2 * t - 1) * (t - 1))| + |t ^ 2 * (t - 1) ^ 2| := by
        rw [← abs_neg (R * _)]; exact abs_add_le _ _
    _ ≤ R * 1 + 1 := by
        rw [abs_mul, abs_of_nonneg hR, abs_of_nonneg a3]
        gcongr
    _ = R + 1 := by ring

end QOU.Core.FccRadialProfileSum
