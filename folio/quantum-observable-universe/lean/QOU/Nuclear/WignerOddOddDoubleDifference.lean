import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The contact-counted Wigner term in the odd-odd `N = Z` double difference (bean `qou-8d6i`)

Audit `docs/audits/2026-12-27-wigner-contact-count-oddodd.md`. This uses the pair-count polynomial of
`prop:wigner-coefficient-from-channel-split`:
`D(λ) = Σ_{i<j}(λᵢ − λⱼ)² + 4(3(λ₁ − λ₄) + (λ₂ − λ₃))`.

* `shapeD_pair`: the odd-odd `N = Z` shape `(m+1, m+1, m, m)` has `D = 20`.
* `shapeD_single`, `shapeD_triple`: the odd-`A` shapes `(m+1, m, m, m)` and `(m+1, m+1, m+1, m)` have `D = 15`.
* `shapeD_flat`: four equal rows give `D = 0`.
* `second_difference_kills_affine`: the double difference `f(A) − 2f(A−1) + f(A−2)` of an affine function
  vanishes, so the `SU(4)` part `zAΣ/4` drops out.
* `oddodd_wigner_part`: from the block's identity at `D = 20` and spin-isospin bracket `8`, the isospin part
  `X = 4E − zAΣ` satisfies `(3A² + 12A − 20) X = 24 A κ`.

Everything is stated over a commutative ring, with no division and no measured value.
-/

namespace QOU.Nuclear.WignerOddOddDoubleDifference

variable {R : Type*} [CommRing R]

/-- The pair-count polynomial of a four-row spin–isospin shape. -/
def shapeD (l1 l2 l3 l4 : R) : R :=
  (l1 - l2) ^ 2 + (l1 - l3) ^ 2 + (l1 - l4) ^ 2 + (l2 - l3) ^ 2 + (l2 - l4) ^ 2 + (l3 - l4) ^ 2
    + 4 * (3 * (l1 - l4) + (l2 - l3))

theorem shapeD_flat (m : R) : shapeD m m m m = 0 := by unfold shapeD; ring

theorem shapeD_pair (m : R) : shapeD (m + 1) (m + 1) m m = 20 := by unfold shapeD; ring

theorem shapeD_single (m : R) : shapeD (m + 1) m m m = 15 := by unfold shapeD; ring

theorem shapeD_triple (m : R) : shapeD (m + 1) (m + 1) (m + 1) m = 15 := by unfold shapeD; ring

theorem second_difference_kills_affine (a b A : R) :
    (a * A + b) - 2 * (a * (A - 1) + b) + (a * (A - 2) + b) = 0 := by ring

/-- At the odd-odd shape (`D = 20`) and `(S, T) = (1, 0)` (bracket `4·2 − 0 = 8`), the block's identity
`(3A(A+4) − D)·X = 3Aκ·bracket` reads `(3A² + 12A − 20)·X = 24Aκ`. -/
theorem oddodd_wigner_part (A κ X : R)
    (h : (3 * A * (A + 4) - shapeD (0 + 1 : R) (0 + 1) 0 0) * X = 3 * A * κ * 8) :
    (3 * A ^ 2 + 12 * A - 20) * X = 24 * A * κ := by
  rw [shapeD_pair] at h
  linear_combination h

end QOU.Nuclear.WignerOddOddDoubleDifference
