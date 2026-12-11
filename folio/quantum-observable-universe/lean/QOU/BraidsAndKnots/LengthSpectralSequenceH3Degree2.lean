import QOU.BraidsAndKnots.LengthSpectralSequenceH3

/-!
# The length spectral sequence of `H₃(q)`: the degree-two row

LaTeX label: `prop:gb-spectral-sequence` (Example; bean `qou-533j`).
Companion of `LengthSpectralSequenceH3` (same conventions, same table).

`LengthSpectralSequenceH3` settles the degree-one row: `L` supports `d₂` and
`δ` supports `d₄`. Both differentials land in the degree-two row
`E^{*,2}`, whose first page is `HH²(NC₃)`. This file shows that the degree-two
row is exactly those two targets, so it is empty from `E₅` on.

**Proved here (generic commutative ring, no `sorry`, standard axioms).**
* `nc2_classification`: every `NC₃` Hochschild `2`-cocycle `f` satisfies
  `6 f = α(f) P + β(f) Q + d g(f)` for two explicit integer cocycles `P`, `Q`
  of weight `2` and explicit linear forms `α`, `β`, `g`. So `HH²(NC₃)` is
  spanned by `P`, `Q` after inverting `6`, and lives in weight `2`.
* `tgtL_spec`, `tgtD_spec`: `tgtL h` and `tgtD h` are the weight-`2` parts of
  `d(witL h 1)` and `d(witD h 1)`, the cochains that represent `d₂(2L)` and
  `d₄ δ` (their parts of weight `< 2` vanish by `lenClass_survivesTo_E2` and
  `w0Class_survivesTo_E4`).
* `tgtL_rel`, `tgtD_rel`: modulo `NC₃` coboundaries,
  `6 tgtL = 3(h² + 4) P + h² Q` and `3 tgtD = (h² + 3) Q`. The change of basis
  has determinant `(h² + 3)(h² + 4)/6 = [3]_q [2]_q² / 6`.
* `h3_degree_two_row`: over a domain where `6` and `(h² + 3)(h² + 4)` are
  invertible (for example `ℚ(q)`), every `NC₃` `2`-cocycle is
  `α tgtL + β tgtD` plus a coboundary, and `tgtL`, `tgtD` are independent
  modulo coboundaries. So `E₁^{*,2} = HH²(NC₃)` is `2`-dimensional, in
  weight `2`, and is spanned by the images of `d₂ L` and `d₄ δ`:
  `E₃^{*,2}` is the line of `d₄ δ` and `E₅^{*,2} = E_∞^{*,2} = 0`.
  No class of the degree-two row supports a differential.

The certificates (the coordinate forms and the `linear_combination`
coefficients) are generated exactly over `ℚ` by
`computations/probes/gb_spectral_sequence_h3_degree_two_row_probe.py`.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H3

variable {R : Type*} [CommRing R]

/-- Hochschild differential on `2`-cochains:
`(d f)(x, y, z) = x f(y, z) − f(xy, z) + f(x, yz) − f(x, y) z`, coefficient of `T_v`. -/
def d2 (T : Fin 6 → Fin 6 → Fin 6 → R) (f : Fin 6 → Fin 6 → Fin 6 → R) (x y z v : Fin 6) : R :=
  ∑ u, T x u v * f y z u - ∑ u, T x y u * f u z v + ∑ u, T y z u * f x u v -
    ∑ u, f x y u * T u z v

/-- First `NC₃` cocycle of weight `2` (half the `h⁰` part of `tgtL`). -/
def cocP : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![2, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 0, 0, 2, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![2, 0, 0, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 2, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 2, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 2, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 2, 0], ![0, 0, 0, 2, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]]]

/-- Second `NC₃` cocycle of weight `2` (the `h⁰` part of `tgtD`). -/
def cocQ : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![(-2), 0, 0, 0, 0, 0], ![0, (-1), 3, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 0, 0, 0, (-3), 0]],
    ![![0, 0, 0, 0, 0, 0], ![(-2), 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 3, (-1), 0, 0, 0], ![0, 0, 0, (-3), 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 3, (-1), 0, 0, 0], ![0, 0, 0, (-2), 0, 0], ![0, 0, 0, 2, 2, 0], ![0, 0, 0, 0, 0, (-1)]],
    ![![0, 0, 0, 0, 0, 0], ![0, (-1), 3, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 0, 0, 2, 2, 0], ![0, 0, 0, 0, (-2), 0], ![0, 0, 0, 0, 0, (-1)]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, (-3), 0, 0], ![0, 0, 0, 0, (-3), 0], ![0, 0, 0, 0, 0, (-1)], ![0, 0, 0, 0, 0, (-1)], ![0, 0, 0, 0, 0, 0]]]

/-- Weight-`2` part of `d(witL h 1)`: the cochain of `d₂(2L)`. -/
def tgtL (h : R) : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![(h^2 + 4), 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, (-h^2), 0, 0, 0, 0], ![0, 0, (h^2 + 4), 0, 0, 0], ![0, 0, 0, (h^2 + 4), 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![(h^2 + 4), 0, 0, 0, 0, 0], ![0, (h^2 + 4), 0, 0, 0, 0], ![0, 0, (-h^2), 0, 0, 0], ![0, 0, 0, 0, (h^2 + 4), 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, (h^2 + 4), 0, 0, 0], ![0, 0, (-h^2), 0, 0, 0], ![0, 0, 0, (-h^2), (h^2 + 4), 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, (-h^2), 0, 0, 0, 0], ![0, (h^2 + 4), 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, (h^2 + 4), (-h^2), 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, (h^2 + 4), 0], ![0, 0, 0, (h^2 + 4), 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]]]

/-- Weight-`2` part of `d(witD h 1)`: the cochain of `d₄ δ`. -/
def tgtD (h : R) : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![(-2), 0, 0, 0, 0, 0], ![0, (-2*h^2 - 1), 3, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 0, 0, 0, (-3), 0]],
    ![![0, 0, 0, 0, 0, 0], ![(-2), 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 3, (-2*h^2 - 1), 0, 0, 0], ![0, 0, 0, (-3), 0, 0]],
    ![![0, 0, 0, 0, 0, 0], ![0, 2, 0, 0, 0, 0], ![0, 3, (-2*h^2 - 1), 0, 0, 0], ![0, 0, 0, (-2*h^2 - 2), 0, 0], ![0, 0, 0, 2, 2, 0], ![0, 0, 0, 0, 0, (-1)]],
    ![![0, 0, 0, 0, 0, 0], ![0, (-2*h^2 - 1), 3, 0, 0, 0], ![0, 0, 2, 0, 0, 0], ![0, 0, 0, 2, 2, 0], ![0, 0, 0, 0, (-2*h^2 - 2), 0], ![0, 0, 0, 0, 0, (-1)]],
    ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, (-3), 0, 0], ![0, 0, 0, 0, (-3), 0], ![0, 0, 0, 0, 0, (-1)], ![0, 0, 0, 0, 0, (-1)], ![0, 0, 0, 0, 0, 0]]]

/-- Coordinate of `P` (times `6`). -/
def alphaOf (f : Fin 6 → Fin 6 → Fin 6 → R) : R := 3*f 1 1 0

/-- Coordinate of `Q` (times `6`). -/
def betaOf (f : Fin 6 → Fin 6 → Fin 6 → R) : R := -f 1 3 1 - f 2 1 0 + f 2 4 1

/-- The `1`-cochain whose coboundary is the rest (times `6`). -/
def gOf (f : Fin 6 → Fin 6 → Fin 6 → R) : Fin 6 → Fin 6 → R :=
  ![![(6*f 0 0 0), (6*f 0 0 1), (6*f 0 0 2), (6*f 0 0 3), (6*f 0 0 4), (6*f 0 0 5)], ![(3*f 1 1 1), (-2*f 1 2 4 + 4*f 1 3 5 + 4*f 2 1 3 - 2*f 2 4 5), (6*f 1 1 3), (6*f 1 2 5 - 6*f 2 2 5), (6*f 1 1 5 - 6*f 1 2 5 + 6*f 2 2 5), (0)], ![(3*f 2 2 2), (6*f 2 2 3), (4*f 1 2 4 - 2*f 1 3 5 - 2*f 2 1 3 + 4*f 2 4 5), (6*f 2 2 5), (0), (0)], ![(2*f 1 3 1 - 4*f 2 1 0 - 2*f 2 4 1), (-6*f 2 1 1 + 3*f 2 2 2), (3*f 1 1 1 - 6*f 2 1 2), (2*f 1 2 4 + 2*f 1 3 5 - 4*f 2 1 3 + 2*f 2 4 5), (-6*f 2 1 4), (6*f 1 1 5 - 6*f 1 2 5 - 6*f 2 1 5 + 6*f 2 2 5)], ![(-6*f 1 2 0 + 2*f 1 3 1 + 2*f 2 1 0 - 2*f 2 4 1), (-6*f 1 2 1 + 3*f 2 2 2), (3*f 1 1 1 - 6*f 1 2 2), (-6*f 1 2 3), (-4*f 1 2 4 + 2*f 1 3 5 + 2*f 2 1 3 + 2*f 2 4 5), (0)], ![(-6*f 1 3 0), (-3*f 1 3 1 - 3*f 2 1 0 - 3*f 2 4 1), (-3*f 1 3 1 - 6*f 1 3 2 - 3*f 2 1 0 + 3*f 2 4 1), (3*f 1 1 1 - 6*f 1 3 3), (3*f 1 1 1 - 6*f 1 3 4 - 6*f 2 1 2), (0)]]

/-- `6 tgtL − 3(h² + 4) P − h² Q` is the coboundary of this. -/
def gL (h : R) : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![(-2*h^2), 0, 0, 0, 0, 0], ![(-2*h^2), 0, 0, 0, 0, 0], ![0, (3*h^2), (3*h^2), 0, 0, 0]]

/-- `3 tgtD − (h² + 3) Q` is the coboundary of this. -/
def gD (h : R) : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![(-2*h^2), 0, 0, 0, 0, 0], ![(-2*h^2), 0, 0, 0, 0, 0], ![0, (3*h^2), (3*h^2), 0, 0, 0]]

theorem d1_lin3 (T : Fin 6 → Fin 6 → Fin 6 → R) (a b e : R) (g₁ g₂ g₃ : Fin 6 → Fin 6 → R)
    (x y v : Fin 6) :
    d1 T (fun w u => a * g₁ w u + b * g₂ w u + e * g₃ w u) x y v =
      a * d1 T g₁ x y v + b * d1 T g₂ x y v + e * d1 T g₃ x y v := by
  simp only [d1, Fin.sum_univ_six]; ring

set_option maxHeartbeats 4000000 in
theorem tgtL_spec (h : R) (x y v : Fin 6) (hw : len x + len y - len v = 2) :
    d1 (heckeTbl h) (witL h 1) x y v = tgtL h x y v := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, len, d1, heckeTbl, witL, tgtL, Fin.sum_univ_six,
      Matrix.cons_val] at hw ⊢ <;>
    first | ring1 | (norm_num at hw)

set_option maxHeartbeats 4000000 in
theorem tgtD_spec (h : R) (x y v : Fin 6) (hw : len x + len y - len v = 2) :
    d1 (heckeTbl h) (witD h 1) x y v = tgtD h x y v := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, len, d1, heckeTbl, witD, tgtD, Fin.sum_univ_six,
      Matrix.cons_val] at hw ⊢ <;>
    first | ring1 | (norm_num at hw)

set_option maxHeartbeats 4000000 in
theorem tgtL_rel (h : R) (x y v : Fin 6) :
    6 * tgtL h x y v = 3 * (h ^ 2 + 4) * cocP x y v + h ^ 2 * cocQ x y v + d1 ncTbl (gL h) x y v := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, gL, tgtL, cocP, cocQ, Fin.sum_univ_six,
      Matrix.cons_val] <;> ring

set_option maxHeartbeats 4000000 in
theorem tgtD_rel (h : R) (x y v : Fin 6) :
    3 * tgtD h x y v = (h ^ 2 + 3) * cocQ x y v + d1 ncTbl (gD h) x y v := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, gD, tgtD, cocQ, Fin.sum_univ_six,
      Matrix.cons_val] <;> ring

set_option maxHeartbeats 4000000 in
set_option linter.unusedSimpArgs false in
/-- **`HH²(NC₃)` is spanned by `P` and `Q`** (after inverting `6`). -/
theorem nc2_classification (f : Fin 6 → Fin 6 → Fin 6 → R)
    (hz : ∀ x y z v, d2 ncTbl f x y z v = 0) (x y v : Fin 6) :
    6 * f x y v = alphaOf f * cocP x y v + betaOf f * cocQ x y v + d1 ncTbl (gOf f) x y v := by
  fin_cases x <;> fin_cases y <;> fin_cases v
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 0 0 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 3 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 0 0 5 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 0 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 1 1 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 1 1 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 1 1 2 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 2 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 2 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 1 3 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 2 0 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 0 0 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 0 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 0 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 0 0 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 0 0 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 1 3 1 4
    have z1 := hz 2 1 1 2
    have z2 := hz 2 2 4 4
    have z3 := hz 2 4 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (6) * z3
  · have z0 := hz 2 2 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 2 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 2 2 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 3 1 4
    have z1 := hz 2 1 1 2
    have z2 := hz 2 2 1 1
    have z3 := hz 2 2 4 4
    have z4 := hz 2 4 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (6) * z2 + (-6) * z3 + (6) * z4
  · have z0 := hz 2 2 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 2 2 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 2 2 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 2 2 1 5
    have z1 := hz 2 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (6) * z1
  · have z0 := hz 1 3 1 1
    have z1 := hz 2 1 1 0
    have z2 := hz 2 2 4 1
    have z3 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (6) * z0 + (6) * z1 + (6) * z2 + (-6) * z3
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 1 2 1 1
    have z1 := hz 1 3 1 3
    have z2 := hz 2 2 4 3
    have z3 := hz 2 4 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (-6) * z0 + (6) * z1 + (6) * z2 + (-6) * z3
  · have z0 := hz 1 1 3 5
    have z1 := hz 1 2 2 4
    have z2 := hz 1 3 2 5
    have z3 := hz 2 1 2 3
    have z4 := hz 2 4 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-3) * z0 + (-3) * z1 + (3) * z2 + (3) * z3 + (-3) * z4
  · have z0 := hz 1 2 1 4
    have z1 := hz 1 3 1 5
    have z2 := hz 2 1 1 3
    have z3 := hz 2 2 4 5
    have z4 := hz 2 4 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-3) * z0 + (3) * z1 + (3) * z2 + (3) * z3 + (-3) * z4
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val]
    ring
  · have z0 := hz 2 2 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 2 2 4 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 3 1 1
    have z1 := hz 2 1 1 0
    have z2 := hz 2 2 4 1
    have z3 := hz 2 2 4 2
    have z4 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (6) * z3 + (6) * z4
  · have z0 := hz 2 2 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (6) * z0
  · have z0 := hz 1 3 1 4
    have z1 := hz 2 1 1 2
    have z2 := hz 2 4 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (6) * z2
  · have z0 := hz 1 2 1 4
    have z1 := hz 1 3 1 5
    have z2 := hz 2 1 1 3
    have z3 := hz 2 2 4 5
    have z4 := hz 2 4 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (3) * z0 + (-3) * z1 + (-3) * z2 + (3) * z3 + (3) * z4
  · have z0 := hz 2 1 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 0 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 0
    have z1 := hz 2 1 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 0 0 1
    have z1 := hz 2 1 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 2 1 0 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 4
    have z1 := hz 2 1 0 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 2 1 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 1 5
    have z1 := hz 2 1 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 1 1
    have z1 := hz 2 1 1 0
    have z2 := hz 2 1 2 0
    have z3 := hz 2 2 4 1
    have z4 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (6) * z0 + (6) * z1 + (-6) * z2 + (6) * z3 + (-6) * z4
  · have z0 := hz 2 1 2 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 1
    have z1 := hz 1 3 1 3
    have z2 := hz 2 1 2 2
    have z3 := hz 2 2 4 3
    have z4 := hz 2 4 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-6) * z0 + (6) * z1 + (-6) * z2 + (6) * z3 + (-6) * z4
  · have z0 := hz 1 1 3 5
    have z1 := hz 1 2 2 4
    have z2 := hz 1 3 2 5
    have z3 := hz 2 1 2 3
    have z4 := hz 2 4 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-3) * z0 + (-3) * z1 + (3) * z2 + (-3) * z3 + (-3) * z4
  · have z0 := hz 1 2 1 4
    have z1 := hz 1 3 1 5
    have z2 := hz 2 1 1 3
    have z3 := hz 2 1 2 4
    have z4 := hz 2 2 4 5
    have z5 := hz 2 4 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (-3) * z0 + (3) * z1 + (3) * z2 + (-6) * z3 + (3) * z4 + (-3) * z5
  · have z0 := hz 2 1 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 3 0
    have z1 := hz 2 2 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 2 1 3 1
    have z1 := hz 2 2 4 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 3 1 1
    have z1 := hz 2 1 1 0
    have z2 := hz 2 1 3 2
    have z3 := hz 2 2 4 1
    have z4 := hz 2 2 4 2
    have z5 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (-6) * z3 + (6) * z4 + (6) * z5
  · have z0 := hz 2 1 3 3
    have z1 := hz 2 2 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 3 1 4
    have z1 := hz 2 1 1 2
    have z2 := hz 2 1 3 4
    have z3 := hz 2 4 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (6) * z3
  · have z0 := hz 1 2 1 4
    have z1 := hz 1 3 1 5
    have z2 := hz 2 1 1 3
    have z3 := hz 2 1 3 5
    have z4 := hz 2 2 4 5
    have z5 := hz 2 4 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (3) * z0 + (-3) * z1 + (-3) * z2 + (-6) * z3 + (3) * z4 + (3) * z5
  · have z0 := hz 2 1 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 4 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 2 0
    have z1 := hz 2 1 4 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 2 1
    have z1 := hz 2 1 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 2 1 4 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 2 4
    have z1 := hz 2 1 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 2 1 5 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 2 1 5 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 3 0
    have z1 := hz 2 1 5 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 1
    have z1 := hz 2 1 5 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 2 1 5 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 3 4
    have z1 := hz 2 1 5 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 2 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 0 1
    have z1 := hz 2 0 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 2 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 0 4
    have z1 := hz 2 0 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 2 0 5
    have z1 := hz 2 0 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 2 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 1 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 2 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 2 1
    have z1 := hz 1 3 1 4
    have z2 := hz 2 1 1 2
    have z3 := hz 2 2 4 4
    have z4 := hz 2 4 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (-6) * z3 + (6) * z4
  · have z0 := hz 1 2 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 2 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 3 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 3 1
    have z1 := hz 2 2 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 2 3 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 3 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 3 4
    have z1 := hz 2 2 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 2 3 5
    have z1 := hz 2 2 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 1 3 0
    have z1 := hz 1 2 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 1
    have z1 := hz 1 2 4 1
    have z2 := hz 1 3 1 1
    have z3 := hz 2 1 1 0
    have z4 := hz 2 2 4 1
    have z5 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (6) * z2 + (6) * z3 + (6) * z4 + (-6) * z5
  · have z0 := hz 1 1 3 2
    have z1 := hz 1 2 4 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 3
    have z1 := hz 1 2 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 4
    have z1 := hz 1 2 1 1
    have z2 := hz 1 2 4 4
    have z3 := hz 1 3 1 3
    have z4 := hz 2 2 4 3
    have z5 := hz 2 4 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (-6) * z2 + (6) * z3 + (6) * z4 + (-6) * z5
  · have z0 := hz 1 1 3 5
    have z1 := hz 1 2 2 4
    have z2 := hz 1 2 4 5
    have z3 := hz 1 3 2 5
    have z4 := hz 2 1 2 3
    have z5 := hz 2 4 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (3) * z0 + (-3) * z1 + (-6) * z2 + (3) * z3 + (3) * z4 + (-3) * z5
  · have z0 := hz 1 2 5 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 5 1
    have z1 := hz 2 2 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 2 5 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 5 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 2 5 4
    have z1 := hz 1 3 1 1
    have z2 := hz 2 1 1 0
    have z3 := hz 2 2 4 1
    have z4 := hz 2 2 4 2
    have z5 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (-6) * z3 + (6) * z4 + (6) * z5
  · have z0 := hz 1 2 5 5
    have z1 := hz 2 2 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (6) * z1
  · have z0 := hz 1 3 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 0 1
    have z1 := hz 2 1 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 0 0 0
    have z1 := hz 1 3 0 4
    have z2 := hz 2 1 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2
  · have z0 := hz 1 0 0 1
    have z1 := hz 1 3 0 5
    have z2 := hz 2 1 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2
  · have z0 := hz 1 3 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 1 1
    have z1 := hz 2 1 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 1 4
    have z1 := hz 2 1 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 1 5
    have z1 := hz 2 1 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 0
    have z1 := hz 1 3 2 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 1
    have z1 := hz 1 3 1 1
    have z2 := hz 1 3 2 1
    have z3 := hz 2 1 1 0
    have z4 := hz 2 1 2 0
    have z5 := hz 2 2 4 1
    have z6 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 z6 ⊢
    linear_combination (6) * z0 + (6) * z1 + (-6) * z2 + (6) * z3 + (-6) * z4 + (6) * z5 + (-6) * z6
  · have z0 := hz 1 1 3 2
    have z1 := hz 1 3 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 3
    have z1 := hz 1 3 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (6) * z0 + (-6) * z1
  · have z0 := hz 1 1 3 4
    have z1 := hz 1 2 1 1
    have z2 := hz 1 3 1 3
    have z3 := hz 1 3 2 4
    have z4 := hz 2 1 2 2
    have z5 := hz 2 2 4 3
    have z6 := hz 2 4 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 z6 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (6) * z2 + (-6) * z3 + (-6) * z4 + (6) * z5 + (-6) * z6
  · have z0 := hz 1 1 3 5
    have z1 := hz 1 2 2 4
    have z2 := hz 1 3 2 5
    have z3 := hz 2 1 2 3
    have z4 := hz 2 4 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 ⊢
    linear_combination (3) * z0 + (-3) * z1 + (-3) * z2 + (-3) * z3 + (-3) * z4
  · have z0 := hz 1 3 3 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 3 1
    have z1 := hz 2 1 3 0
    have z2 := hz 2 2 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (6) * z2
  · have z0 := hz 1 3 3 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 3 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 1 1
    have z1 := hz 1 3 3 4
    have z2 := hz 2 1 1 0
    have z3 := hz 2 1 3 2
    have z4 := hz 2 2 4 1
    have z5 := hz 2 2 4 2
    have z6 := hz 2 4 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 z4 z5 z6 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (-6) * z2 + (-6) * z3 + (-6) * z4 + (6) * z5 + (6) * z6
  · have z0 := hz 1 3 3 5
    have z1 := hz 2 1 3 3
    have z2 := hz 2 2 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-6) * z0 + (-6) * z1 + (6) * z2
  · have z0 := hz 1 3 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 4 1
    have z1 := hz 2 1 4 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 4 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 2 0
    have z1 := hz 1 3 4 4
    have z2 := hz 2 1 4 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (-6) * z2
  · have z0 := hz 1 1 2 1
    have z1 := hz 1 3 4 5
    have z2 := hz 2 1 4 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (-6) * z2
  · have z0 := hz 1 3 5 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 5 1
    have z1 := hz 2 1 5 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-6) * z0 + (-6) * z1
  · have z0 := hz 1 3 5 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 3 5 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-6) * z0
  · have z0 := hz 1 1 3 0
    have z1 := hz 1 3 5 4
    have z2 := hz 2 1 5 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (-6) * z2
  · have z0 := hz 1 1 3 1
    have z1 := hz 1 3 5 5
    have z2 := hz 2 1 5 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d2, ncTbl, cocP, cocQ, alphaOf, betaOf, gOf, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (6) * z0 + (-6) * z1 + (-6) * z2

/-- `tgtL` and `tgtD` are independent modulo `NC₃` coboundaries. -/
theorem tgt_independent (h α β : R) (g : Fin 6 → Fin 6 → R)
    (hb : ∀ x y v, α * tgtL h x y v + β * tgtD h x y v = d1 ncTbl g x y v) :
    α * (3 * (h ^ 2 + 4)) = 0 ∧ α * h ^ 2 + β * (2 * (h ^ 2 + 3)) = 0 := by
  have p6 := hb 1 1 0
  have q17 := hb 1 3 1
  have q22 := hb 2 1 0
  have q31 := hb 2 4 1
  simp only [d1, ncTbl, tgtL, tgtD, Fin.sum_univ_six, Matrix.cons_val] at p6 q17 q22 q31
  exact ⟨by linear_combination (3) * p6, by linear_combination (-1) * q17 + (-1) * q22 + (1) * q31⟩

/-- **Degree-two row of the length spectral sequence of `H₃`.** Over an
integral domain with `2 t = 1`, `3 s = 1` and `(h² + 3)(h² + 4) u = 1` (for
example `ℚ(q)`, `h = q − q⁻¹`): every `NC₃` Hochschild `2`-cocycle is
`α tgtL + β tgtD` plus a coboundary, and `tgtL`, `tgtD` are independent
modulo coboundaries. With `tgtL_spec` and `tgtD_spec`, `E₁^{*,2}` is
spanned by the images of `d₂ L` and `d₄ δ`, so `E₅^{*,2} = 0`. -/
theorem h3_degree_two_row {K : Type*} [CommRing K] [IsDomain K] (h t s u : K)
    (ht : 2 * t = 1) (hs : 3 * s = 1) (hu : (h ^ 2 + 3) * (h ^ 2 + 4) * u = 1) :
    (∀ f : Fin 6 → Fin 6 → Fin 6 → K, (∀ x y z v, d2 ncTbl f x y z v = 0) →
      ∃ (α β : K) (g : Fin 6 → Fin 6 → K),
        ∀ x y v, f x y v = α * tgtL h x y v + β * tgtD h x y v + d1 ncTbl g x y v) ∧
    (∀ (α β : K) (g : Fin 6 → Fin 6 → K),
      (∀ x y v, α * tgtL h x y v + β * tgtD h x y v = d1 ncTbl g x y v) → α = 0 ∧ β = 0) := by
  refine ⟨fun f hz => ?_, fun α β g hb => ?_⟩
  · set a := alphaOf f
    set b := betaOf f
    set k := t * s * (b - a * s * u * (h ^ 2 + 3) * h ^ 2)
    refine ⟨6 * t * s ^ 2 * u * (h ^ 2 + 3) * a, 3 * u * (h ^ 2 + 4) * k,
      fun w v => t * s * gOf f w v + (-(t * s * a * s * u * (h ^ 2 + 3))) * gL h w v +
        (-(u * (h ^ 2 + 4) * k)) * gD h w v, fun x y v => ?_⟩
    rw [d1_lin3]
    have e1 := nc2_classification f hz x y v
    have e2 := tgtL_rel h x y v
    have e3 := tgtD_rel h x y v
    have hQ : cocQ x y v = u * (h ^ 2 + 4) * (3 * tgtD h x y v - d1 ncTbl (gD h) x y v) := by
      linear_combination (-(u * (h ^ 2 + 4))) * e3 - cocQ x y v * hu
    have hP : cocP x y v = s * u * (h ^ 2 + 3) *
        (6 * tgtL h x y v - h ^ 2 * cocQ x y v - d1 ncTbl (gL h) x y v) := by
      linear_combination (-(s * u * (h ^ 2 + 3))) * e2 - cocP x y v * hs - 3 * s * cocP x y v * hu
    have hF : f x y v = t * s * (a * cocP x y v + b * cocQ x y v + d1 ncTbl (gOf f) x y v) := by
      linear_combination (t * s) * e1 - f x y v * ht - 2 * t * f x y v * hs
    rw [hF, hP, hQ]
    ring
  · obtain ⟨e1, e2⟩ := tgt_independent h α β g hb
    have h2 : (2 : K) ≠ 0 := fun e => by simp [e] at ht
    have h3 : (3 : K) ≠ 0 := fun e => by simp [e] at hs
    have hq3 : h ^ 2 + 3 ≠ 0 := fun e => by simp [e] at hu
    have hq4 : h ^ 2 + 4 ≠ 0 := fun e => by simp [e] at hu
    have ha : α = 0 := (mul_eq_zero.mp e1).resolve_right (mul_ne_zero h3 hq4)
    subst ha
    simp only [zero_mul, zero_add] at e2
    exact ⟨rfl, (mul_eq_zero.mp e2).resolve_right (mul_ne_zero h2 hq3)⟩

end QOU.BraidKnot.LengthSpectralSequence.H3
