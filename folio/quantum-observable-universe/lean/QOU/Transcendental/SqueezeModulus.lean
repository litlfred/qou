import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.SqueezeModulus

/-!
# The squeeze theorem as an error estimate, and where it needs Archimedes: the archimedean step

The algebraic part of this module lives in `QOU.Core.SqueezeModulus` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `abs_log_sub_log_le_log_of_le_mul` (kept with it, because their statements or proofs are analytic or use it: `abs_scaled_log_sub_le`, `exists_halo_of_not_archimedean`, `modulus_limit_not_unique_of_not_archimedean`, `modulus_limit_unique_of_archimedean`, `archimedean_iff_modulus_limit_unique`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 abs_log_sub_log_le_log_of_le_mul
-/

namespace QOU.MathlibExt.SqueezeModulus

/-- **Max-term squeeze, log form.** If `0 < T ≤ S ≤ N·T`, then
`|log S − log T| ≤ log N`. This is the step that turns "the sum of a positive
Kashaev state sum lies between its largest term and `N` times it" into the
error `log N` (and, after scaling by `2π/N`, into `2π·log N / N`). -/
theorem abs_log_sub_log_le_log_of_le_mul {T S N : ℝ} (hT : 0 < T) (hTS : T ≤ S)
    (hSN : S ≤ N * T) : |Real.log S - Real.log T| ≤ Real.log N := by
  have hS : 0 < S := lt_of_lt_of_le hT hTS
  have hN : 0 < N := by
    by_contra h
    push_neg at h
    have : N * T ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hT.le
    linarith
  have hlow : Real.log T ≤ Real.log S := Real.log_le_log hT hTS
  have hup : Real.log S ≤ Real.log N + Real.log T := by
    rw [← Real.log_mul hN.ne' hT.ne']
    exact Real.log_le_log hS hSN
  rw [abs_le]
  constructor <;> linarith

/-- Scaled form: with the Kashaev normalisation `c / N` (`c = 2π` in the volume
conjecture), the scaled logs of the sum and of the largest term differ by at most
`c · log N / N`. -/
theorem abs_scaled_log_sub_le {T S N c : ℝ} (hT : 0 < T) (hTS : T ≤ S)
    (hSN : S ≤ N * T) (hN : 0 < N) (hc : 0 ≤ c) :
    |c / N * Real.log S - c / N * Real.log T| ≤ c / N * Real.log N := by
  rw [← mul_sub, abs_mul, abs_of_nonneg (div_nonneg hc hN.le)]
  exact mul_le_mul_of_nonneg_left (abs_log_sub_log_le_log_of_le_mul hT hTS hSN)
    (div_nonneg hc hN.le)

/-- **The halo.** In a linearly ordered field that is not Archimedean there is a
nonzero element smaller in absolute value than every `1/(n+1)`: a nonzero
infinitesimal. -/
theorem exists_halo_of_not_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] (h : ¬ Archimedean K) :
    ∃ L : K, L ≠ 0 ∧ ∀ n : ℕ, |L| ≤ 1 / ((n : K) + 1) := by
  rw [archimedean_iff_nat_lt] at h
  push_neg at h
  obtain ⟨x, hx⟩ := h
  have hx1 : (1 : K) ≤ x := by exact_mod_cast hx 1
  have hxpos : 0 < x := lt_of_lt_of_le one_pos hx1
  refine ⟨1 / x, by positivity, fun n => ?_⟩
  rw [abs_of_pos (by positivity)]
  have hn : (n : K) + 1 ≤ x := by exact_mod_cast hx (n + 1)
  exact one_div_le_one_div_of_le (by positivity) hn

/-- In a non-Archimedean field the explicit-modulus squeeze does not pin a point: the
constant sequence `0` satisfies the modulus `1/(n+1)` towards both `0` and a nonzero
infinitesimal `L`. -/
theorem modulus_limit_not_unique_of_not_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] (h : ¬ Archimedean K) :
    ∃ L L' : K, L ≠ L' ∧ ∀ n : ℕ,
      |(0 : K) - L| ≤ 1 / ((n : K) + 1) ∧ |(0 : K) - L'| ≤ 1 / ((n : K) + 1) := by
  obtain ⟨L, hL0, hL⟩ := exists_halo_of_not_archimedean h
  refine ⟨0, L, fun h0 => hL0 h0.symm, fun n => ⟨?_, ?_⟩⟩
  · simp only [sub_self, abs_zero]; positivity
  · rw [zero_sub, abs_neg]; exact hL n

/-- In an Archimedean ordered commutative ring a sequence has at most one limit with modulus
`1/(n+1)`, the modulus being stated without division: if `(n+1)·|a n - L| ≤ 1` and
`(n+1)·|a n - L'| ≤ 1` for every `n`, then `L = L'`.

The converse needs inverses: `ℤ[x]` with `x` larger than every integer is not Archimedean, and
there `(n+1)·|L| ≤ 1` for all `n` still forces `L = 0`. -/
theorem modulus_limit_unique_of_archimedean_ring {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] {a : ℕ → K} {L L' : K}
    (h : ∀ n : ℕ, ((n : K) + 1) * |a n - L| ≤ 1 ∧ ((n : K) + 1) * |a n - L'| ≤ 1) :
    L = L' := by
  by_contra hne
  have hd : 0 < |L - L'| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := Archimedean.arch 2 hd
  rw [nsmul_eq_mul] at hn
  obtain ⟨h1, h2⟩ := h n
  have hn1 : (0 : K) ≤ (n : K) + 1 := by positivity
  have htri : |L - L'| ≤ |a n - L'| + |a n - L| := by
    have e : L - L' = (a n - L') - (a n - L) := by ring
    rw [e]; exact abs_sub _ _
  have := mul_le_mul_of_nonneg_left htri hn1
  linarith

/-- In an Archimedean field a sequence has at most one limit with modulus
`1/(n+1)`: if `a n` is within `1/(n+1)` of both `L` and `L'` for every `n`, then
`L = L'`. -/
theorem modulus_limit_unique_of_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] {a : ℕ → K} {L L' : K}
    (h : ∀ n : ℕ, |a n - L| ≤ 1 / ((n : K) + 1) ∧ |a n - L'| ≤ 1 / ((n : K) + 1)) :
    L = L' := by
  refine modulus_limit_unique_of_archimedean_ring (a := a) fun n => ?_
  have hn1 : (0 : K) < (n : K) + 1 := by positivity
  rw [← le_div_iff₀' hn1, ← le_div_iff₀' hn1]
  exact h n

/-- **The squeeze pins a point exactly in Archimedean fields.** For a linearly ordered
field `K`, the following are equivalent: `K` is Archimedean; every sequence has at
most one limit with explicit modulus `1/(n+1)`. -/
theorem archimedean_iff_modulus_limit_unique {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] :
    Archimedean K ↔ ∀ (a : ℕ → K) (L L' : K),
      (∀ n : ℕ, |a n - L| ≤ 1 / ((n : K) + 1) ∧ |a n - L'| ≤ 1 / ((n : K) + 1)) →
      L = L' := by
  constructor
  · intro _ a L L' h
    exact modulus_limit_unique_of_archimedean h
  · intro H
    by_contra hna
    obtain ⟨L, L', hne, h⟩ := modulus_limit_not_unique_of_not_archimedean hna
    exact hne (H (fun _ => 0) L L' h)

end QOU.MathlibExt.SqueezeModulus
