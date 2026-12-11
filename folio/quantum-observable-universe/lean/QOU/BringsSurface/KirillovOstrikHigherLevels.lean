import QOU.BringsSurface.KirillovOstrikADE

/-!
# Kirillov–Ostrik `S`-positivity above two labels: sign certificates to level 120

`KirillovOstrikADE` §5 settles the two-label candidates `L_0 ⊕ L_j`. This file settles every
candidate with **two or more** nonzero labels, `A = L_0 ⊕ ⨁_{j ∈ S} L_j`, `S` a set of
trivial-twist labels with `|S| ≥ 2`, up to level `120`.

**The certificate.** KO's modular-invariance step forces the row sums
`Σ_{j ∈ A} sin(πn(j+1)/N) ≥ 0` (`N = k + 2`, `n = 1, …, k+1`; cited). Group the labels of `A` into
singletons and pairs. A singleton's sine has sign `sinSign N (n(j+1))`. A pair `a ≤ b` sums by
sum-to-product to `2 sin(πn(a+b+2)/(2N)) · cos(πn(b−a)/(2N))`, whose sign is
`sinSign 2N (n(a+b+2)) · sinSign 2N (n(b−a) + N)`. If at one `n` every group has sign `≤ 0` and
some group has sign `< 0`, the row sum is negative and `A` is not an étale algebra. `groupSign`
and `certOK` compute this with no analysis. The table `higherCerts` lists one certificate
(grouping and `n`) for each candidate: `higherCerts_valid` checks them all, and
`higherCerts_cover` checks that every candidate up to level `120` other than the `E₈` algebra at
`k = 28` has one. The step "combinatorial sign = sign of the real sum" is the archimedean
bridge, in `QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikClassificationReal.lean`.

Found, then checked: a sign certificate exists for every such candidate up to level `399`
(the Lean range is `120`, matching the two-label theorem). The candidates occur at
`k = 28, 40, 58, 64, 68, 76, 82, 88, 100, 103, 108, 112, 118` (51 of them).
-/

namespace QOU.BringsSurface.KirillovOstrikHigherLevels

open QOU.BringsSurface.KirillovOstrikADE

/-- Combinatorial sign of a group's row-sum term at level `k`, position `n`: a singleton `[a]`
gives `sign sin(πn(a+1)/N)`; a pair `[a, b]`, `a ≤ b`, gives
`sign sin(πn(a+b+2)/(2N)) · sign cos(πn(b−a)/(2N))`; `N = k + 2`. -/
def groupSign (k n : ℕ) : List ℕ → ℤ
  | [a] => sinSign (k + 2) (n * (a + 1))
  | [a, b] => sinSign (2 * (k + 2)) (n * (a + b + 2)) * sinSign (2 * (k + 2)) (n * (b - a) + (k + 2))
  | _ => 0

/-- A group is a singleton or an ordered pair. -/
def groupShape : List ℕ → Bool
  | [_] => true
  | [a, b] => decide (a ≤ b)
  | _ => false

/-- A certificate `(p, n)` that the candidate with labels `a` fails `S`-positivity at level `k`:
`p` regroups `a` into singletons and ordered pairs, `1 ≤ n ≤ k + 1`, every group sign is `≤ 0`
and some group sign is `< 0`. -/
def certOK (k : ℕ) (a : List ℕ) (p : List (List ℕ)) (n : ℕ) : Bool :=
  p.flatten.isPerm a && p.all groupShape && decide (1 ≤ n) && decide (n ≤ k + 1) &&
    p.all (fun g => decide (groupSign k n g ≤ 0)) && p.any (fun g => decide (groupSign k n g < 0))

/-- One certificate per multi-label candidate up to level 120: `(k, labels, grouping, n)`. -/
def higherCerts : List (ℕ × List ℕ × List (List ℕ) × ℕ) := [
  (28, [0, 10, 18], [[0, 10], [18]], 3),
  (28, [0, 10, 28], [[0, 10], [28]], 4),
  (28, [0, 18, 28], [[0, 18], [28]], 2),
  (40, [0, 12, 28], [[0, 12], [28]], 5),
  (40, [0, 12, 40], [[0, 12], [40]], 4),
  (40, [0, 28, 40], [[0, 28], [40]], 2),
  (40, [0, 12, 28, 40], [[0, 12], [28, 40]], 5),
  (58, [0, 30, 40], [[0, 30], [40]], 2),
  (58, [0, 30, 48], [[0, 30], [48]], 2),
  (58, [0, 40, 48], [[0, 40], [48]], 2),
  (58, [0, 30, 40, 48], [[0, 30], [40], [48]], 2),
  (64, [0, 22, 42], [[0, 22], [42]], 3),
  (64, [0, 22, 64], [[0, 22], [64]], 4),
  (64, [0, 42, 64], [[0, 42], [64]], 2),
  (64, [0, 22, 42, 64], [[0, 22], [42, 64]], 5),
  (68, [0, 28, 40], [[0, 28], [40]], 3),
  (68, [0, 28, 68], [[0, 28], [68]], 4),
  (68, [0, 40, 68], [[0, 40], [68]], 2),
  (68, [0, 28, 40, 68], [[0, 28], [40, 68]], 3),
  (76, [0, 24, 52], [[0, 24], [52]], 5),
  (76, [0, 24, 76], [[0, 24], [76]], 4),
  (76, [0, 52, 76], [[0, 52], [76]], 2),
  (76, [0, 24, 52, 76], [[0, 24], [52, 76]], 5),
  (82, [0, 40, 54], [[0, 40], [54]], 3),
  (82, [0, 40, 70], [[0, 40], [70]], 4),
  (82, [0, 54, 70], [[0, 54], [70]], 2),
  (82, [0, 40, 54, 70], [[0, 40], [54], [70]], 11),
  (88, [0, 18, 70], [[0, 18], [70]], 5),
  (88, [0, 18, 88], [[0, 18], [88]], 6),
  (88, [0, 70, 88], [[0, 70], [88]], 2),
  (88, [0, 18, 70, 88], [[0, 18], [70, 88]], 7),
  (100, [0, 34, 66], [[0, 34], [66]], 3),
  (100, [0, 34, 100], [[0, 34], [100]], 4),
  (100, [0, 66, 100], [[0, 66], [100]], 2),
  (100, [0, 34, 66, 100], [[0, 34], [66, 100]], 5),
  (103, [0, 28, 40], [[0, 28], [40]], 4),
  (103, [0, 28, 70], [[0, 28], [70]], 5),
  (103, [0, 40, 70], [[0, 40], [70]], 5),
  (103, [0, 28, 40, 70], [[0, 28], [40], [70]], 5),
  (108, [0, 20, 88], [[0, 20], [88]], 7),
  (108, [0, 20, 108], [[0, 20], [108]], 6),
  (108, [0, 88, 108], [[0, 88], [108]], 2),
  (108, [0, 20, 88, 108], [[0, 20], [88, 108]], 7),
  (112, [0, 36, 76], [[0, 36], [76]], 5),
  (112, [0, 36, 112], [[0, 36], [112]], 4),
  (112, [0, 76, 112], [[0, 76], [112]], 2),
  (112, [0, 36, 76, 112], [[0, 36], [76, 112]], 5),
  (118, [0, 30, 48], [[0, 30], [48]], 4),
  (118, [0, 30, 78], [[0, 30], [78]], 5),
  (118, [0, 48, 78], [[0, 48], [78]], 3),
  (118, [0, 30, 48, 78], [[0, 30], [48], [78]], 14)
]

/-- Every certificate in the table checks, and each label list has no repeats. -/
theorem higherCerts_valid :
    higherCerts.all (fun c => certOK c.1 c.2.1 c.2.2.1 c.2.2.2 && c.2.1.Nodup) = true := by
  decide

/-- The `E₈` label set at `k = 28`. -/
def e8Labels : Finset ℕ := {10, 18, 28}

set_option maxRecDepth 100000 in
/-- **Coverage.** For every level `k ≤ 120` and every set `S` of nonzero trivial-twist labels
with `|S| ≥ 2`, except `S = {10, 18, 28}` at `k = 28`, the table holds a certificate whose label
list is `0` together with `S`. -/
theorem higherCerts_cover : ∀ k ∈ Finset.range 121,
    ∀ S ∈ ((trivialTwistLabels k).erase 0).powerset, 2 ≤ S.card → ¬ (k = 28 ∧ S = e8Labels) →
      ∃ c ∈ higherCerts, c.1 = k ∧ c.2.1.toFinset = insert 0 S := by
  decide

end QOU.BringsSurface.KirillovOstrikHigherLevels
