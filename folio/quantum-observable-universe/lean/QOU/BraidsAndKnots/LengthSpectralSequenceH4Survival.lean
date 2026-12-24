import QOU.BraidsAndKnots.LengthSpectralSequenceH4Table

/-!
# The length spectral sequence of `H₄(q)`: the survival half of the degree-one row

LaTeX label: `prop:gb-spectral-sequence` (Example; bean `qou-533j`).
Companion of `LengthSpectralSequenceH4`, which proves that no degree-one
class survives to `E₇` (the "dies" half). This file proves the other half:
each class lives exactly as long as the computation says.

**Proved here (generic commutative ring, no `sorry`, standard axioms).**
* `lenClass_survivesTo_E2`: `2a L` lies in `Z₂` (so `d₁ L = 0`).
* `w0Pair_survivesTo_E2`: `2(a₀ δ₁ + a₁ δ₂)` lies in `Z₂` (so `d₁ = 0` on the pair).
* `epsClass_survivesTo_E6`: `2a ε` lies in `Z₆` (so `d₁ = ⋯ = d₅ = 0` on `ε`).
* `h4_degree_one_row_pages`: over a domain with `2` invertible, `h ≠ 0` and
  `[2]_q [3]_q [4]_q ≠ 0`, the class `L` and the pair survive to `E₂` and not to
  `E₃`, and `ε` survives to `E₆` and not to `E₇`. So the nonzero
  differentials out of the degree-one row are exactly `d₂` (rank `3`) and
  `d₆` (rank `1`), and `E₇^{*,1} = E_∞^{*,1} = 0`.

**Method (proof by reflection).** A polynomial in `h` with integer
coefficients is a coefficient list (`IPoly`); `pEval h` evaluates it in any
commutative ring and is a ring map on lists (`pEval_add`, `pEval_mul`). The
`H₄` table is recorded as a sparse list of such polynomials (`tblP`) and is
proved equal, entry by entry, to the table `heckeTbl` of
`LengthSpectralSequenceH4` (`heckeTbl_eq_pEval`: each entry of that table is one
of `17` expressions, `ofCode`, which agree with `heckeTbl` by `rfl` row by row). The Hochschild differential
is computed on lists (`d1P`, `d1_pEval`), so a witness cochain lies in `Z_r`
as soon as a Boolean check (`checkInF2`) returns `true`; the check runs every
one of the `24³` entries in the kernel (`decide +kernel`). The witnesses were
solved page by page over `ℚ[h]` (the nil-Coxeter differential has integer
coefficients) by
`computations/probes/gb_spectral_sequence_h4_survival_witnesses.py`, which
also re-checks them on every entry with sympy and prints the lists below.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

variable {R : Type*} [CommRing R]

/-! ## The differential on coefficient lists -/

/-- `d1` computed on coefficient lists. -/
def d1P (c : Fin 24 → Fin 24 → IPoly) (x y v : Fin 24) : IPoly :=
  pAdd (pSum fun z => pMul (tblP x z v) (c y z))
    (pAdd (pScale (-1) (pSum fun u => pMul (tblP x y u) (c u v)))
      (pSum fun z => pMul (c x z) (tblP z y v)))

theorem d1_pEval (h : R) (c : Fin 24 → Fin 24 → IPoly) (x y v : Fin 24) :
    d1 (heckeTbl h) (fun w z => pEval h (c w z)) x y v = pEval h (d1P c x y v) := by
  simp only [d1, d1P, pEval_add, pEval_scale, pEval_pSum, pEval_mul, heckeTbl_eq_pEval]
  push_cast; ring

theorem d1_smul (T : Fin 24 → Fin 24 → Fin 24 → R) (a : R) (c : Fin 24 → Fin 24 → R)
    (x y v : Fin 24) : d1 T (fun w z => a * c w z) x y v = a * d1 T c x y v := by
  have e1 : ∑ z, T x z v * (a * c y z) = a * ∑ z, T x z v * c y z := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => by ring)
  have e2 : ∑ u, T x y u * (a * c u v) = a * ∑ u, T x y u * c u v := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => by ring)
  have e3 : ∑ z, a * c x z * T z y v = a * ∑ z, c x z * T z y v := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => by ring)
  simp only [d1]; rw [e1, e2, e3]; ring

theorem d1_add (T : Fin 24 → Fin 24 → Fin 24 → R) (c e : Fin 24 → Fin 24 → R)
    (x y v : Fin 24) : d1 T (fun w z => c w z + e w z) x y v = d1 T c x y v + d1 T e x y v := by
  simp only [d1, mul_add, add_mul, Finset.sum_add_distrib]; ring

/-- Kernel check that `d c` vanishes on every entry of weight `< b`. -/
def checkInF2 (c : Fin 24 → Fin 24 → IPoly) (b : ℤ) : Bool :=
  allFin fun x => allFin fun y => allFin fun v =>
    !(decide (len x + len y - len v < b)) || pIsZero (d1P c x y v)

theorem inF2_of_check (h : R) (c : Fin 24 → Fin 24 → IPoly) (b : ℤ)
    (hc : checkInF2 c b = true) : InF2 b (d1 (heckeTbl h) (fun w z => pEval h (c w z))) := by
  intro x y v hw
  rw [d1_pEval]
  apply pEval_of_pIsZero
  have := allFin_eq_true (allFin_eq_true (allFin_eq_true hc x) y) v
  simpa [hw] using this

/-- Kernel check that `c` and `2 D` agree on every entry of weight `≤ p`. -/
def checkLead (c D : Fin 24 → Fin 24 → IPoly) (p : ℤ) : Bool :=
  allFin fun w => allFin fun v =>
    !(decide (len w - len v ≤ p)) || pIsZero (pAdd (c w v) (pScale (-2) (D w v)))

theorem lead_of_check (h a : R) (c D : Fin 24 → Fin 24 → IPoly) (p : ℤ)
    (hc : checkLead c D p = true) (w v : Fin 24) (hw : len w - len v ≤ p) :
    a * pEval h (c w v) = 2 * a * pEval h (D w v) := by
  have := allFin_eq_true (allFin_eq_true hc w) v
  have hz : pIsZero (pAdd (c w v) (pScale (-2) (D w v))) = true := by simpa [hw] using this
  have e := pEval_of_pIsZero h _ hz
  rw [pEval_add, pEval_scale] at e
  push_cast at e
  linear_combination a * e

/-! ## The witnesses -/

/-- Sparse rows of a cochain. -/
def ofRows (rows : List (List (ℕ × IPoly))) (w z : Fin 24) : IPoly := lk (rows.getD w.val []) z.val

/-- `2L` plus its weight-`1` correction (`−h` times the Bruhat lower-cover map). -/
def witLRows : List (List (ℕ × IPoly)) := [[],
  [(0, [0, -1]), (1, [2])],
  [(0, [0, -1]), (2, [2])],
  [(0, [0, -1]), (3, [2])],
  [(1, [0, -1]), (2, [0, -1]), (4, [4])],
  [(1, [0, -1]), (2, [0, -1]), (5, [4])],
  [(1, [0, -1]), (3, [0, -1]), (6, [4])],
  [(2, [0, -1]), (3, [0, -1]), (7, [4])],
  [(2, [0, -1]), (3, [0, -1]), (8, [4])],
  [(4, [0, -1]), (5, [0, -1]), (9, [6])],
  [(4, [0, -1]), (6, [0, -1]), (7, [0, -1]), (10, [6])],
  [(5, [0, -1]), (6, [0, -1]), (7, [0, -1]), (11, [6])],
  [(4, [0, -1]), (6, [0, -1]), (8, [0, -1]), (12, [6])],
  [(7, [0, -1]), (8, [0, -1]), (13, [6])],
  [(5, [0, -1]), (6, [0, -1]), (8, [0, -1]), (14, [6])],
  [(9, [0, -1]), (10, [0, -1]), (11, [0, -1]), (15, [8])],
  [(10, [0, -1]), (12, [0, -1]), (13, [0, -1]), (16, [8])],
  [(9, [0, -1]), (11, [0, -1]), (12, [0, -1]), (13, [0, -1]), (17, [8])],
  [(9, [0, -1]), (12, [0, -1]), (14, [0, -1]), (18, [8])],
  [(11, [0, -1]), (13, [0, -1]), (14, [0, -1]), (19, [8])],
  [(15, [0, -1]), (16, [0, -1]), (17, [0, -1]), (20, [10])],
  [(15, [0, -1]), (16, [0, -1]), (18, [0, -1]), (19, [0, -1]), (21, [10])],
  [(17, [0, -1]), (18, [0, -1]), (19, [0, -1]), (22, [10])],
  [(20, [0, -1]), (21, [0, -1]), (22, [0, -1]), (23, [12])]]

/-- `2δ₁` plus its weight-`(−4)` correction. -/
def witD1Rows : List (List (ℕ × IPoly)) := [[],
  [(20, [0, -1]), (21, [0, -2]), (22, [0, -1]), (23, [2])],
  [],
  [],
  [],
  [],
  [(23, [0, 1])],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  []]

/-- `2δ₂` plus its weight-`(−4)` correction. -/
def witD2Rows : List (List (ℕ × IPoly)) := [[],
  [],
  [(20, [0, -2]), (21, [0, -1]), (22, [0, -2]), (23, [2])],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  [],
  []]

/-- `2ε` plus its corrections of weights `−3, …, 1`. -/
def witEpsRows : List (List (ℕ × IPoly)) := [[],
  [(4, [0, 2, 0, 1]), (5, [0, -2, 0, -1]), (7, [0, 1]), (8, [0, 1]), (10, [-2]), (11, [2, 0, 1]), (12, [-2]), (13, [-2]), (14, [2, 0, 1]), (15, [0, -1]), (16, [0, -2]), (18, [0, -1]), (21, [2])],
  [(1, [-2, 0, -1]), (3, [-2, 0, -1]), (5, [0, -2, 0, -1]), (7, [0, -2, 0, -1]), (9, [2, 0, 1]), (13, [2, 0, 1])],
  [(7, [0, -2, 0, -1]), (8, [0, 2, 0, 1]), (11, [2, 0, 1]), (14, [-2, 0, -1])],
  [(3, [0, 1]), (4, [0, 0, 2, 0, 1]), (5, [2, 0, 1]), (6, [-4, 0, -1]), (7, [-2]), (8, [0, 0, 1]), (9, [0, -2, 0, -1]), (10, [0, -4, 0, -1]), (12, [0, -2]), (13, [0, -1]), (14, [0, -1]), (16, [0, 0, -1]), (17, [2, 0, 1]), (18, [2]), (20, [0, -1]), (23, [2])],
  [(1, [0, -4, 0, -2]), (2, [0, -2, 0, -1]), (3, [0, 1]), (4, [2, 0, 1]), (5, [0, 0, -4, 0, -2]), (7, [0, 0, 1]), (8, [-2]), (9, [0, 4, 0, 2]), (10, [0, -1]), (13, [0, -1]), (15, [-2, 0, -1]), (17, [-2]), (19, [4, 0, 2]), (20, [0, -2]), (22, [0, -1]), (23, [2])],
  [(2, [0, 1]), (4, [-2]), (5, [2, 0, 1]), (7, [0, 0, 1]), (8, [-2]), (9, [0, -1]), (10, [0, -2]), (12, [0, 0, 0, 1]), (13, [0, -1]), (15, [2]), (16, [-2, 0, -2]), (18, [0, 0, -1]), (19, [2, 0, 1]), (21, [0, 1])],
  [(2, [0, -2, 0, -1]), (3, [0, -4, 0, -2]), (7, [0, 0, -4, 0, -2]), (8, [2, 0, 1]), (13, [0, 4, 0, 2]), (15, [2, 0, 1]), (19, [-2, 0, -1])],
  [(6, [-2, 0, -1]), (7, [2, 0, 1]), (8, [0, 0, 2, 0, 1]), (13, [0, -2, 0, -1]), (14, [0, -2, 0, -1]), (17, [2, 0, 1])],
  [(4, [0, -2, 0, -1]), (5, [0, 4, 0, 2]), (7, [0, -1]), (8, [0, -1]), (11, [-4, 0, -1]), (15, [0, -4, 0, -1]), (16, [0, -1]), (17, [0, -2]), (19, [0, -1]), (20, [0, 0, -2]), (21, [2]), (22, [4, 0, 1]), (23, [0, 2])],
  [(4, [0, -4, 0, -1]), (6, [0, -4, 0, -1]), (7, [0, -2]), (8, [0, -1]), (10, [0, 0, -4, 0, -1]), (11, [2, 0, 1]), (12, [0, 0, -1]), (17, [0, -1]), (19, [0, -1]), (20, [2]), (21, [0, 0, -1]), (22, [2]), (23, [0, 2])],
  [(4, [0, -1]), (6, [0, -4, 0, -2]), (7, [0, -2]), (8, [0, -1]), (9, [-2, 0, -1]), (10, [4, 0, 1]), (11, [0, 0, -4, 0, -2]), (13, [-2, 0, -1]), (14, [4, 0, 2]), (15, [0, 2, 0, 1]), (17, [0, 0, 0, 1]), (19, [0, 4, 0, 2]), (20, [-2, 0, -2]), (22, [0, 0, -1]), (23, [0, 1])],
  [(4, [0, -2]), (5, [0, -1]), (6, [0, -4, 0, -1]), (7, [0, -1]), (8, [0, -2]), (9, [2]), (10, [0, 0, -1]), (12, [0, 0, 0, 0, 1]), (14, [2]), (16, [0, -4, 0, -2]), (18, [0, 0, 0, -1]), (20, [2]), (22, [2, 0, 1]), (23, [0, 1])],
  [(7, [0, 4, 0, 2]), (8, [0, -2, 0, -1]), (11, [-2, 0, -1]), (19, [0, -2, 0, -1]), (20, [2, 0, 1])],
  [(6, [0, -2, 0, -1]), (7, [0, -1]), (8, [0, -4, 0, -1]), (11, [4, 0, 2]), (14, [0, 0, -2, 0, -1]), (16, [0, -1]), (17, [0, -1]), (18, [0, 2, 0, 1]), (19, [0, 2, 0, 1]), (20, [2]), (21, [-2, 0, -1])],
  [(9, [0, -4, 0, -1]), (11, [0, 0, 0, 1]), (12, [0, -1]), (13, [0, -1]), (14, [0, -1]), (15, [0, 0, -4, 0, -1]), (16, [0, 0, -1]), (17, [0, 0, -2]), (18, [2]), (19, [0, 0, -1]), (20, [0, 0, 0, -1]), (21, [0, 2]), (22, [0, 2]), (23, [2, 0, 2])],
  [(11, [0, -1]), (12, [0, -4, 0, -2]), (13, [0, -2]), (15, [0, 0, -1]), (16, [0, 0, -4, 0, -1]), (17, [2]), (19, [2]), (20, [0, 2]), (21, [0, 0, 0, -1]), (22, [0, 1]), (23, [2, 0, 2])],
  [(9, [0, -2, 0, -1]), (11, [0, -4, 0, -1]), (12, [0, -4, 0, -2]), (13, [0, -4, 0, -1]), (15, [0, 0, -1]), (16, [4, 0, 1]), (17, [0, 0, -4, 0, -1]), (18, [4, 0, 2]), (19, [2]), (20, [0, 0, 0, -1]), (21, [0, 1]), (22, [0, 4, 0, 1]), (23, [0, 0, 1])],
  [(10, [0, -1]), (11, [0, -1]), (12, [0, -2, 0, -1]), (13, [0, -1]), (14, [0, 2, 0, 1]), (15, [2]), (16, [0, 0, -1]), (17, [4, 0, 1]), (19, [-2, 0, -1]), (20, [0, 2]), (21, [0, -2, 0, -1]), (22, [0, 2, 0, 1])],
  [(11, [0, 4, 0, 2]), (12, [0, -1]), (13, [0, -4, 0, -1]), (14, [0, 2, 0, 1]), (16, [2]), (17, [0, 0, -1]), (18, [-2, 0, -1]), (20, [0, 1])],
  [(15, [0, -2, 0, -2]), (16, [0, 0, 0, -1]), (17, [0, 0, 0, -1]), (18, [0, 1]), (19, [0, 2]), (20, [0, 0, -4, 0, -2]), (21, [4, 0, 3]), (22, [0, 0, 1]), (23, [0, 4, 0, 2])],
  [(15, [0, 2]), (16, [0, 0, 0, -1]), (17, [0, 2]), (18, [0, -2, 0, -1]), (20, [2, 0, 2]), (21, [0, 0, -2, 0, -1]), (23, [0, 2, 0, 1])],
  [(15, [0, 1]), (16, [0, 2]), (17, [0, 4, 0, 1]), (19, [0, -2, 0, -1]), (20, [0, 0, 1]), (21, [2, 0, 1])],
  [(20, [0, 4, 0, 2]), (21, [0, 2, 0, 1])]]

/-- `L` as entry numbers (entry `k ≤ 6` is the numeral `k`). -/
def codeL : Fin 24 → Fin 24 → ℕ := ![![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6]]

/-- `ε` as entry numbers. -/
def codeE : Fin 24 → Fin 24 → ℕ := ![![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]

set_option maxRecDepth 100000 in
theorem witL_check : checkInF2 (ofRows witLRows) 2 = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem witD1_check : checkInF2 (ofRows witD1Rows) (-3) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem witD2_check : checkInF2 (ofRows witD2Rows) (-3) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem witEps_check : checkInF2 (ofRows witEpsRows) 2 = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem witL_lead : checkLead (ofRows witLRows) (fun w v => polyOfCode (codeL w v)) 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem witEps_lead : checkLead (ofRows witEpsRows) (fun w v => polyOfCode (codeE w v)) (-4) = true := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem lenDer_eq_ofCode (h : R) : ∀ w v : Fin 24, (lenDer w v : R) = ofCode h (codeL w v) :=
  forall_fin24
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)

theorem lenDer_eq (h : R) (w v : Fin 24) : (lenDer w v : R) = pEval h (polyOfCode (codeL w v)) := by
  rw [← ofCode_eq]; exact lenDer_eq_ofCode h w v

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem epsDer_eq_ofCode (h : R) : ∀ w v : Fin 24, (epsDer w v : R) = ofCode h (codeE w v) :=
  forall_fin24
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
    (forall_fin24 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)

theorem epsDer_eq (h : R) (w v : Fin 24) : (epsDer w v : R) = pEval h (polyOfCode (codeE w v)) := by
  rw [← ofCode_eq]; exact epsDer_eq_ofCode h w v

/-! ## Survival -/

/-- **`L` survives to `E₂`.** -/
theorem lenClass_survivesTo_E2 (h a : R) : SurvivesTo h 0 lenDer (2 * a) 2 := by
  refine ⟨fun w z => a * pEval h (ofRows witLRows w z), ?_, ?_⟩
  · intro w v hw
    beta_reduce
    rw [lead_of_check h a _ _ 0 witL_lead w v hw, lenDer_eq h]
  · intro x y v hw
    rw [d1_smul, inF2_of_check h _ 2 witL_check x y v (by push_cast at hw; linarith), mul_zero]

/-- **The pair survives to `E₂`.** -/
theorem w0Pair_survivesTo_E2 (h a0 a1 : R) :
    SurvivesTo h (-5) (w0Pair (2 * a0) (2 * a1)) 1 2 := by
  refine ⟨fun w z => a0 * pEval h (ofRows witD1Rows w z) + a1 * pEval h (ofRows witD2Rows w z),
    ?_, ?_⟩
  · intro w v hw
    fin_cases w <;> fin_cases v <;>
      first
      | (simp [len] at hw; done)
      | (simp [ofRows, witD1Rows, witD2Rows, lk, pEval, w0Pair]; done)
      | (simp [ofRows, witD1Rows, witD2Rows, lk, pEval, w0Pair]; ring)
  · intro x y v hw
    have hw' : len x + len y - len v < -3 := by push_cast at hw; linarith
    rw [d1_add, d1_smul, d1_smul, inF2_of_check h _ (-3) witD1_check x y v hw',
      inF2_of_check h _ (-3) witD2_check x y v hw']
    ring

/-- **`ε` survives to `E₆`.** -/
theorem epsClass_survivesTo_E6 (h a : R) : SurvivesTo h (-4) epsDer (2 * a) 6 := by
  refine ⟨fun w z => a * pEval h (ofRows witEpsRows w z), ?_, ?_⟩
  · intro w v hw
    beta_reduce
    rw [lead_of_check h a _ _ (-4) witEps_lead w v hw, epsDer_eq h]
  · intro x y v hw
    rw [d1_smul, inF2_of_check h _ 2 witEps_check x y v (by push_cast at hw; linarith), mul_zero]

/-- **The degree-one row of `H₄`: exact pages.** Over a domain with `2`
invertible, `h ≠ 0` and `(h² + 2)(h² + 3)(h² + 4) ≠ 0` (for example `ℚ(q)`):
`L` and the pair survive to `E₂` but not to `E₃`; `ε` survives to `E₆` but not
to `E₇`. -/
theorem h4_degree_one_row_pages {K : Type*} [CommRing K] [IsDomain K] (h t : K)
    (ht : 2 * t = 1) (h0 : h ≠ 0) (hq2 : h ^ 2 + 2 ≠ 0) (hq3 : h ^ 2 + 3 ≠ 0)
    (hq4 : h ^ 2 + 4 ≠ 0) :
    (∀ a : K, SurvivesTo h 0 lenDer a 2 ∧ (SurvivesTo h 0 lenDer a 3 → a = 0)) ∧
    (∀ a0 a1 : K, SurvivesTo h (-5) (w0Pair a0 a1) 1 2 ∧
      (SurvivesTo h (-5) (w0Pair a0 a1) 1 3 → a0 = 0 ∧ a1 = 0)) ∧
    (∀ a : K, SurvivesTo h (-4) epsDer a 6 ∧ (SurvivesTo h (-4) epsDer a 7 → a = 0)) := by
  have h2 : (2 : K) ≠ 0 := fun e => by simp [e] at ht
  obtain ⟨dL, dP, dE⟩ := h4_degree_one_row_dies_by_E7 h h2 h0 hq2 hq3 hq4
  refine ⟨fun a => ⟨?_, dL a⟩, fun a0 a1 => ⟨?_, dP a0 a1⟩, fun a => ⟨?_, dE a⟩⟩
  · have := lenClass_survivesTo_E2 h (t * a)
    rwa [← mul_assoc, ht, one_mul] at this
  · have := w0Pair_survivesTo_E2 h (t * a0) (t * a1)
    rwa [← mul_assoc, ← mul_assoc, ht, one_mul, one_mul] at this
  · have := epsClass_survivesTo_E6 h (t * a)
    rwa [← mul_assoc, ht, one_mul] at this

end QOU.BraidKnot.LengthSpectralSequence.H4
