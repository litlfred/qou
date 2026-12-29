import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# With ordinary spin, the helium-4 to deuteron ratio is `3 + 3 V₀₁/V₁₀` (bean `qou-djv9`)

Audit `docs/audits/2026-12-27-spin-isospin-pair-ratio.md`. This answers item 4 of
`docs/audits/2026-12-26-bond-to-energy.md` ("ordinary spin, independent of isospin").

A pair energy that depends on the pair's spin and isospin through the even channels is
`V₁₀` on `(S, T) = (1, 0)` and `V₀₁` on `(0, 1)`. Its channel projectors are `(1 + s)(1 − t)/4` and
`(1 − s)(1 + t)/4`. Here `s`, `t` are the pair's spin and isospin exchanges, and `st = −1` on even pairs.
For `A` nucleons, the corpus gives the pair sums `Σs`, `Σt`, `Σst` from `S`, `T` and the shape's content sum
(prop:wigner-coefficient-from-channel-split).

* `count10_he4`, `count01_he4`: for helium-4 (`A = 4`, `S = T = 0`, shape `(1,1,1,1)`, content sum `−6`), there are six
  pairs, three in each channel. They are stated as `4 n = 12`, without division.
* `he4_minus_six_deuteron`: with deuteron binding `V₁₀` (one pair, `(1, 0)`), `B₄ − 6 B₂ = 3 (V₀₁ − V₁₀)`.
  So `B₄/B₂ = 3 + 3 V₀₁/V₁₀`, which is at most 6 whenever the like channel is no stronger than the deuteron's.

All three are over a commutative ring, with no measured value. Isospin alone (`ratio_forced`) gives 2. Spin frees the
ratio, but only through `V₀₁/V₁₀`.
-/

namespace QOU.Nuclear.SpinIsospinPairRatio

variable {R : Type*} [CommRing R]

/-- Four times the number of `(1,0)` even pairs, from the pair sums. -/
theorem count10_from_sums (npairs sumS sumT sumST n10 : R)
    (h : 4 * n10 = npairs + sumS - sumT - sumST) (hp : npairs = 6) (hs : sumS = 0) (ht : sumT = 0)
    (hst : sumST = -6) : 4 * n10 = 12 := by
  rw [h, hp, hs, ht, hst]; ring

theorem count01_from_sums (npairs sumS sumT sumST n01 : R)
    (h : 4 * n01 = npairs - sumS + sumT - sumST) (hp : npairs = 6) (hs : sumS = 0) (ht : sumT = 0)
    (hst : sumST = -6) : 4 * n01 = 12 := by
  rw [h, hp, hs, ht, hst]; ring

/-- The helium-4 pair sums from the corpus formulas `4Σs = 4S(S+1) + A(A−4)`, `4Σt = 4T(T+1) + A(A−4)`
at `A = 4`, `S = T = 0`. -/
theorem he4_pair_sums (sumS sumT : R) (hS : 4 * sumS = 4 * (0 * (0 + 1)) + 4 * (4 - 4))
    (hT : 4 * sumT = 4 * (0 * (0 + 1)) + 4 * (4 - 4)) : 4 * sumS = 0 ∧ 4 * sumT = 0 := by
  constructor <;> [rw [hS]; rw [hT]] <;> ring

/-- `B₄ − 6 B₂ = 3 (V₀₁ − V₁₀)` when helium-4 has three pairs in each channel and the deuteron one `(1,0)` pair. -/
theorem he4_minus_six_deuteron (V10 V01 B4 B2 : R) (h4 : B4 = 3 * V10 + 3 * V01) (h2 : B2 = V10) :
    B4 - 6 * B2 = 3 * (V01 - V10) := by
  rw [h4, h2]; ring

/-- The like-channel weight forced by a ratio `r`: `3 V₀₁ = (r − 3) V₁₀`. -/
theorem like_channel_for_ratio (V10 V01 r : R) (h : 3 * V10 + 3 * V01 = r * V10) :
    3 * V01 = (r - 3) * V10 := by linear_combination h

end QOU.Nuclear.SpinIsospinPairRatio
