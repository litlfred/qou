import HeckeTemperleyLieb.OcneanuTrace
import HeckeTemperleyLieb.HeckeSandwichReduces

/-!
# Markov stabilisation weight of a three-strand cable on a braided tower

Pure algebra over a commutative ring `R` acting on a ring `A`; no ordering, no square root, no
division, no measured value.  This is the `k = 3` analogue of `CableStabilisationWeight.lean`
(`k = 2`).

Setting: a Markov trace `T` on a braided tower, five consecutive generators
`g1 = g m, g2 = g (m+1), g3 = g (m+2), g4 = g (m+3), g5 = g (m+4)` (strand positions `1 … 6`),
`q, q⁻¹ = qi` with `q * qi = 1`, and the Hecke quadratic relation
`g k * g k = (q - qi) • g k + 1`.  Cable A is strands `1-3` with generators `g1, g2`; cable B is
strands `4-6` with generators `g4, g5`.

* `symm3 qi a1 a2 = qi³ + qi² (a1 + a2) + qi (a1 a2 + a2 a1) + a1 a2 a1` is the unnormalised
  `q`-symmetriser of three strands; `symm3_eq_mul` gives its product form
  `(a1 + qi)(qi² + qi a2 + a2 a1) = S₂ · F₂`.  It absorbs both generators:
  `symm3 * a1 = q • symm3`, `symm3 * a2 = q • symm3` (`symm3_mul_left`, `symm3_mul_right`), and
  `symm3 * symm3 = [2][3] • symm3` (`symm3_mul_self`), `[2][3] = (q + qi)(q² + 1 + qi²) = [3]!`.
* `cable3 g1 g2 g3 g4 g5 = (g3 g2 g1)(g4 g3 g2)(g5 g4 g3)` is the cable crossing: the positive
  permutation braid (length `9`) carrying strands `1-3` across `4-6`.  It is the word
  `cable_word_k` of the `k = 3` probe `computations/probes/colour_k2_stabilisation_weight/probe_k.py`
  (for `k = 2` it is `g2 g1 g3 g2`, the cable `b a c b` of the `k = 2` file).
* `cable3_nat1`, `cable3_nat2`: `g1 C = C g4`, `g2 C = C g5`; hence (`cable3_symm3`) the crossing
  intertwines the symmetrisers, `C S_B = S_A C`.  Only the braid relations and the far commutations
  `g3 g1 = g1 g3`, `g4 g2 = g2 g4`, `g5 g3 = g3 g5` are used.

**Result (`tr_cable3_stabilisation`).** For `y ∈ H (m+2)` and `Z = y * S_A`,

  `tr (Z * C * S_B) = z³ q⁶ [2][3] tr Z`,   `[2][3] = (q + qi)(q² + 1 + qi²)`,

where `z` is the Markov parameter.  The general rule suggested by `k = 2` (`z² q² [2]`) and
`k = 3` is `z^k q^{k(k-1)} [k]!`.

**Derivation.**  `Z * C * S_B = Z * S_A * C = [3]! • (Z * C)` by naturality and `S_A² = [3]! S_A`
(`Z = y * S_A`); then `tr (Z C) = z³ q⁶ tr Z` (`tr_cable3_core`).  For the last: `C` ends in
`g5 g4 g3`; stabilising by `g5` (level `m+4`), then, after `g4 g3 g2 g4 g3 = g3 g4 g3 g2 g3` (far
commutation and the braid relation), by `g4` (level `m+3`), leaves
`Z g3 g2 g1 g3 g3 g2 g3`; four braid/far moves interleaved with four absorptions `Z g1 = q Z`,
`Z g2 = q Z` give `q⁴ Z g3 g2 g1` (`absorb_chain`), and one more stabilisation by `g3` (level
`m+2`) with `Z g2 g1 = q² Z` gives `z q² tr Z`.  Total `z · z · q⁴ · z q² = z³ q⁶`.

**Not covered here:** the inverse (negative-sign) cable, i.e. the analogue of
`tr_cable_stabilisation_inv`; see the report accompanying this file.

## Literature

* H. Wenzl, "On sequences of projections", C. R. Math. Rep. Acad. Sci. Canada 9 (1987) 5–9, and
  "Hecke algebras of type `A_n` and subfactors", Invent. Math. 92 (1988) 349–383: the Markov trace
  on the Hecke tower `H_n(q)`, its stabilisation property, and the `q`-symmetriser
  (quasi-idempotent) of a row of generators. Keys `[wenzl1987]`, `[wenzl1988]`.
* A. K. Aiston and H. R. Morton, "Idempotents of Hecke algebras of type A", J. Knot Theory Ramifications
  7 (1998) 463–487: the symmetrisers as sums over the parabolic subgroup and their trace calculus.
  Key `[aiston-morton-1997]`.
* C. Kassel and V. Turaev, *Braid Groups*, GTM 247 (2008), chapter 4: Hecke algebras, the
  Ocneanu trace, and the Markov property. Key `[kassel2008]`.

The identities are the algebraic content of the cable Markov stabilisation used in the
colour-weight computations; nothing here depends on a particular value of `z`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393699
-- Ref: [kassel2008]
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableStabilisation

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ## Word-rewriting helpers (tail forms) -/

/-- A braid relation, applied inside a right-nested word with an arbitrary tail. -/
theorem br_tail {a b c d : A} (h : a * b * a = c * d * c) (w : A) :
    a * (b * (a * w)) = c * (d * (c * w)) := by
  calc a * (b * (a * w)) = (a * b * a) * w := by simp only [mul_assoc]
    _ = (c * d * c) * w := by rw [h]
    _ = c * (d * (c * w)) := by simp only [mul_assoc]

/-- A braid relation at the end of a word. -/
theorem br_end {a b c d : A} (h : a * b * a = c * d * c) :
    a * (b * a) = c * (d * c) := by
  simpa only [mul_assoc] using h

/-- Two commuting letters, swapped inside a right-nested word. -/
theorem cm_tail {a b : A} (h : a * b = b * a) (w : A) : a * (b * w) = b * (a * w) := by
  rw [← mul_assoc, h, mul_assoc]

/-- Absorption of a letter by `Z` inside a right-nested word. -/
theorem absorb_tail {Z a : A} {q : R} (h : Z * a = q • Z) (w : A) :
    Z * (a * w) = q • (Z * w) := by
  rw [← mul_assoc, h, smul_mul_assoc]

/-! ## The symmetriser on three strands -/

/-- The (unnormalised) `q`-symmetriser on three strands, as the sum over `S₃` of the Hecke words,
weighted by `qi ^ (3 - length)`:
`qi³ + qi² (a₁ + a₂) + qi (a₁a₂ + a₂a₁) + a₁a₂a₁`. -/
def symm3 (qi : R) (a1 a2 : A) : A :=
  qi ^ 3 • (1 : A) + qi ^ 2 • (a1 + a2) + qi • (a1 * a2 + a2 * a1) + a1 * a2 * a1

/-- The product form `S₃ = S₂ · F₂`, with `S₂ = a₁ + qi` and `F₂ = qi² + qi a₂ + a₂ a₁`. -/
theorem symm3_eq_mul (qi : R) (a1 a2 : A) :
    symm3 qi a1 a2 =
      (a1 + algebraMap R A qi) * (algebraMap R A (qi ^ 2) + algebraMap R A qi * a2 + a2 * a1) := by
  simp only [symm3, Algebra.algebraMap_eq_smul_one, mul_add, add_mul, smul_mul_assoc,
    mul_smul_comm, mul_one, one_mul, smul_smul, smul_add, mul_assoc]
  module

/-- `S₃ a₁ = q S₃`. -/
theorem symm3_mul_left (q qi : R) (hqq : q * qi = 1) (a1 a2 : A)
    (hq1 : a1 * a1 = (q - qi) • a1 + 1) :
    symm3 qi a1 a2 * a1 = q • symm3 qi a1 a2 := by
  have e2 : a2 * a1 * a1 = (q - qi) • (a2 * a1) + a2 := by
    rw [mul_assoc, hq1, mul_add, mul_smul_comm, mul_one]
  have e3 : a1 * a2 * a1 * a1 = (q - qi) • (a1 * a2 * a1) + a1 * a2 := by
    rw [mul_assoc, hq1, mul_add, mul_smul_comm, mul_one]
  unfold symm3
  simp only [add_mul, smul_mul_assoc, one_mul, e2, e3, hq1, smul_add, smul_smul]
  match_scalars <;>
    first
    | ring1
    | linear_combination (-qi ^ 2) * hqq
    | linear_combination (-qi) * hqq
    | linear_combination (-1) * hqq

/-- `S₃ a₂ = q S₃`. -/
theorem symm3_mul_right (q qi : R) (hqq : q * qi = 1) (a1 a2 : A)
    (hq2 : a2 * a2 = (q - qi) • a2 + 1) (hbr : a2 * a1 * a2 = a1 * a2 * a1) :
    symm3 qi a1 a2 * a2 = q • symm3 qi a1 a2 := by
  have e1 : a1 * a2 * a2 = (q - qi) • (a1 * a2) + a1 := by
    rw [mul_assoc, hq2, mul_add, mul_smul_comm, mul_one]
  have e4 : a1 * a2 * a1 * a2 = (q - qi) • (a1 * a2 * a1) + a2 * a1 := by
    calc a1 * a2 * a1 * a2 = a2 * a1 * a2 * a2 := by rw [hbr]
      _ = a2 * a1 * (a2 * a2) := by rw [mul_assoc (a2 * a1) a2 a2]
      _ = (q - qi) • (a2 * a1 * a2) + a2 * a1 := by
          rw [hq2, mul_add, mul_smul_comm, mul_one]
      _ = (q - qi) • (a1 * a2 * a1) + a2 * a1 := by rw [hbr]
  unfold symm3
  simp only [add_mul, smul_mul_assoc, one_mul, e1, e4, hq2, hbr, smul_add, smul_smul]
  match_scalars <;>
    first
    | ring1
    | linear_combination (-qi ^ 2) * hqq
    | linear_combination (-qi) * hqq
    | linear_combination (-1) * hqq

/-- **`S₃² = [2][3] S₃`**, with `[2][3] = (q + qi)(q² + 1 + qi²) = [3]!`. -/
theorem symm3_mul_self (q qi : R) (hqq : q * qi = 1) (a1 a2 : A)
    (hq1 : a1 * a1 = (q - qi) • a1 + 1) (hq2 : a2 * a2 = (q - qi) • a2 + 1)
    (hbr : a2 * a1 * a2 = a1 * a2 * a1) :
    symm3 qi a1 a2 * symm3 qi a1 a2
      = ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) • symm3 qi a1 a2 := by
  have h1 := symm3_mul_left q qi hqq a1 a2 hq1
  have h2 := symm3_mul_right q qi hqq a1 a2 hq2 hbr
  have key : ∀ S : A, S * a1 = q • S → S * a2 = q • S →
      S * symm3 qi a1 a2 = ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) • S := by
    intro S ha hb
    unfold symm3
    simp only [mul_add, mul_smul_comm, mul_one, ← mul_assoc, ha, hb, smul_mul_assoc, smul_add,
      smul_smul]
    match_scalars
    linear_combination (q + qi) * hqq
  exact key _ h1 h2


/-- Membership of the symmetriser in a subalgebra containing its two generators. -/
theorem symm3_mem (qi : R) {S : Subalgebra R A} {a1 a2 : A} (h1 : a1 ∈ S) (h2 : a2 ∈ S) :
    symm3 qi a1 a2 ∈ S := by
  unfold symm3
  exact add_mem (add_mem (add_mem (S.smul_mem S.one_mem _) (S.smul_mem (add_mem h1 h2) _))
    (S.smul_mem (add_mem (mul_mem h1 h2) (mul_mem h2 h1)) _)) (mul_mem (mul_mem h1 h2) h1)

/-! ## The cable crossing of two three-strand cables -/

/-- The braid and far-commutation relations among five consecutive generators `g1 … g5`. -/
structure Braid5 (g1 g2 g3 g4 g5 : A) : Prop where
  b12 : g2 * g1 * g2 = g1 * g2 * g1
  b23 : g3 * g2 * g3 = g2 * g3 * g2
  b34 : g4 * g3 * g4 = g3 * g4 * g3
  b45 : g5 * g4 * g5 = g4 * g5 * g4
  c13 : g3 * g1 = g1 * g3
  c24 : g4 * g2 = g2 * g4
  c35 : g5 * g3 = g3 * g5

/-- A braided tower supplies the relations of `Braid5` for `g m, …, g (m+4)`. -/
theorem Braid5.ofTower (T : MarkovTrace R A) [BraidedTower T] (m : ℕ) :
    Braid5 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)) where
  b12 := BraidedTower.braid m
  b23 := BraidedTower.braid (m + 1)
  b34 := BraidedTower.braid (m + 2)
  b45 := BraidedTower.braid (m + 3)
  c13 := BraidedTower.far (T := T) (m + 2) m (by omega)
  c24 := BraidedTower.far (T := T) (m + 3) (m + 1) (by omega)
  c35 := BraidedTower.far (T := T) (m + 4) (m + 2) (by omega)

/-- The crossing of the cable `{g1, g2}` (strands 1-3) over the cable `{g4, g5}` (strands 4-6),
the positive permutation braid `(g3 g2 g1)(g4 g3 g2)(g5 g4 g3)` of length 9. -/
def cable3 (g1 g2 g3 g4 g5 : A) : A := (g3 * g2 * g1) * (g4 * g3 * g2) * (g5 * g4 * g3)

theorem cable3_eq (g1 g2 g3 g4 g5 : A) :
    cable3 g1 g2 g3 g4 g5 = g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * g3))))))) := by
  simp only [cable3, mul_assoc]

/-- Naturality, first generator: `g1 C = C g4`. -/
theorem cable3_nat1 {g1 g2 g3 g4 g5 : A} (h : Braid5 g1 g2 g3 g4 g5) :
    g1 * cable3 g1 g2 g3 g4 g5 = cable3 g1 g2 g3 g4 g5 * g4 := by
  rw [cable3_eq]
  have hr : g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * g3))))))) * g4
      = g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * (g3 * g4)))))))) := by
    simp only [mul_assoc]
  rw [hr]
  conv_lhs =>
    rw [cm_tail h.c13.symm, br_tail h.b12.symm, cm_tail h.c24.symm, br_tail h.b23.symm,
      cm_tail h.c35.symm, br_end h.b34.symm]

/-- Naturality, second generator: `g2 C = C g5`. -/
theorem cable3_nat2 {g1 g2 g3 g4 g5 : A} (h : Braid5 g1 g2 g3 g4 g5) :
    g2 * cable3 g1 g2 g3 g4 g5 = cable3 g1 g2 g3 g4 g5 * g5 := by
  rw [cable3_eq]
  have hr : g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * g3))))))) * g5
      = g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g5 * (g4 * (g3 * g5)))))))) := by
    simp only [mul_assoc]
  rw [hr]
  conv_lhs =>
    rw [br_tail h.b23.symm, cm_tail h.c13, br_tail h.b34.symm, cm_tail h.c24,
      br_tail h.b45.symm, h.c35]

/-- **The cable crossing intertwines the two symmetrisers**: `C S_B = S_A C`. -/
theorem cable3_symm3 {g1 g2 g3 g4 g5 : A} (qi : R) (h : Braid5 g1 g2 g3 g4 g5) :
    cable3 g1 g2 g3 g4 g5 * symm3 qi g4 g5 = symm3 qi g1 g2 * cable3 g1 g2 g3 g4 g5 := by
  have n1 := cable3_nat1 h
  have n2 := cable3_nat2 h
  have f45 : cable3 g1 g2 g3 g4 g5 * (g4 * g5) = g1 * g2 * cable3 g1 g2 g3 g4 g5 := by
    rw [← mul_assoc, ← n1, mul_assoc, ← n2, ← mul_assoc]
  have f54 : cable3 g1 g2 g3 g4 g5 * (g5 * g4) = g2 * g1 * cable3 g1 g2 g3 g4 g5 := by
    rw [← mul_assoc, ← n2, mul_assoc, ← n1, ← mul_assoc]
  have f454 : cable3 g1 g2 g3 g4 g5 * (g4 * g5 * g4)
      = g1 * g2 * g1 * cable3 g1 g2 g3 g4 g5 := by
    rw [← mul_assoc, f45, mul_assoc, ← n1, ← mul_assoc]
  unfold symm3
  simp only [mul_add, mul_smul_comm, mul_one, ← n1, ← n2, f45, f54, f454, add_mul,
    smul_mul_assoc, one_mul]


/-! ## The trace of the cable, with `Z` absorbing the A-cable -/

/-- Stabilisation by a letter `g` strictly inside a word `P g Q` at level `n`. -/
theorem tr_stab_mid (T : MarkovTrace R A) {n : ℕ} (g P Q : A)
    (hg : ∀ x ∈ T.H n, T.tr (x * g) = T.z * T.tr x) (hP : P ∈ T.H n) (hQ : Q ∈ T.H n) :
    T.tr (P * g * Q) = T.z * T.tr (P * Q) := by
  calc T.tr (P * g * Q) = T.tr (Q * (P * g)) := T.tr_mul_comm _ _
    _ = T.tr (Q * P * g) := by rw [mul_assoc]
    _ = T.z * T.tr (Q * P) := hg _ (Subalgebra.mul_mem _ hQ hP)
    _ = T.z * T.tr (P * Q) := by rw [T.tr_mul_comm Q P]

/-- The purely algebraic reduction: with `Z g1 = q Z`, `Z g2 = q Z`,
`Z g3 g2 g1 g3 g3 g2 g3 = q⁴ Z g3 g2 g1`. -/
theorem absorb_chain {Z g1 g2 g3 : A} (q : R) (hb12 : g2 * g1 * g2 = g1 * g2 * g1)
    (hb23 : g3 * g2 * g3 = g2 * g3 * g2) (c13 : g3 * g1 = g1 * g3)
    (hZ1 : Z * g1 = q • Z) (hZ2 : Z * g2 = q • Z) (w : A) :
    Z * (g3 * (g2 * (g1 * (g3 * (g3 * (g2 * (g3 * w)))))))
      = q ^ 4 • (Z * (g3 * (g2 * (g1 * w)))) := by
  calc Z * (g3 * (g2 * (g1 * (g3 * (g3 * (g2 * (g3 * w)))))))
      = Z * (g3 * (g2 * (g1 * (g3 * (g2 * (g3 * (g2 * w))))))) := by rw [br_tail hb23 w]
    _ = Z * (g3 * (g2 * (g3 * (g1 * (g2 * (g3 * (g2 * w))))))) := by
        rw [cm_tail c13.symm]
    _ = Z * (g2 * (g3 * (g2 * (g1 * (g2 * (g3 * (g2 * w))))))) := by rw [br_tail hb23]
    _ = q • (Z * (g3 * (g2 * (g1 * (g2 * (g3 * (g2 * w))))))) := by rw [absorb_tail hZ2]
    _ = q • (Z * (g3 * (g1 * (g2 * (g1 * (g3 * (g2 * w))))))) := by rw [br_tail hb12]
    _ = q • (Z * (g1 * (g3 * (g2 * (g1 * (g3 * (g2 * w))))))) := by rw [cm_tail c13]
    _ = q • (q • (Z * (g3 * (g2 * (g1 * (g3 * (g2 * w))))))) := by rw [absorb_tail hZ1]
    _ = q • (q • (Z * (g3 * (g2 * (g3 * (g1 * (g2 * w))))))) := by
        rw [cm_tail c13.symm (g2 * w)]
    _ = q • (q • (Z * (g2 * (g3 * (g2 * (g1 * (g2 * w))))))) := by rw [br_tail hb23]
    _ = q • (q • (q • (Z * (g3 * (g2 * (g1 * (g2 * w))))))) := by rw [absorb_tail hZ2]
    _ = q • (q • (q • (Z * (g3 * (g1 * (g2 * (g1 * w))))))) := by rw [br_tail hb12]
    _ = q • (q • (q • (Z * (g1 * (g3 * (g2 * (g1 * w))))))) := by rw [cm_tail c13]
    _ = q • (q • (q • (q • (Z * (g3 * (g2 * (g1 * w))))))) := by rw [absorb_tail hZ1]
    _ = q ^ 4 • (Z * (g3 * (g2 * (g1 * w)))) := by
        simp only [smul_smul]; congr 1; ring

/-- **Core (abstract form).** `tr (Z C) = z³ q⁶ tr Z`, with three Markov stabilisations (by `g5`,
`g4`, `g3`, at levels `m+4`, `m+3`, `m+2`) and six absorptions of `g1`/`g2` by `Z`. -/
theorem tr_cable3_core (T : MarkovTrace R A) (q : R) (m : ℕ) (g1 g2 g3 g4 g5 Z : A)
    (hB : Braid5 g1 g2 g3 g4 g5)
    (h1 : g1 ∈ T.H (m + 1)) (h2 : g2 ∈ T.H (m + 2)) (h3 : g3 ∈ T.H (m + 3))
    (h4 : g4 ∈ T.H (m + 4)) (hZ : Z ∈ T.H (m + 2))
    (hZ1 : Z * g1 = q • Z) (hZ2 : Z * g2 = q • Z)
    (hM3 : ∀ x ∈ T.H (m + 2), T.tr (x * g3) = T.z * T.tr x)
    (hM4 : ∀ x ∈ T.H (m + 3), T.tr (x * g4) = T.z * T.tr x)
    (hM5 : ∀ x ∈ T.H (m + 4), T.tr (x * g5) = T.z * T.tr x) :
    T.tr (Z * cable3 g1 g2 g3 g4 g5) = T.z ^ 3 * q ^ 6 * T.tr Z := by
  have l12 : T.H (m + 1) ≤ T.H (m + 2) := T.H_mono (by omega)
  have l23 : T.H (m + 2) ≤ T.H (m + 3) := T.H_mono (by omega)
  have l34 : T.H (m + 3) ≤ T.H (m + 4) := T.H_mono (by omega)
  -- memberships at the three levels
  have h1b : g1 ∈ T.H (m + 2) := l12 h1
  have h1c : g1 ∈ T.H (m + 3) := l23 h1b
  have h1d : g1 ∈ T.H (m + 4) := l34 h1c
  have h2c : g2 ∈ T.H (m + 3) := l23 h2
  have h2d : g2 ∈ T.H (m + 4) := l34 h2c
  have h3d : g3 ∈ T.H (m + 4) := l34 h3
  have hZc : Z ∈ T.H (m + 3) := l23 hZ
  have hZd : Z ∈ T.H (m + 4) := l34 hZc
  -- step 1: stabilise by g5
  have S1 : T.tr (Z * cable3 g1 g2 g3 g4 g5)
      = T.z * T.tr (Z * (g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g4 * g3)))))))) := by
    have hP : Z * (g3 * (g2 * (g1 * (g4 * (g3 * g2))))) ∈ T.H (m + 4) := by
      repeat' (first | assumption | apply Subalgebra.mul_mem)
    have hQ : g4 * g3 ∈ T.H (m + 4) := by
      repeat' (first | assumption | apply Subalgebra.mul_mem)
    have e : Z * cable3 g1 g2 g3 g4 g5
        = (Z * (g3 * (g2 * (g1 * (g4 * (g3 * g2)))))) * g5 * (g4 * g3) := by
      rw [cable3_eq]; simp only [mul_assoc]
    have e' : (Z * (g3 * (g2 * (g1 * (g4 * (g3 * g2)))))) * (g4 * g3)
        = Z * (g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g4 * g3))))))) := by
      simp only [mul_assoc]
    rw [e, tr_stab_mid T g5 _ _ hM5 hP hQ, e']
  -- step 2: stabilise by g4
  have S2 : T.tr (Z * (g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g4 * g3))))))))
      = T.z * T.tr (Z * (g3 * (g2 * (g1 * (g3 * (g3 * (g2 * g3))))))) := by
    have e1 : Z * (g3 * (g2 * (g1 * (g4 * (g3 * (g2 * (g4 * g3)))))))
        = Z * (g3 * (g2 * (g1 * (g3 * (g4 * (g3 * (g2 * g3))))))) := by
      rw [cm_tail hB.c24.symm, br_tail hB.b34]
    have hP : Z * (g3 * (g2 * (g1 * g3))) ∈ T.H (m + 3) := by
      repeat' (first | assumption | apply Subalgebra.mul_mem)
    have hQ : g3 * (g2 * g3) ∈ T.H (m + 3) := by
      repeat' (first | assumption | apply Subalgebra.mul_mem)
    have e : Z * (g3 * (g2 * (g1 * (g3 * (g4 * (g3 * (g2 * g3)))))))
        = (Z * (g3 * (g2 * (g1 * g3)))) * g4 * (g3 * (g2 * g3)) := by
      simp only [mul_assoc]
    have e' : (Z * (g3 * (g2 * (g1 * g3)))) * (g3 * (g2 * g3))
        = Z * (g3 * (g2 * (g1 * (g3 * (g3 * (g2 * g3)))))) := by
      simp only [mul_assoc]
    rw [e1, e, tr_stab_mid T g4 _ _ hM4 hP hQ, e']
  -- step 3: absorb
  have S3 : Z * (g3 * (g2 * (g1 * (g3 * (g3 * (g2 * g3))))))
      = q ^ 4 • (Z * (g3 * (g2 * g1))) := by
    simpa only [mul_one] using absorb_chain q hB.b12 hB.b23 hB.c13 hZ1 hZ2 1
  -- step 4: stabilise by g3
  have S4 : T.tr (Z * (g3 * (g2 * g1))) = T.z * q ^ 2 * T.tr Z := by
    have hQ : g2 * g1 ∈ T.H (m + 2) := by
      repeat' (first | assumption | apply Subalgebra.mul_mem)
    have e : Z * (g3 * (g2 * g1)) = Z * g3 * (g2 * g1) := by simp only [mul_assoc]
    have hq2 : Z * (g2 * g1) = q ^ 2 • Z := by
      rw [absorb_tail hZ2, hZ1, smul_smul, sq]
    rw [e, tr_stab_mid T g3 Z _ hM3 hZ hQ, hq2, map_smul, smul_eq_mul]
    ring
  rw [S1, S2, S3, map_smul, smul_eq_mul, S4]
  ring

/-! ## The cable on a braided tower -/

/-- **Markov stabilisation weight of the three-strand cable crossing.**
With `a₁ = g m`, `a₂ = g (m+1)` (cable A), `b₁ = g (m+3)`, `b₂ = g (m+4)` (cable B), the cable
crossing `C = cable3` and `Z = y * S_A` for `y ∈ H (m+2)`:

  `tr (Z * C * S_B) = z³ q⁶ [2][3] tr Z`,  `[2][3] = (q + qi)(q² + 1 + qi²) = [3]!`. -/
theorem tr_cable3_stabilisation (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (m : ℕ)
    (y : A) (hy : y ∈ T.H (m + 2)) :
    T.tr (y * symm3 qi (T.g m) (T.g (m + 1)) *
        cable3 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)) *
        symm3 qi (T.g (m + 3)) (T.g (m + 4)))
      = T.z ^ 3 * q ^ 6 * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) *
        T.tr (y * symm3 qi (T.g m) (T.g (m + 1))) := by
  have hB := Braid5.ofTower T m
  have hSa1 := symm3_mul_left q qi hqq (T.g m) (T.g (m + 1)) (hq m)
  have hSa2 := symm3_mul_right q qi hqq (T.g m) (T.g (m + 1)) (hq (m + 1))
    (BraidedTower.braid m)
  have hSS := symm3_mul_self q qi hqq (T.g m) (T.g (m + 1)) (hq m) (hq (m + 1))
    (BraidedTower.braid m)
  have nat := cable3_symm3 qi hB
  have hSmem : symm3 qi (T.g m) (T.g (m + 1)) ∈ T.H (m + 2) :=
    symm3_mem qi (T.H_mono (by omega : m + 1 ≤ m + 2) (T.g_mem m)) (T.g_mem (m + 1))
  have hZ : y * symm3 qi (T.g m) (T.g (m + 1)) ∈ T.H (m + 2) := Subalgebra.mul_mem _ hy hSmem
  have hZ1 : y * symm3 qi (T.g m) (T.g (m + 1)) * T.g m
      = q • (y * symm3 qi (T.g m) (T.g (m + 1))) := by
    rw [mul_assoc, hSa1, mul_smul_comm]
  have hZ2 : y * symm3 qi (T.g m) (T.g (m + 1)) * T.g (m + 1)
      = q • (y * symm3 qi (T.g m) (T.g (m + 1))) := by
    rw [mul_assoc, hSa2, mul_smul_comm]
  have core := tr_cable3_core T q m (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3))
    (T.g (m + 4)) (y * symm3 qi (T.g m) (T.g (m + 1))) hB (T.g_mem m) (T.g_mem (m + 1))
    (T.g_mem (m + 2)) (T.g_mem (m + 3)) hZ hZ1 hZ2 (T.markov (m + 2)) (T.markov (m + 3))
    (T.markov (m + 4))
  calc _ = T.tr (y * symm3 qi (T.g m) (T.g (m + 1)) *
          (cable3 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)) *
            symm3 qi (T.g (m + 3)) (T.g (m + 4)))) := by rw [mul_assoc]
    _ = T.tr (y * symm3 qi (T.g m) (T.g (m + 1)) *
          (symm3 qi (T.g m) (T.g (m + 1)) *
            cable3 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)))) := by
        rw [nat]
    _ = T.tr (((q + qi) * (q ^ 2 + 1 + qi ^ 2)) •
          (y * symm3 qi (T.g m) (T.g (m + 1)) *
            cable3 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)))) := by
        congr 1
        calc _ = y * (symm3 qi (T.g m) (T.g (m + 1)) * symm3 qi (T.g m) (T.g (m + 1))) *
              cable3 (T.g m) (T.g (m + 1)) (T.g (m + 2)) (T.g (m + 3)) (T.g (m + 4)) := by
              simp only [mul_assoc]
          _ = _ := by rw [hSS, mul_smul_comm, smul_mul_assoc]
    _ = _ := by rw [map_smul, smul_eq_mul, core]; ring

end QOU.MassTheory.MTower.CableStabilisation
