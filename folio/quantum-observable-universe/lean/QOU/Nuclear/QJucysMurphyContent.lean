/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Content sums of the nuclear spin-isospin Young diagram, classical and q-deformed

The sum of the Jucys–Murphy elements `J_k = Σ_{i<k} (i k)` acts on a Young vector of shape `μ` by
the content sum `c(μ) = Σ_{boxes} (column - row)`. For `A` nucleons with spin-isospin space `ℂ⁴`
the spatially most symmetric state with `Z` protons and `N` neutrons has spin-isospin diagram with
rows `(n, n, z, z)`, `n = N/2`, `z = Z/2`.

* `twoRowContent_eq_sum`: twice the content sum of row `i` of length `r` is `r(r-1) - 2ir`.
* `content_nnzz`: `4·(2c) = A² + D² - 16A + 8D` with `A = 2(n+z)`, `D = 2(n-z)`.
* `content_isovector`: at fixed `A`, `4·(2c(D)) - 4·(2c(0)) = D(D + 8)`, the Wigner SU(4)
  supermultiplet shape `P(P + 4)` with `P = D/2`.
* `qRow_geom`: in the Iwahori–Hecke algebra the multiplicative Jucys–Murphy elements act by
  `q^{2c}`; the row sum of `q^{2j}` satisfies `(q² - 1) Σ_{j<r} q^{2j} = q^{2r} - 1`.
* `pair_q_content`: the two-nucleon expectations of the additive Jucys–Murphy eigenvalue
  (`q` on `[2]`, `-q⁻¹` on `[1,1]`), weighted by the multiplicities of the spin-isospin weight
  spaces: unlike pair `2⟨Z⟩ = q - q⁻¹`, like pair `4⟨Z⟩ = 3q - q⁻¹`.

All statements are over a generic commutative ring, with no division.
-- Ref: [francis-graham2006] https://arxiv.org/abs/math/0603314
-/

namespace QOU.Nuclear.QJucysMurphyContent

open Finset

variable {R : Type*} [CommRing R]

/-- Twice the content sum of a row of length `r` placed in row `i`. -/
def twoRowContent (i r : R) : R := r * (r - 1) - 2 * i * r

theorem twoRowContent_eq_sum (i : R) (r : ℕ) :
    (∑ j ∈ range r, 2 * ((j : R) - i)) = twoRowContent i (r : R) := by
  induction r with
  | zero => simp [twoRowContent]
  | succ k ih =>
    rw [sum_range_succ, ih]
    unfold twoRowContent
    push_cast
    ring

/-- Twice the content sum of the diagram with rows `(n, n, z, z)`. -/
def twoContentNNZZ (n z : R) : R :=
  twoRowContent 0 n + twoRowContent 1 n + twoRowContent 2 z + twoRowContent 3 z

theorem content_nnzz (n z A D : R) (hA : A = 2 * (n + z)) (hD : D = 2 * (n - z)) :
    4 * twoContentNNZZ n z = A ^ 2 + D ^ 2 - 16 * A + 8 * D := by
  subst hA hD
  unfold twoContentNNZZ twoRowContent
  ring

/-- At fixed `A`, the isovector part of the content sum is `D (D + 8)`. -/
theorem content_isovector (n z n0 A D : R) (hA : A = 2 * (n + z)) (hD : D = 2 * (n - z))
    (hA0 : A = 4 * n0) :
    4 * twoContentNNZZ n z - 4 * twoContentNNZZ n0 n0 = D * (D + 8) := by
  rw [content_nnzz n z A D hA hD, content_nnzz n0 n0 A 0 (by rw [hA0]; ring) (by ring)]
  ring

/-- Row sum of the multiplicative Jucys–Murphy eigenvalues `q^{2j}`. -/
theorem qRow_geom (q : R) (r : ℕ) :
    (q ^ 2 - 1) * (∑ j ∈ range r, (q ^ 2) ^ j) = (q ^ 2) ^ r - 1 := by
  rw [mul_comm]
  exact geom_sum_mul (q ^ 2) r

/-- Weighted two-box expectation: `m2` states in `[2]` (eigenvalue `q`), `m11` in `[1,1]`
(eigenvalue `-qi`). -/
def pairZ (q qi m2 m11 : R) : R := m2 * q - m11 * qi

/-- Unlike pair: the 8 states (4 spin states times the 2 orderings of `p, n`) split evenly,
`(m2, m11) = (4, 4)`. -/
theorem pair_q_content_unlike (q qi : R) : pairZ q qi 4 4 = 4 * (q - qi) := by
  unfold pairZ; ring

/-- Like pair: of the 4 spin states, `↑↑` and `↓↓` lie in `[2]` and the span of `↑↓, ↓↑` splits
as one `[2]` plus one `[1,1]`, so `(m2, m11) = (3, 1)` out of 4. -/
theorem pair_q_content_like (q qi : R) : pairZ q qi 3 1 = 3 * q - qi := by
  unfold pairZ; ring

/-- At `q = 1` (so `qi = 1`) the unlike pair has zero exchange and the like pair one half:
`2·(2⟨Z⟩) = 0` and `4⟨Z⟩ = 2`. -/
theorem pair_classical (q qi : R) (hq : q = 1) (hqi : qi = 1) :
    pairZ q qi 4 4 = 0 ∧ pairZ q qi 3 1 = 2 := by
  subst hq hqi; unfold pairZ; constructor <;> ring

end QOU.Nuclear.QJucysMurphyContent
