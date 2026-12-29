import Mathlib.Data.Finset.Insert
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases

/-!
# Rigorous cuts on the first eigenvalue of Bring's surface

The hyperbolic Laplacian of Bring's surface `B` (genus 4, area `12π`, a `(2,4,5)`-triangle
surface with `Isom⁺(B) ≅ S₅`) has a first nonzero eigenvalue `λ₁` whose value is known only
numerically. This file records what is proved about it, and what follows by finite arithmetic.
The analytic theorems are cited, stated as hypotheses, and not re-proved:

* **Yang–Yau** (`yangYau1980`): `λ₁ · area ≤ 8π d` for any branched holomorphic map of
  degree `d` to the sphere. A genus-4 curve has such a map of degree `⌊(g+3)/2⌋ = 3`, so
  `λ₁(B) ≤ 8π·3 / 12π = 2` (`yangYau_cut`). This is the best rigorous upper cut on record;
  the linear-programming bound of Fortier Bourque–Petri (`fortierbourque2023`, Table 3) is
  weaker in genus 4.
* **Fortier Bourque–Petri, Lemma 9.2:** on a `(p,q,r)`-triangle surface of area at least
  `6πr(1 − 1/p − 1/q − 1/r)`, no 1-dimensional real representation of `Isom⁺` occurs in the
  `λ₁`-eigenspace. Bring meets the area hypothesis (`bring_lemma92_area`).
* **Their LP multiplicity bound** in genus 4: `m₁ ≤ 10` (Table 5).

## What is proved here

* `bring_lemma92_area`: `area(B)/π = 2|S₅|(1 − 1/2 − 1/4 − 1/5) = 12 ≥ 6·5·(1/20)`.
* `yangYau_cut`: the arithmetic `8·3/(4·(4−1)) = 2`, and `⌊(4+3)/2⌋ = 3`.
* `multiplicity_values`: the real irreducible representations of `S₅` have degrees
  `1, 1, 4, 4, 5, 5, 6`. If the `λ₁`-eigenspace has no 1-dimensional constituent and has
  dimension at most `10`, its dimension is one of `4, 5, 6, 8, 9, 10`.

No rigorous lower cut on `λ₁(B)` is on record: the value `1.91556` (Cook 2018) is a
finite-element computation and is not used. No measured value enters.
-/

namespace QOU.BringsSurface.FirstEigenvalueCuts

/-- The area hypothesis of Lemma 9.2 for Bring, in units of `π`: the surface has area
`2|G|(1 − 1/2 − 1/4 − 1/5) = 12` with `|G| = 120`, which is at least `6·5·(1 − 1/2 − 1/4 − 1/5)`. -/
theorem bring_lemma92_area :
    (2 * 120 * (1 - 1/2 - 1/4 - 1/5 : ℚ)) = 12 ∧
    (6 * 5 * (1 - 1/2 - 1/4 - 1/5 : ℚ)) ≤ 12 ∧ (3 * 5 : ℕ) ≤ 120 := by
  norm_num

/-- The Yang–Yau cut in genus 4: gonality bound `⌊(g+3)/2⌋ = 3`, area `4π(g−1) = 12π`, and
`8π·3/12π = 2`. -/
theorem yangYau_cut : (4 + 3) / 2 = (3 : ℕ) ∧ (8 * 3 : ℚ) / (4 * (4 - 1)) = 2 := by
  norm_num

/-- If a real representation of `S₅` contains no 1-dimensional constituent, its dimension is
`4a + 5b + 6c` with `a, b, c` the multiplicities of the irreducibles of degree 4, 5, 6.
With the LP bound `m₁ ≤ 10` and `m₁ > 0`, only six values remain. -/
theorem multiplicity_values (a b c : ℕ) (hpos : 0 < 4 * a + 5 * b + 6 * c)
    (hle : 4 * a + 5 * b + 6 * c ≤ 10) :
    4 * a + 5 * b + 6 * c ∈ ({4, 5, 6, 8, 9, 10} : Finset ℕ) := by
  have ha : a ≤ 2 := by omega
  have hb : b ≤ 2 := by omega
  have hc : c ≤ 1 := by omega
  interval_cases a <;> interval_cases b <;> interval_cases c <;> simp_all

/-- The lower bound `m₁(B) ≥ 4` of Fortier Bourque–Petri §9.2 in the same terms. -/
theorem multiplicity_ge_four (a b c : ℕ) (hpos : 0 < 4 * a + 5 * b + 6 * c) :
    4 ≤ 4 * a + 5 * b + 6 * c := by
  rcases Nat.eq_zero_or_pos a with ha | ha <;> rcases Nat.eq_zero_or_pos b with hb | hb <;>
    rcases Nat.eq_zero_or_pos c with hc | hc <;> omega

/-- The value `7` is excluded: no eigenspace without 1-dimensional constituents has dimension 7. -/
theorem multiplicity_ne_seven (a b c : ℕ) : 4 * a + 5 * b + 6 * c ≠ 7 := by
  omega

end QOU.BringsSurface.FirstEigenvalueCuts
