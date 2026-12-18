import Mathlib.Tactic

/-!
# What the like weight `w < 1` carries: the bond network's symmetry content

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-like-weight-symmetry-content.md`.

At full coordination (degree 12, `6A` contacts, share `½`) with proton and neutron fractions `xp, xn`
(`xp + xn = 1`) mixed uniformly, unlike contacts are `6A·2·xp·xn` and like contacts `6A·(xp² + xn²)`. Write
`δ = xn − xp` (`δ = D/A`, `D = N − Z`).

* `bulk_bond_energy`: the bond energy `½·b·(unlike + w·like)` is `(3/2)·A·b·((1 + w) − (1 − w)·δ²)`, written
  `2E = 3A·b·((1 + w) − (1 − w)δ²)`. So the like weight carries a symmetry cost `(3/2)(1 − w)·b·D²/A`.
* `quartet_count_bound`: with `n_q = min(⌊Z/2⌋, ⌊N/2⌋)`, `4·n_q + |N − Z| ≤ A`, with equality when `Z` and `N` are even.
  So the quartet cell carries a cost linear in `D` (a Wigner term): at most `w₄·(A − D)/4` is gained.

No measured value. Ring-first.
-/

namespace QOU.Nuclear.LikeWeightSymmetryContent

variable {R : Type*} [CommRing R]

/-- Uniform mixing at full coordination: `2E = 3A·b·((1+w) − (1−w)·δ²)` when `xp + xn = 1`, `δ = xn − xp` and
`E = ½·b·(6A·2·xp·xn + w·6A·(xp² + xn²))`. -/
theorem bulk_bond_energy {A b w xp xn δ E : R} (h1 : xp + xn = 1) (hδ : δ = xn - xp)
    (hE : 2 * E = b * (6 * A * (2 * xp * xn) + w * (6 * A * (xp ^ 2 + xn ^ 2)))) :
    2 * E = 3 * A * b * ((1 + w) - (1 - w) * δ ^ 2) := by
  rw [hE, hδ]
  have : xp = 1 - xn := by linear_combination h1
  subst this
  ring

/-- The quartet count: `4·min(⌊Z/2⌋, ⌊N/2⌋) + |N − Z| ≤ Z + N`. -/
theorem quartet_count_bound (Z N : ℕ) :
    4 * min (Z / 2) (N / 2) + (max Z N - min Z N) ≤ Z + N := by
  rcases le_total Z N with h | h
  · rw [min_eq_left (Nat.div_le_div_right h), max_eq_right h, min_eq_left h]; omega
  · rw [min_eq_right (Nat.div_le_div_right h), max_eq_left h, min_eq_right h]; omega

/-- Equality for even `Z` and `N`. -/
theorem quartet_count_eq_even (Z N : ℕ) (hZ : Even Z) (hN : Even N) :
    4 * min (Z / 2) (N / 2) + (max Z N - min Z N) = Z + N := by
  obtain ⟨a, rfl⟩ := hZ; obtain ⟨c, rfl⟩ := hN
  rcases le_total a c with h | h
  · have h1 : (a + a) / 2 ≤ (c + c) / 2 := by omega
    rw [min_eq_left h1, max_eq_right (by omega), min_eq_left (by omega)]; omega
  · have h1 : (c + c) / 2 ≤ (a + a) / 2 := by omega
    rw [min_eq_right h1, max_eq_left (by omega), min_eq_right (by omega)]; omega

end QOU.Nuclear.LikeWeightSymmetryContent
