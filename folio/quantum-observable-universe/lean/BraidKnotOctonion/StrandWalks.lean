import BraidKnotOctonion.CupCapTrace

/-!
# The share of a bond in a group of strands of given total spin

* `walks n k`: the number of ways `n` two-state strands combine to total spin `k/2`. Strands of total
  spin `1/2` have the count of one more strand closed to the vacuum (`walks_succ_zero`).
* `IsShare n k s`: `s` is the share of one bond in `n` strands of total spin `k/2`. By
  `isShare_of_trace` it is the trace of the bond over that of a full bond.
* `share_two`, `share_three`, `share_four`, `share_six`: at the lowest spin the share is `1`, `1/2`,
  `1/2`, `2/5`, for every loop value. `share_three_high`: three strands of spin `3/2` give `0`.

The counts are the ballot numbers of the Temperley-Lieb algebra [temperley-lieb1971], [jones1983].
Use: `QOU/Nuclear/BondLargestGroup.lean`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.StrandWalks

open BraidKnotOctonion.CupCapTrace

/-- The number of ways `n` two-state strands combine to total spin `k/2`: each further strand raises
or lowers `k` by one, and `k` is never negative. -/
def walks : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, 0 => walks n 1
  | n + 1, k + 1 => walks n k + walks n (k + 2)

/-- `n` strands of total spin `1/2` have the same count as `n + 1` strands closed to the vacuum. -/
theorem walks_succ_zero (n : ℕ) : walks (n + 1) 0 = walks n 1 := rfl

section Share

variable {K : Type*} [CommRing K]

/-- `s` is the share of one bond in a group of `n` strands of total spin `k/2`: the ratio of the
count for the `n - 2` strands that the bond leaves free to the count for all `n`. -/
def IsShare (n k : ℕ) (s : K) : Prop := (walks (n - 2) k : K) = s * walks n k

/-- The definition is the trace of the bond: `M` is the module of the `n` strands, `M'` that of the
strands the bond leaves free. -/
theorem isShare_of_trace [IsDomain K] {M M' : Type*} [AddCommGroup M] [Module K M]
    [Module.Free K M] [Module.Finite K M] [AddCommGroup M'] [Module K M'] [Module.Free K M']
    [Module.Finite K M'] (cup : M' →ₗ[K] M) (cap : M →ₗ[K] M') {d s : K} (hd : d ≠ 0)
    (h : cap ∘ₗ cup = d • LinearMap.id) {n k : ℕ} (hM : Module.finrank K M = walks n k)
    (hM' : Module.finrank K M' = walks (n - 2) k)
    (hs : LinearMap.trace K M (cup ∘ₗ cap) = s * LinearMap.trace K M (d • LinearMap.id)) :
    IsShare n k s := by
  have := share_eq_rank_ratio cup cap hd h hs
  rwa [hM, hM'] at this

theorem share_two {s : K} (h : IsShare 2 0 s) : s = 1 := by
  simp [IsShare, walks] at h; exact h.symm

theorem share_three {s : K} (h : IsShare 3 1 s) : 2 * s = 1 := by
  simp [IsShare, walks] at h; linear_combination -h

theorem share_three_high {s : K} (h : IsShare 3 3 s) : s = 0 := by
  simp [IsShare, walks] at h; exact h.symm

theorem share_four {s : K} (h : IsShare 4 0 s) : 2 * s = 1 := by
  simp [IsShare, walks] at h; linear_combination -h

theorem share_six {s : K} (h : IsShare 6 0 s) : 5 * s = 2 := by
  simp [IsShare, walks] at h; linear_combination -h

end Share

end BraidKnotOctonion.StrandWalks
