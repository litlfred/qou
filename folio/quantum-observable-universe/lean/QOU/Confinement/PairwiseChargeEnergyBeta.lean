import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import Mathlib.Tactic.LinearCombination

/-!
# A pairwise charge energy escapes the conserved-charge no-go for `n ⊗ ν → p ⊗ e⁻`

Bean `qou-99qc`. Pre-registered in
`computations/probes/qbeta_pairwise_em_split/PREREGISTRATION.md`.

PR #8676 (`QOU.QuarkState.HyperchargeGradingNoGo`) proves that an energy depending only on the
total of a **separable** additive strand charge `α(type) + β(flavour)` gives a zero split between
`n ⊗ ν = (q u)(q d)(q d)(ℓ u)` and `p ⊗ e⁻ = (q u)(q u)(q d)(ℓ d)`, and that an additive charge `χ`
has equal totals iff `χ(q,d) + χ(ℓ,u) = χ(q,u) + χ(ℓ,d)`. Electric charge `Q = T³ + Y` is
separable. This file asks whether a **pairwise** charge energy escapes that no-go.

## Results (generic commutative ring `R`, §7c, with `/ x` read as `* Ring.inverse x` and unit
hypotheses for `2`, `3`, `q`, `q² + 1`; an ordered commutative ring only in §B's sign lemma)

**§A — uniform pairwise energy.** Strand charges are parameters `c_u, c_d` (quark doublet) and
`c_ν, c_e` (lepton doublet).
* `two_mul_pairSum` : `2 Σ_{i<j} Q_iQ_j = (Σ Q_i)² − Σ Q_i²` for every list.
* `uniformEnergy_eq` : `w Σ_{i<j}Q_iQ_j + s ΣQ_i² = (w/2)Q_tot² + (s − w/2) ΣQ_i²`.
  The first term is a function of a conserved total (killed by #8676); the second is the total of
  the additive charge `Q²`, which is NOT separable.
* `sqSum_diff` : under charge conservation `c_d + c_ν = c_u + c_e`,
  `ΣQ²(n⊗ν) − ΣQ²(p⊗e⁻) = (c_u − c_d)·((c_ν + c_e) − (c_u + c_d))`
  — a product of the flavour gap and the type (hypercharge) gap: exactly the type × flavour
  interaction #8676's `total_eq_iff` requires, produced by the cross term of `(T³ + Y)²`.
* `uniform_split` : the split is `(s − w/2)(c_u − c_d)((c_ν + c_e) − (c_u + c_d))`.
* `uniform_split_SM` : at `Q = (2/3, −1/3; 0, −1)` the split is `(2w − 4s)/3`;
  `uniform_split_SM_eq_zero_iff` : zero iff `w = 2s`. `pairOnly_split_SM` : the pure pairwise
  term (`s = 0`) gives `2w/3 ≠ 0` for `w ≠ 0`. **So a pairwise charge energy escapes the no-go.**

**§B — intra-nucleon vs nucleon–lepton weights.**
* `twoWeight_split_SM` : intra-nucleon `w_N`, nucleon–lepton `w_L`, self `s_q`, `s_ℓ`:
  split `= w_L − w_N/3 − s_q/3 − s_ℓ`. Its zero locus is one linear condition on four weights,
  and nothing in the corpus imposes it.
* `nucleon_em_split_SM` : the nucleon-only part `E(udd) − E(uud) = −w_N/3 − s_q/3`;
  `nucleon_em_split_neg` : negative for `w_N > 0`, `s_q ≥ 0` (EM makes the proton heavier).

**§C — the corpus two-term QED insertion, extended by one lepton strand.** Premises (not
corpus-derived): E1 the lepton strand is a spectator the braid `V³` does not touch, so the
4-strand weight space is `W_N ⊗ ℂ_ℓ`; E2 the derived quantum-trace weighting
`Tr(K^{⊗4} X (V³ ⊗ 1))/[2]_q⁴`, i.e. `NucleonWeightSpaceQTrace`'s rule at `n = 4`. The lepton `K`
weight is `q` (ν) or `q⁻¹` (e⁻), so both final states carry `K`-weight `q⁻¹·q = q·q⁻¹ = 1`.
All charges in §C are whole numbers: single strands in third-units `3Q` (the electron is `−3`)
and pairs in ninth-units `(3Q) ⊗ (3Q)`, as in `NucleonWeightSpaceTwoTerm` §8. Each value is `9`
times its value in charge units.
* `Q12p_eq_mul` … `Q23n_eq_mul` : the corpus pair matrices are products of the single-strand
  charge matrices defined here.
* `allPairs4_nNu`, `allPairs4_pE` : the covariant all-pairs insertion is the scalar `−3` on
  `n ⊗ ν` and `−9` on `p ⊗ e⁻` (`−1/3` and `−1` in charge units).
* `covariant_raw_split` : raw split `= −6P(q)/(q²(q²+1)⁴)`, `P = q¹²−3q¹⁰+3q⁸−5q⁶+3q⁴−3q²+1`
  (`= 9/8` at `q = 1`; `1/8` in charge units).
* `connTrace_smul_one`, `covariant_connected_split` : the connected subtraction removes every
  scalar insertion, so the connected covariant split is `0`. **The pairwise term that escapes
  the no-go lives entirely in the static part that the scored "connected" convention discards.**
* `trace_Q3p_borromeanV3`, `adjacent_raw_split` : the non-covariant adjacent `Q₁₂ + Q₂₃ + Q₃₄`
  (labelled comparison, not braid-covariant, #8552) gives
  `3(3q¹⁰ − 10q⁸ + 13q⁶ − 8q⁴ + 4q² − 1)/(q²+1)⁴` raw.

## What is NOT claimed

* No coupling `w`, `w_N`, `w_L`, `s` is derived: `NeutronProtonEMSign` already records that the
  EM coupling is not derived. The overall sign of `m_e · t` is not fixed by the corpus
  (`two_term_qtrace_weighting.py`: pre-registered `+`, compute `−`). E1 and E2 are premises.
* Nothing here identifies any split with `Q_β` or with `m_n − m_p`.

-- Ref: [leitner2026] bean qou-99qc; PR #8676; issue #8524
-/

namespace QOU.QuarkState.PairwiseChargeEnergyBeta

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {R : Type*} [CommRing R]

/-- The ring inverse of a positive unit is positive. -/
private theorem inverse_pos_of_unit {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] {x : S} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  by_contra hneg
  push_neg at hneg
  have h := mul_nonpos_of_nonneg_of_nonpos hx.le hneg
  rw [Ring.mul_inverse_cancel _ hu] at h
  exact absurd h (not_le.mpr zero_lt_one)

/-! ## §A. Uniform pairwise energy on strand-charge lists -/

/-- `Σ_{i<j} Q_i Q_j` of a list of strand charges. -/
def pairSum : List R → R
  | [] => 0
  | a :: L => a * L.sum + pairSum L

/-- `Σ Q_i²`. -/
def sqSum : List R → R
  | [] => 0
  | a :: L => a ^ 2 + sqSum L

theorem two_mul_pairSum (L : List R) : 2 * pairSum L = L.sum ^ 2 - sqSum L := by
  induction L with
  | nil => simp [pairSum, sqSum]
  | cons a L ih =>
    simp only [pairSum, sqSum, List.sum_cons]
    linear_combination ih

/-- `n ⊗ ν` strand charges `(c_u, c_d, c_d, c_ν)`. -/
def nNu (cu cd cnu : R) : List R := [cu, cd, cd, cnu]

/-- `p ⊗ e⁻` strand charges `(c_u, c_u, c_d, c_e)`. -/
def pE (cu cd ce : R) : List R := [cu, cu, cd, ce]

/-- Uniform pairwise charge energy with a self term. -/
def uniformEnergy (w s : R) (L : List R) : R := w * pairSum L + s * sqSum L

theorem uniformEnergy_eq (h2 : IsUnit (2 : R)) (w s : R) (L : List R) :
    uniformEnergy w s L =
      w * Ring.inverse 2 * L.sum ^ 2 + (s - w * Ring.inverse 2) * sqSum L := by
  have h := two_mul_pairSum L
  have e := Ring.mul_inverse_cancel _ h2
  unfold uniformEnergy
  linear_combination (w * Ring.inverse 2) * h - (w * pairSum L) * e

/-- Charge conservation of the exchange is `c_d + c_ν = c_u + c_e`. -/
theorem total_eq_iff_conserved (cu cd cnu ce : R) :
    (nNu cu cd cnu).sum = (pE cu cd ce).sum ↔ cd + cnu = cu + ce := by
  simp only [nNu, pE, List.sum_cons, List.sum_nil]
  constructor <;> intro h <;> linear_combination h

/-- **The `Q²` total is not conserved**: its change is (flavour gap) × (type gap). -/
theorem sqSum_diff (cu cd cnu ce : R) (hcons : cd + cnu = cu + ce) :
    sqSum (nNu cu cd cnu) - sqSum (pE cu cd ce) = (cu - cd) * ((cnu + ce) - (cu + cd)) := by
  have hn : cnu = cu + ce - cd := by linear_combination hcons
  simp only [sqSum, nNu, pE]
  rw [hn]; ring

/-- **Uniform pairwise split**, general charges. -/
theorem uniform_split (h2 : IsUnit (2 : R)) (cu cd cnu ce w s : R) (hcons : cd + cnu = cu + ce) :
    uniformEnergy w s (nNu cu cd cnu) - uniformEnergy w s (pE cu cd ce) =
      (s - w * Ring.inverse 2) * ((cu - cd) * ((cnu + ce) - (cu + cd))) := by
  have ht := (total_eq_iff_conserved cu cd cnu ce).mpr hcons
  rw [uniformEnergy_eq h2, uniformEnergy_eq h2, ht, ← sqSum_diff cu cd cnu ce hcons]; ring

/-- **Uniform pairwise split at the Standard-Model charges** `(2/3, −1/3; 0, −1)`
(`1/3 = Ring.inverse 3`). -/
theorem uniform_split_SM (h3 : IsUnit (3 : R)) (w s : R) :
    uniformEnergy w s (nNu (2 * Ring.inverse 3) (-Ring.inverse 3) 0) -
        uniformEnergy w s (pE (2 * Ring.inverse 3) (-Ring.inverse 3) (-1)) =
      (2 * w - 4 * s) * Ring.inverse 3 := by
  have e := Ring.mul_inverse_cancel _ h3
  simp only [uniformEnergy, pairSum, sqSum, nNu, pE, List.sum_cons, List.sum_nil]
  grind

theorem uniform_split_SM_eq_zero_iff (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (w s : R) :
    uniformEnergy w s (nNu (2 * Ring.inverse 3) (-Ring.inverse 3) 0) -
        uniformEnergy w s (pE (2 * Ring.inverse 3) (-Ring.inverse 3) (-1)) = 0 ↔
      w = 2 * s := by
  rw [uniform_split_SM h3, h3.ringInverse.mul_left_eq_zero, sub_eq_zero]
  constructor
  · intro h
    have h4 : (2 : R) * (w - 2 * s) = 0 := by linear_combination h
    exact sub_eq_zero.mp (h2.mul_right_eq_zero.mp h4)
  · intro h; rw [h]; ring

/-- **The pure pairwise term escapes**: split `2w/3`. -/
theorem pairOnly_split_SM (h3 : IsUnit (3 : R)) (w : R) :
    uniformEnergy w 0 (nNu (2 * Ring.inverse 3) (-Ring.inverse 3) 0) -
        uniformEnergy w 0 (pE (2 * Ring.inverse 3) (-Ring.inverse 3) (-1)) =
      2 * w * Ring.inverse 3 := by
  rw [uniform_split_SM h3]; ring

/-! ## §B. Intra-nucleon vs nucleon–lepton weights -/

/-- Nucleon (quark list `Lq`) plus one lepton of charge `cl`, four weights. -/
def twoWeightEnergy (wN wL sq sl : R) (Lq : List R) (cl : R) : R :=
  wN * pairSum Lq + wL * cl * Lq.sum + sq * sqSum Lq + sl * cl ^ 2

/-- **Two-weight split at Standard-Model charges.** -/
theorem twoWeight_split_SM (h3 : IsUnit (3 : R)) (wN wL sq sl : R) :
    twoWeightEnergy wN wL sq sl [2 * Ring.inverse 3, -Ring.inverse 3, -Ring.inverse 3] 0 -
        twoWeightEnergy wN wL sq sl [2 * Ring.inverse 3, 2 * Ring.inverse 3, -Ring.inverse 3] (-1) =
      wL - wN * Ring.inverse 3 - sq * Ring.inverse 3 - sl := by
  have e := Ring.mul_inverse_cancel _ h3
  simp only [twoWeightEnergy, pairSum, sqSum, List.sum_cons, List.sum_nil]
  grind

/-- Equal weights recover §A. -/
theorem twoWeight_uniform_SM (h3 : IsUnit (3 : R)) (w s : R) :
    twoWeightEnergy w w s s [2 * Ring.inverse 3, -Ring.inverse 3, -Ring.inverse 3] 0 -
        twoWeightEnergy w w s s [2 * Ring.inverse 3, 2 * Ring.inverse 3, -Ring.inverse 3] (-1) =
      uniformEnergy w s (nNu (2 * Ring.inverse 3) (-Ring.inverse 3) 0) -
        uniformEnergy w s (pE (2 * Ring.inverse 3) (-Ring.inverse 3) (-1)) := by
  have e := Ring.mul_inverse_cancel _ h3
  rw [twoWeight_split_SM h3, uniform_split_SM h3]
  grind

/-- **Nucleon-only EM split** `E(udd) − E(uud) = −w_N/3 − s_q/3`. -/
theorem nucleon_em_split_SM (h3 : IsUnit (3 : R)) (wN sq : R) :
    twoWeightEnergy wN 0 sq 0 [2 * Ring.inverse 3, -Ring.inverse 3, -Ring.inverse 3] 0 -
        twoWeightEnergy wN 0 sq 0 [2 * Ring.inverse 3, 2 * Ring.inverse 3, -Ring.inverse 3] 0 =
      -wN * Ring.inverse 3 - sq * Ring.inverse 3 := by
  have e := Ring.mul_inverse_cancel _ h3
  simp only [twoWeightEnergy, pairSum, sqSum, List.sum_cons, List.sum_nil]
  grind

/-- For a repulsive like-charge coupling `w_N > 0` and `s_q ≥ 0`, EM makes the neutron lighter. -/
theorem nucleon_em_split_neg {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (h3 : IsUnit (3 : S)) (wN sq : S) (hw : 0 < wN) (hs : 0 ≤ sq) :
    twoWeightEnergy wN 0 sq 0 [2 * Ring.inverse 3, -Ring.inverse 3, -Ring.inverse 3] 0 -
        twoWeightEnergy wN 0 sq 0 [2 * Ring.inverse 3, 2 * Ring.inverse 3, -Ring.inverse 3] 0 < 0 := by
  rw [nucleon_em_split_SM h3]
  have hr := inverse_pos_of_unit (by norm_num : (0 : S) < 3) h3
  nlinarith [mul_pos hw hr, mul_nonneg hs hr.le]

/-! ## §C. The corpus two-term insertion with one spectator lepton strand -/

/-- Single-strand quark charges in third-units (`3Q`) on the proton `(2,1)` space, basis
`uud, udu, duu`; the pair operators of `NucleonWeightSpaceTwoTerm` are in ninth-units
`(3Q) ⊗ (3Q)`, so `Q₁₂ = Q₁ Q₂` holds with no fraction. -/
def Q1p : Matrix (Fin 3) (Fin 3) R := !![2, 0, 0; 0, 2, 0; 0, 0, -1]
def Q2p : Matrix (Fin 3) (Fin 3) R := !![2, 0, 0; 0, -1, 0; 0, 0, 2]
def Q3p : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; 0, 2, 0; 0, 0, 2]
/-- Single-strand quark charges in third-units (`3Q`) on the neutron `(1,2)` space, basis
`udd, dud, ddu`. -/
def Q1n : Matrix (Fin 3) (Fin 3) R := !![2, 0, 0; 0, -1, 0; 0, 0, -1]
def Q2n : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; 0, 2, 0; 0, 0, -1]
def Q3n : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; 0, -1, 0; 0, 0, 2]

section consistency

theorem Q12p_eq_mul : (Q12p : Matrix (Fin 3) (Fin 3) R) = Q1p * Q2p := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q12p, Q1p, Q2p, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
theorem Q23p_eq_mul : (Q23p : Matrix (Fin 3) (Fin 3) R) = Q2p * Q3p := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q23p, Q2p, Q3p, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
theorem Q13p_eq_mul : (Q13p : Matrix (Fin 3) (Fin 3) R) = Q1p * Q3p := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q13p, Q1p, Q3p, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
theorem Q12n_eq_mul : (Q12n : Matrix (Fin 3) (Fin 3) R) = Q1n * Q2n := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q12n, Q1n, Q2n, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
theorem Q23n_eq_mul : (Q23n : Matrix (Fin 3) (Fin 3) R) = Q2n * Q3n := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q23n, Q2n, Q3n, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
theorem Q13n_eq_mul : (Q13n : Matrix (Fin 3) (Fin 3) R) = Q1n * Q3n := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Q13n, Q1n, Q3n, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

end consistency

/-- Covariant all-pairs insertion on `W_N ⊗ ℂ_ℓ`, lepton charge `cl` in third-units (the
electron is `cl = -3`); the whole insertion is in ninth-units. -/
def allPairs4 (Q12 Q23 Q13 Q1 Q2 Q3 : Matrix (Fin 3) (Fin 3) R) (cl : R) :
    Matrix (Fin 3) (Fin 3) R :=
  Q12 + Q23 + Q13 + cl • (Q1 + Q2 + Q3)

/-- Non-covariant adjacent insertion `Q₁₂ + Q₂₃ + Q₃₄` on `W_N ⊗ ℂ_ℓ` (comparison). -/
def adjacent4 (Q12 Q23 Q3 : Matrix (Fin 3) (Fin 3) R) (cl : R) : Matrix (Fin 3) (Fin 3) R :=
  Q12 + Q23 + cl • Q3

theorem allPairs4_nNu :
    allPairs4 Q12n Q23n Q13n Q1n Q2n Q3n (0 : R) = (-3 : R) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [allPairs4, Q12n, Q23n, Q13n] <;> norm_num

theorem allPairs4_pE :
    allPairs4 Q12p Q23p Q13p Q1p Q2p Q3p (-3 : R) = (-9 : R) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [allPairs4, Q12p, Q23p, Q13p, Q1p, Q2p, Q3p] <;> norm_num

/-- `[2]_q⁴ = (q² + 1)⁴ / q⁴`, as an identity of ring inverses. -/
private theorem qdim4_inv (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse ((q + Ring.inverse q) ^ 4) = q ^ 4 * Ring.inverse (q ^ 2 + 1) ^ 4 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [show q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q by linear_combination -q * e,
    mul_pow, Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow,
    show Ring.inverse (Ring.inverse q) = q from by obtain ⟨u, rfl⟩ := hq; simp]

/-- **Raw covariant split** with the spectator lepton (premises E1, E2). -/
theorem covariant_raw_split (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (Ring.inverse q * q) * trace (allPairs4 Q12n Q23n Q13n Q1n Q2n Q3n (0 : R) * borromeanV3B q) *
          Ring.inverse ((q + Ring.inverse q) ^ 4) -
        (q * Ring.inverse q) *
            trace (allPairs4 Q12p Q23p Q13p Q1p Q2p Q3p (-3 : R) * borromeanV3A q) *
          Ring.inverse ((q + Ring.inverse q) ^ 4) =
      -6 * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) *
        Ring.inverse (q ^ 2 * (q ^ 2 + 1) ^ 4) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [allPairs4_nNu, allPairs4_pE]
  simp only [Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]
  rw [trace_borromeanV3B q hq, trace_borromeanV3A q hq, qdim4_inv q hq hq2]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- Connected trace: the scalar part `tr X / 3` of the insertion removed. -/
noncomputable def connTrace (X V : Matrix (Fin 3) (Fin 3) R) : R :=
  trace (X * V) - trace X * Ring.inverse 3 * trace V

/-- **The connected subtraction removes every scalar insertion.** -/
theorem connTrace_smul_one (h3 : IsUnit (3 : R)) (c : R) (V : Matrix (Fin 3) (Fin 3) R) :
    connTrace (c • (1 : Matrix (Fin 3) (Fin 3) R)) V = 0 := by
  simp only [connTrace, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, Matrix.trace_one,
    Fintype.card_fin, smul_eq_mul]
  push_cast
  linear_combination (-c * V.trace) * Ring.mul_inverse_cancel _ h3

/-- **The connected covariant split vanishes** (with the spectator lepton). -/
theorem covariant_connected_split (q : R) (h3 : IsUnit (3 : R)) :
    (Ring.inverse q * q) * connTrace (allPairs4 Q12n Q23n Q13n Q1n Q2n Q3n (0 : R)) (borromeanV3B q) -
        (q * Ring.inverse q) *
          connTrace (allPairs4 Q12p Q23p Q13p Q1p Q2p Q3p (-3 : R)) (borromeanV3A q) =
      0 := by
  rw [allPairs4_nNu, allPairs4_pE, connTrace_smul_one h3, connTrace_smul_one h3]; ring

theorem trace_Q3p_borromeanV3 (q : R) (hq : IsUnit q) :
    trace (Q3p * borromeanV3A q) =
      (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 + 4 * q ^ 6 - 6 * q ^ 4 + 6 * q ^ 2 - 2) *
        Ring.inverse (q ^ 6) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [Q3p, borromeanV3A, borromeanVA, A₁, A₂Inv, Matrix.trace_fin_three]
  simp only [← Ring.inverse_pow]
  grind

/-- **Raw adjacent split** `Q₁₂ + Q₂₃ + Q₃₄` (non-covariant comparison). -/
theorem adjacent_raw_split (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (Ring.inverse q * q) * trace (adjacent4 Q12n Q23n Q3n (0 : R) * borromeanV3B q) *
          Ring.inverse ((q + Ring.inverse q) ^ 4) -
        (q * Ring.inverse q) * trace (adjacent4 Q12p Q23p Q3p (-3 : R) * borromeanV3A q) *
          Ring.inverse ((q + Ring.inverse q) ^ 4) =
      3 * (3 * q ^ 10 - 10 * q ^ 8 + 13 * q ^ 6 - 8 * q ^ 4 + 4 * q ^ 2 - 1) *
        Ring.inverse ((q ^ 2 + 1) ^ 4) := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [adjacent4, zero_smul, add_zero, Matrix.add_mul, Matrix.smul_mul, Matrix.trace_add,
    Matrix.trace_smul, smul_eq_mul]
  rw [← Matrix.trace_add, ← Matrix.add_mul, trace_QAdjn_borromeanV3 q hq,
    ← Matrix.trace_add, ← Matrix.add_mul, trace_QAdjp_borromeanV3 q hq,
    trace_Q3p_borromeanV3 q hq, qdim4_inv q hq hq2]
  simp only [← Ring.inverse_pow]
  grind

end QOU.QuarkState.PairwiseChargeEnergyBeta
