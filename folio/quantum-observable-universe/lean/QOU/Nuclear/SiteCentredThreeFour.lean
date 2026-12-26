import Mathlib.Tactic

/-!
# Three and four charges: the site-centred ball is not the triangle or the tetrahedron

Bean `qou-ii93`. `conj:site-packed-charge` puts the nucleons on the first `A` sites of the
face-centred cubic ball centred on a site, an open shell being averaged over its fillings. The
three-nucleon and alpha models of the corpus use `A` mutually touching sites. For `A = 3, 4` the first
rule gives the centre and two or three of its twelve neighbours, which need not touch each other.
Coordinates are integer, so neighbours have squared distance `2`; `V n` is the pair potential at squared
distance `n`. No measured value appears.

* `shell_pairs`: among the 66 pairs of the twelve neighbours, 24 are at squared distance `2`, 12 at
  `4`, 24 at `6` and 6 at `8`.
* `three_lt_triangle`, `four_lt_tetrahedron`: for a potential that is smaller at `4`, `6`, `8` than at
  `2`, the averaged pair sum is strictly below `3·V 2` (triangle) and `6·V 2` (tetrahedron). So the two
  descriptions are different premises and cannot both be the charge distribution for `A = 3, 4`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SiteCentredThreeFour

/-- The twelve nearest neighbours of the origin in `{x + y + z even}`. -/
def shell : List (ℤ × ℤ × ℤ) :=
  [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
    (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]

/-- Squared distance. -/
def dsq (x y : ℤ × ℤ × ℤ) : ℤ :=
  (x.1 - y.1) ^ 2 + (x.2.1 - y.2.1) ^ 2 + (x.2.2 - y.2.2) ^ 2

/-- Unordered pairs of a list. -/
def pairs {α : Type*} : List α → List (α × α)
  | [] => []
  | a :: l => l.map (fun b => (a, b)) ++ pairs l

/-- The squared distances within the shell. -/
def shellDsq : List ℤ := (pairs shell).map fun x => dsq x.1 x.2

theorem shell_dsq_origin : ∀ x ∈ shell, dsq (0, 0, 0) x = 2 := by decide

/-- **Pair distances within the shell.** -/
theorem shell_pairs : shellDsq.length = 66 ∧ shellDsq.count 2 = 24 ∧ shellDsq.count 4 = 12 ∧
    shellDsq.count 6 = 24 ∧ shellDsq.count 8 = 6 := by decide

variable {K : Type*} [CommRing K]

/-- Sum of the potential over the pairs of the shell. -/
theorem shell_sum (V : ℤ → K) :
    (shellDsq.map V).sum = 24 * V 2 + 12 * V 4 + 24 * V 6 + 6 * V 8 := by
  have h : shellDsq.Perm (List.replicate 24 2 ++ List.replicate 12 4 ++ List.replicate 24 6 ++
      List.replicate 6 8) := by decide
  rw [(h.map V).sum_eq]
  simp only [List.map_append, List.map_replicate, List.sum_append, List.sum_replicate, nsmul_eq_mul]
  push_cast; ring

/-- `66` times the averaged pair sum for `A = 3`: two bonds from the centre and one shell pair. -/
def three66 (V : ℤ → K) : K := 66 * (2 * V 2) + (shellDsq.map V).sum

/-- `66` times the averaged pair sum for `A = 4`: three bonds from the centre and three shell pairs,
each of which averages over all 66. -/
def four66 (V : ℤ → K) : K := 66 * (3 * V 2) + 3 * (shellDsq.map V).sum

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The site-centred three-site average is below the triangle.** -/
theorem three_lt_triangle (V : ℤ → K) (h4 : V 4 < V 2) (h6 : V 6 < V 2) (h8 : V 8 < V 2) :
    three66 V < 66 * (3 * V 2) := by
  unfold three66
  rw [shell_sum]
  linarith

/-- **The site-centred four-site average is below the tetrahedron.** -/
theorem four_lt_tetrahedron (V : ℤ → K) (h4 : V 4 < V 2) (h6 : V 6 < V 2) (h8 : V 8 < V 2) :
    four66 V < 66 * (6 * V 2) := by
  unfold four66
  rw [shell_sum]
  linarith

end QOU.Nuclear.SiteCentredThreeFour
