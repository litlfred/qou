import QOU.PreTranscription.T2FureyMonomialOperators
import QOU.PreTranscription.T2FureyDivisionAlgebras
import Mathlib.Tactic.FinCases

/-!
# `QOU.PreTranscription.T2FureyDivisionAlgebraBreaking` — Furey–Hughes, *Division algebraic symmetry breaking* (arXiv 2210.10126)

Ring-first formalisation of §2 (the cascade of complex structures) on `ℂ ⊗ ℍ ⊗ 𝕆 ≅ R^64`.

* `oct_table`, `quat_table`: the monomial tables used here are the multiplication tables of the
  records `Oct`, `Quat` of `T2FureyDivisionAlgebras` (checked over `ℤ`).
* **spin(10)** (eq. (6)): the 45 operators `G_ab` (`L_{e_i}L_{e_j}`, `L_{ε_m}L_{ε_n}`, `i L_{ε_n}L_{e_j}`)
  satisfy the `so(10)` relations `[G_ab, G_bc] = −2 G_ac`, `[G_ab, G_cd] = 0` (disjoint), `G_ab² = −1`
  (`so10_relations`), and are linearly independent over any `R` with `2` regular (`spin10_free`).
* **Cascade** (eqs. (7)–(11)), each step an exact commutant statement (`stage_adapted`):
  `PS_commutant` (`[X, L_{e₇}] = 0`: 45 → 21), `LR_commutant` (`[X, R_{e₇}] = 0`: 21 → 15),
  `SM_commutant` (`[X, L_{ε₃}] P_R = 0`: 15 → 13), `EM_commutant` (complex conjugation: 13 → 10).
* **Charges** (eqs. (10), (12)): `−i·12Y` and `−i·12Q` are integer combinations of five commuting
  involutions; on each of the 16 joint eigenprojectors (trace 64, i.e. rank 4) they act by the scalars
  listed in `Y_spectrum`, `Q_spectrum`: one chiral generation `Q_L, L, ū, d̄, ē, ν̄`, each with spin 2.

Hypothesis used throughout: `2` is a non-zero-divisor in the commutative ring `R`.
-/

namespace QOU.PreTranscription.T2FureyDivisionAlgebraBreaking

open QOU.PreTranscription.T2FureyMonomialOperators
open QOU.PreTranscription.T2FureyDivisionAlgebras
open Combo

/-! ## Monomial models of `ℂ`, `ℍ`, `𝕆` and of `ℂ ⊗ ℍ ⊗ 𝕆`

Bit labelling: the octonion `e_j` (Furey index `j`) is the basis vector with bit index `ob j`,
where `ob = [0,1,2,4,3,6,7,5]`; then `e_a e_b = ± e_{a ⊕ b}` (checked against the record table in
`oct_table`).  Quaternions: `ε_m ↦ m`.  In `ℂ ⊗ ℍ ⊗ 𝕆 ≅ R^64` the basis index is
`c + 2h + 8o` (bit 0: `ℂ`, bits 1–2: `ℍ`, bits 3–5: `𝕆`); an operator acting on one tensor factor is
lifted by `liftC`, `liftH`, `liftO` (tensor product with identities). -/

/-- Octonion sign table: bit `8a+b` set iff `e_a e_b = −e_{a⊕b}` (bit labels). -/
def octF : ℕ := 14725346459690379776
/-- Quaternion sign table: bit `4a+b` set iff `ε_a ε_b = −ε_{a⊕b}`. -/
def quatF : ℕ := 50848

def oL (a : Fin (2 ^ 3)) : Mono 3 := ⟨a, fun b => octF.testBit (8 * a.val + b.val)⟩
def oR (a : Fin (2 ^ 3)) : Mono 3 := ⟨a, fun b => octF.testBit (8 * b.val + a.val)⟩
def qL (a : Fin (2 ^ 2)) : Mono 2 := ⟨a, fun b => quatF.testBit (4 * a.val + b.val)⟩
def qR (a : Fin (2 ^ 2)) : Mono 2 := ⟨a, fun b => quatF.testBit (4 * b.val + a.val)⟩
/-- Multiplication by `i` on `ℂ`. -/
def cI : Mono 1 := ⟨1, fun b => b.val == 1⟩
/-- Complex conjugation on `ℂ` (an `R`-linear involution). -/
def cK : Mono 1 := ⟨0, fun b => b.val == 1⟩

def liftO (M : Mono 3) : Mono 6 :=
  ⟨⟨8 * M.mask.val, by have := M.mask.isLt; simp only [Nat.reducePow] at *; omega⟩,
    fun b => M.sgn ⟨b.val / 8, by have := b.isLt; simp only [Nat.reducePow] at *; omega⟩⟩
def liftH (M : Mono 2) : Mono 6 :=
  ⟨⟨2 * M.mask.val, by have := M.mask.isLt; simp only [Nat.reducePow] at *; omega⟩,
    fun b => M.sgn ⟨(b.val / 2) % 4, by simp only [Nat.reducePow]; omega⟩⟩
def liftC (M : Mono 1) : Mono 6 :=
  ⟨⟨M.mask.val, by have := M.mask.isLt; simp only [Nat.reducePow] at *; omega⟩,
    fun b => M.sgn ⟨b.val % 2, by simp only [Nat.reducePow]; omega⟩⟩

/-- Furey index → bit label. -/
def ob (j : Fin 8) : Fin (2 ^ 3) := ⟨[0, 1, 2, 4, 3, 6, 7, 5].getD j.val 0, by
  fin_cases j <;> decide⟩

/-- `L_{e_j}`, `R_{e_j}` (Furey index), `L_{ε_m}`, `R_{ε_m}`, `i` on `ℂ ⊗ ℍ ⊗ 𝕆`. -/
def LO (j : Fin 8) : Mono 6 := liftO (oL (ob j))
def RO (j : Fin 8) : Mono 6 := liftO (oR (ob j))
def LH (m : Fin 4) : Mono 6 := liftH (qL ⟨m.val, by omega⟩)
def RH (m : Fin 4) : Mono 6 := liftH (qR ⟨m.val, by omega⟩)
def II : Mono 6 := liftC cI
def KK : Mono 6 := liftC cK


/-! ## Literal monomials (each checked equal to its structural definition) -/

def lo1 : Mono 6 := ⟨8, fun b => (18374966859414961920 : ℕ).testBit b.val⟩
def ro1 : Mono 6 := ⟨8, fun b => (71777214294654720 : ℕ).testBit b.val⟩
def lo2 : Mono 6 := ⟨16, fun b => (72056494543077120 : ℕ).testBit b.val⟩
def ro2 : Mono 6 := ⟨16, fun b => (18374687579183185920 : ℕ).testBit b.val⟩
def lo3 : Mono 6 := ⟨32, fun b => (18374687574905061120 : ℕ).testBit b.val⟩
def ro3 : Mono 6 := ⟨32, fun b => (72057594021150720 : ℕ).testBit b.val⟩
def lo4 : Mono 6 := ⟨24, fun b => (281474976645120 : ℕ).testBit b.val⟩
def ro4 : Mono 6 := ⟨24, fun b => (18446462603011096320 : ℕ).testBit b.val⟩
def lo5 : Mono 6 := ⟨48, fun b => (71777218556133120 : ℕ).testBit b.val⟩
def ro5 : Mono 6 := ⟨48, fun b => (18446742974214635520 : ℕ).testBit b.val⟩
def lo6 : Mono 6 := ⟨56, fun b => (18446462603027742720 : ℕ).testBit b.val⟩
def ro6 : Mono 6 := ⟨56, fun b => (18374967950353432320 : ℕ).testBit b.val⟩
def lo7 : Mono 6 := ⟨40, fun b => (18446744069414584320 : ℕ).testBit b.val⟩
def ro7 : Mono 6 := ⟨40, fun b => (280379760049920 : ℕ).testBit b.val⟩
def lh1 : Mono 6 := ⟨2, fun b => (14757395258967641292 : ℕ).testBit b.val⟩
def rh1 : Mono 6 := ⟨2, fun b => (4340410370284600380 : ℕ).testBit b.val⟩
def lh2 : Mono 6 := ⟨4, fun b => (4340410370284600380 : ℕ).testBit b.val⟩
def rh2 : Mono 6 := ⟨4, fun b => (17361641481138401520 : ℕ).testBit b.val⟩
def lh3 : Mono 6 := ⟨6, fun b => (17361641481138401520 : ℕ).testBit b.val⟩
def rh3 : Mono 6 := ⟨6, fun b => (14757395258967641292 : ℕ).testBit b.val⟩
def ii : Mono 6 := ⟨1, fun b => (12297829382473034410 : ℕ).testBit b.val⟩
def kk : Mono 6 := ⟨0, fun b => (12297829382473034410 : ℕ).testBit b.val⟩
def g1_2 : Mono 6 := ⟨24, fun b => (18446462603027742720 : ℕ).testBit b.val⟩
def g1_3 : Mono 6 := ⟨40, fun b => (281474976645120 : ℕ).testBit b.val⟩
def g1_4 : Mono 6 := ⟨16, fun b => (72056498804490495 : ℕ).testBit b.val⟩
def g1_5 : Mono 6 := ⟨56, fun b => (18446744069414584320 : ℕ).testBit b.val⟩
def g1_6 : Mono 6 := ⟨48, fun b => (18374687579166474495 : ℕ).testBit b.val⟩
def g1_7 : Mono 6 := ⟨32, fun b => (18374966855153418495 : ℕ).testBit b.val⟩
def g1_8 : Mono 6 := ⟨11, fun b => (11053691001366813030 : ℕ).testBit b.val⟩
def g1_9 : Mono 6 := ⟨13, fun b => (7608384715226507670 : ℕ).testBit b.val⟩
def g1_10 : Mono 6 := ⟨15, fun b => (11915017572901889370 : ℕ).testBit b.val⟩
def g2_3 : Mono 6 := ⟨48, fun b => (18446744069414584320 : ℕ).testBit b.val⟩
def g2_4 : Mono 6 := ⟨8, fun b => (71777218556133120 : ℕ).testBit b.val⟩
def g2_5 : Mono 6 := ⟨32, fun b => (18446462598732906495 : ℕ).testBit b.val⟩
def g2_6 : Mono 6 := ⟨40, fun b => (18374966859414961920 : ℕ).testBit b.val⟩
def g2_7 : Mono 6 := ⟨56, fun b => (72056498804490495 : ℕ).testBit b.val⟩
def g2_8 : Mono 6 := ⟨19, fun b => (7393108928392436070 : ℕ).testBit b.val⟩
def g2_9 : Mono 6 := ⟨21, fun b => (10838310073733310870 : ℕ).testBit b.val⟩
def g2_10 : Mono 6 := ⟨23, fun b => (6531808642057217370 : ℕ).testBit b.val⟩
def g3_4 : Mono 6 := ⟨56, fun b => (18374966859414961920 : ℕ).testBit b.val⟩
def g3_5 : Mono 6 := ⟨16, fun b => (18446462603027742720 : ℕ).testBit b.val⟩
def g3_6 : Mono 6 := ⟨24, fun b => (18374966855153418495 : ℕ).testBit b.val⟩
def g3_7 : Mono 6 := ⟨8, fun b => (72056494543077120 : ℕ).testBit b.val⟩
def g3_8 : Mono 6 := ⟨35, fun b => (11053635144464832870 : ℕ).testBit b.val⟩
def g3_9 : Mono 6 := ⟨37, fun b => (7608434000728254870 : ℕ).testBit b.val⟩
def g3_10 : Mono 6 := ⟨39, fun b => (11914935430398977370 : ℕ).testBit b.val⟩
def g4_5 : Mono 6 := ⟨40, fun b => (72056494543077120 : ℕ).testBit b.val⟩
def g4_6 : Mono 6 := ⟨32, fun b => (18446744069414584320 : ℕ).testBit b.val⟩
def g4_7 : Mono 6 := ⟨48, fun b => (281470681808895 : ℕ).testBit b.val⟩
def g4_8 : Mono 6 := ⟨27, fun b => (7378753924479149670 : ℕ).testBit b.val⟩
def g4_9 : Mono 6 := ⟨29, fun b => (10850976253656798870 : ℕ).testBit b.val⟩
def g4_10 : Mono 6 := ⟨31, fun b => (6510698342184737370 : ℕ).testBit b.val⟩
def g5_6 : Mono 6 := ⟨8, fun b => (18374687574905061120 : ℕ).testBit b.val⟩
def g5_7 : Mono 6 := ⟨24, fun b => (18374966859414961920 : ℕ).testBit b.val⟩
def g5_8 : Mono 6 := ⟨51, fun b => (7393053073195047270 : ℕ).testBit b.val⟩
def g5_9 : Mono 6 := ⟨53, fun b => (10838359357731006870 : ℕ).testBit b.val⟩
def g5_10 : Mono 6 := ⟨55, fun b => (6531726502061057370 : ℕ).testBit b.val⟩
def g6_7 : Mono 6 := ⟨16, fun b => (281474976645120 : ℕ).testBit b.val⟩
def g6_8 : Mono 6 := ⟨59, fun b => (11067990150089369190 : ℕ).testBit b.val⟩
def g6_9 : Mono 6 := ⟨61, fun b => (7595767819294840470 : ℕ).testBit b.val⟩
def g6_10 : Mono 6 := ⟨63, fun b => (11936045732788001370 : ℕ).testBit b.val⟩
def g7_8 : Mono 6 := ⟨43, fun b => (11068046443366737510 : ℕ).testBit b.val⟩
def g7_9 : Mono 6 := ⟨45, fun b => (7595718148755986070 : ℕ).testBit b.val⟩
def g7_10 : Mono 6 := ⟨47, fun b => (11936128517019425370 : ℕ).testBit b.val⟩
def g8_9 : Mono 6 := ⟨6, fun b => (17361641481138401520 : ℕ).testBit b.val⟩
def g8_10 : Mono 6 := ⟨4, fun b => (14106333703424951235 : ℕ).testBit b.val⟩
def g9_10 : Mono 6 := ⟨2, fun b => (14757395258967641292 : ℕ).testBit b.val⟩
def il7h1 : Mono 6 := ⟨43, fun b => (11068046443366737510 : ℕ).testBit b.val⟩
def il7h2 : Mono 6 := ⟨45, fun b => (7595718148755986070 : ℕ).testBit b.val⟩
def il7h3 : Mono 6 := ⟨47, fun b => (11936128517019425370 : ℕ).testBit b.val⟩
def σ1 : Mono 6 := ⟨41, fun b => (12297735557480819370 : ℕ).testBit b.val⟩
def σ2 : Mono 6 := ⟨41, fun b => (6172840429334713770 : ℕ).testBit b.val⟩
def σ3 : Mono 6 := ⟨41, fun b => (12273810550958675370 : ℕ).testBit b.val⟩
def σ4 : Mono 6 := ⟨7, fun b => (6510615555426900570 : ℕ).testBit b.val⟩
def σ5 : Mono 6 := ⟨46, fun b => (1085102596360827120 : ℕ).testBit b.val⟩
def il7 : Mono 6 := ⟨41, fun b => (6148914692668172970 : ℕ).testBit b.val⟩
def l3il7 : Mono 6 := ⟨47, fun b => (11936128517019425370 : ℕ).testBit b.val⟩

set_option maxRecDepth 100000 in
/-- Every literal monomial is the stated product of the structural operators. -/
theorem lits_spec :
    lo1 = LO 1 ∧
    ro1 = RO 1 ∧
    lo2 = LO 2 ∧
    ro2 = RO 2 ∧
    lo3 = LO 3 ∧
    ro3 = RO 3 ∧
    lo4 = LO 4 ∧
    ro4 = RO 4 ∧
    lo5 = LO 5 ∧
    ro5 = RO 5 ∧
    lo6 = LO 6 ∧
    ro6 = RO 6 ∧
    lo7 = LO 7 ∧
    ro7 = RO 7 ∧
    lh1 = LH 1 ∧
    rh1 = RH 1 ∧
    lh2 = LH 2 ∧
    rh2 = RH 2 ∧
    lh3 = LH 3 ∧
    rh3 = RH 3 ∧
    ii = II ∧
    kk = KK ∧
    g1_2 = Mono.comp (LO 1) (LO 2) ∧
    g1_3 = Mono.comp (LO 1) (LO 3) ∧
    g1_4 = Mono.comp (LO 1) (LO 4) ∧
    g1_5 = Mono.comp (LO 1) (LO 5) ∧
    g1_6 = Mono.comp (LO 1) (LO 6) ∧
    g1_7 = Mono.comp (LO 1) (LO 7) ∧
    g1_8 = Mono.comp (Mono.comp II (LH 1)) (LO 1) ∧
    g1_9 = Mono.comp (Mono.comp II (LH 2)) (LO 1) ∧
    g1_10 = Mono.comp (Mono.comp II (LH 3)) (LO 1) ∧
    g2_3 = Mono.comp (LO 2) (LO 3) ∧
    g2_4 = Mono.comp (LO 2) (LO 4) ∧
    g2_5 = Mono.comp (LO 2) (LO 5) ∧
    g2_6 = Mono.comp (LO 2) (LO 6) ∧
    g2_7 = Mono.comp (LO 2) (LO 7) ∧
    g2_8 = Mono.comp (Mono.comp II (LH 1)) (LO 2) ∧
    g2_9 = Mono.comp (Mono.comp II (LH 2)) (LO 2) ∧
    g2_10 = Mono.comp (Mono.comp II (LH 3)) (LO 2) ∧
    g3_4 = Mono.comp (LO 3) (LO 4) ∧
    g3_5 = Mono.comp (LO 3) (LO 5) ∧
    g3_6 = Mono.comp (LO 3) (LO 6) ∧
    g3_7 = Mono.comp (LO 3) (LO 7) ∧
    g3_8 = Mono.comp (Mono.comp II (LH 1)) (LO 3) ∧
    g3_9 = Mono.comp (Mono.comp II (LH 2)) (LO 3) ∧
    g3_10 = Mono.comp (Mono.comp II (LH 3)) (LO 3) ∧
    g4_5 = Mono.comp (LO 4) (LO 5) ∧
    g4_6 = Mono.comp (LO 4) (LO 6) ∧
    g4_7 = Mono.comp (LO 4) (LO 7) ∧
    g4_8 = Mono.comp (Mono.comp II (LH 1)) (LO 4) ∧
    g4_9 = Mono.comp (Mono.comp II (LH 2)) (LO 4) ∧
    g4_10 = Mono.comp (Mono.comp II (LH 3)) (LO 4) ∧
    g5_6 = Mono.comp (LO 5) (LO 6) ∧
    g5_7 = Mono.comp (LO 5) (LO 7) ∧
    g5_8 = Mono.comp (Mono.comp II (LH 1)) (LO 5) ∧
    g5_9 = Mono.comp (Mono.comp II (LH 2)) (LO 5) ∧
    g5_10 = Mono.comp (Mono.comp II (LH 3)) (LO 5) ∧
    g6_7 = Mono.comp (LO 6) (LO 7) ∧
    g6_8 = Mono.comp (Mono.comp II (LH 1)) (LO 6) ∧
    g6_9 = Mono.comp (Mono.comp II (LH 2)) (LO 6) ∧
    g6_10 = Mono.comp (Mono.comp II (LH 3)) (LO 6) ∧
    g7_8 = Mono.comp (Mono.comp II (LH 1)) (LO 7) ∧
    g7_9 = Mono.comp (Mono.comp II (LH 2)) (LO 7) ∧
    g7_10 = Mono.comp (Mono.comp II (LH 3)) (LO 7) ∧
    g8_9 = Mono.comp (LH 1) (LH 2) ∧
    g8_10 = Mono.comp (LH 1) (LH 3) ∧
    g9_10 = Mono.comp (LH 2) (LH 3) ∧
    il7h1 = Mono.comp (Mono.comp II (LO 7)) (LH 1) ∧
    il7h2 = Mono.comp (Mono.comp II (LO 7)) (LH 2) ∧
    il7h3 = Mono.comp (Mono.comp II (LO 7)) (LH 3) ∧
    σ1 = Mono.comp II g1_3 ∧
    σ2 = Mono.comp II g2_6 ∧
    σ3 = Mono.comp II g4_5 ∧
    σ4 = Mono.comp II (LH 3) ∧
    σ5 = Mono.comp (LO 7) (LH 3) ∧
    il7 = Mono.comp II (LO 7) ∧
    l3il7 = Mono.comp (LH 3) il7 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-! ## The monomial tables are the record multiplication tables -/

/-- Octonion basis vector with bit label `b` (Furey index `[0,1,2,4,3,7,5,6][b]`). -/
def obit (b : Fin (2 ^ 3)) : Oct ℤ :=
  match b.val with
  | 0 => Oct.ofR 1 | 1 => Oct.e1 | 2 => Oct.e2 | 3 => Oct.e4
  | 4 => Oct.e3 | 5 => Oct.e7 | 6 => Oct.e5 | _ => Oct.e6

def qbit (b : Fin (2 ^ 2)) : Quat ℤ :=
  match b.val with
  | 0 => Quat.one | 1 => Quat.ε1 | 2 => Quat.ε2 | _ => Quat.ε3

/-- `e_a e_b = (−1)^{s_a(b)} e_{a⊕b}` and `e_b e_a = (−1)^{s'_a(b)} e_{a⊕b}` for the records. -/
theorem oct_table : ∀ a b : Fin (2 ^ 3),
    obit a * obit b = (if (oL a).sgn b then -obit (fx b a) else obit (fx b a)) ∧
    obit b * obit a = (if (oR a).sgn b then -obit (fx b a) else obit (fx b a)) := by
  decide +kernel

theorem quat_table : ∀ a b : Fin (2 ^ 2),
    qbit a * qbit b = (if (qL a).sgn b then -qbit (fx b a) else qbit (fx b a)) ∧
    qbit b * qbit a = (if (qR a).sgn b then -qbit (fx b a) else qbit (fx b a)) := by
  decide +kernel

/-- `ob` sends Furey's `e_j` to its bit label. -/
theorem ob_spec : ∀ j : Fin 8, obit (ob j) =
    [Oct.ofR 1, Oct.e1, Oct.e2, Oct.e3, Oct.e4, Oct.e5, Oct.e6, Oct.e7].getD j.val (Oct.ofR 1) := by
  decide +kernel


/-! ## spin(10) -/

/-- `gs a b = G_ab` for `1 ≤ a, b ≤ 10` (`a < b`), `−G_ba` for `a > b`.  Labels `1..7` are `e₁..e₇`,
`8, 9, 10` are `ε₁, ε₂, ε₃`; `G_ij = L_iL_j`, `G_{j,7+n} = i L_{ε_n} L_{e_j}`, `G_{7+m,7+n} = L_{ε_m}L_{ε_n}`. -/
def gs (a b : Fin 11) : Mono 6 := (([[Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one, Mono.one], [Mono.one, Mono.one, g1_2, g1_3, g1_4, g1_5, g1_6, g1_7, g1_8, g1_9, g1_10], [Mono.one, Mono.neg g1_2, Mono.one, g2_3, g2_4, g2_5, g2_6, g2_7, g2_8, g2_9, g2_10], [Mono.one, Mono.neg g1_3, Mono.neg g2_3, Mono.one, g3_4, g3_5, g3_6, g3_7, g3_8, g3_9, g3_10], [Mono.one, Mono.neg g1_4, Mono.neg g2_4, Mono.neg g3_4, Mono.one, g4_5, g4_6, g4_7, g4_8, g4_9, g4_10], [Mono.one, Mono.neg g1_5, Mono.neg g2_5, Mono.neg g3_5, Mono.neg g4_5, Mono.one, g5_6, g5_7, g5_8, g5_9, g5_10], [Mono.one, Mono.neg g1_6, Mono.neg g2_6, Mono.neg g3_6, Mono.neg g4_6, Mono.neg g5_6, Mono.one, g6_7, g6_8, g6_9, g6_10], [Mono.one, Mono.neg g1_7, Mono.neg g2_7, Mono.neg g3_7, Mono.neg g4_7, Mono.neg g5_7, Mono.neg g6_7, Mono.one, g7_8, g7_9, g7_10], [Mono.one, Mono.neg g1_8, Mono.neg g2_8, Mono.neg g3_8, Mono.neg g4_8, Mono.neg g5_8, Mono.neg g6_8, Mono.neg g7_8, Mono.one, g8_9, g8_10], [Mono.one, Mono.neg g1_9, Mono.neg g2_9, Mono.neg g3_9, Mono.neg g4_9, Mono.neg g5_9, Mono.neg g6_9, Mono.neg g7_9, Mono.neg g8_9, Mono.one, g9_10], [Mono.one, Mono.neg g1_10, Mono.neg g2_10, Mono.neg g3_10, Mono.neg g4_10, Mono.neg g5_10, Mono.neg g6_10, Mono.neg g7_10, Mono.neg g8_10, Mono.neg g9_10, Mono.one]] : List (List (Mono 6))).getD a.val []).getD b.val Mono.one

set_option maxRecDepth 100000 in
/-- **so(10) relations** for Furey–Hughes' spin(10) generators (2210.10126 eq. (6)). -/
theorem so10_relations :
    (∀ a b : Fin 11, 1 ≤ a.val → a < b → Mono.comp (gs a b) (gs a b) = Mono.neg Mono.one) ∧
    (∀ a b c : Fin 11, 1 ≤ a.val → 1 ≤ b.val → 1 ≤ c.val → a ≠ b → b ≠ c → a ≠ c →
      Mono.comp (gs a b) (gs b c) = Mono.neg (gs a c) ∧ Mono.comp (gs b c) (gs a b) = gs a c) := by
  constructor <;> decide +kernel

def disjB : Bool := (List.finRange 11).all fun a => (List.finRange 11).all fun b =>
  (List.finRange 11).all fun c => (List.finRange 11).all fun d =>
    if 1 ≤ a.val ∧ 1 ≤ c.val ∧ a < b ∧ c < d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d then
      decide (Mono.comp (gs a b) (gs c d) = Mono.comp (gs c d) (gs a b)) else true

set_option maxRecDepth 100000 in
theorem disjB_true : disjB = true := by decide +kernel

theorem so10_disjoint : ∀ a b c d : Fin 11, 1 ≤ a.val → 1 ≤ c.val → a < b → c < d → a ≠ c → a ≠ d →
    b ≠ c → b ≠ d → Mono.comp (gs a b) (gs c d) = Mono.comp (gs c d) (gs a b) := by
  intro a b c d h1 h2 h3 h4 h5 h6 h7 h8
  have h := disjB_true
  simp only [disjB, List.all_eq_true, List.mem_finRange, true_implies] at h
  have := h a b c d
  rw [if_pos ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩] at this
  exact of_decide_eq_true this


/-- The 45 generators as combinations, in lexicographic order of `(a, b)`. -/
def G45 (k : Fin 45) : Combo 6 := ([[(1, g1_2)], [(1, g1_3)], [(1, g1_4)], [(1, g1_5)], [(1, g1_6)], [(1, g1_7)], [(1, g1_8)], [(1, g1_9)], [(1, g1_10)], [(1, g2_3)], [(1, g2_4)], [(1, g2_5)], [(1, g2_6)], [(1, g2_7)], [(1, g2_8)], [(1, g2_9)], [(1, g2_10)], [(1, g3_4)], [(1, g3_5)], [(1, g3_6)], [(1, g3_7)], [(1, g3_8)], [(1, g3_9)], [(1, g3_10)], [(1, g4_5)], [(1, g4_6)], [(1, g4_7)], [(1, g4_8)], [(1, g4_9)], [(1, g4_10)], [(1, g5_6)], [(1, g5_7)], [(1, g5_8)], [(1, g5_9)], [(1, g5_10)], [(1, g6_7)], [(1, g6_8)], [(1, g6_9)], [(1, g6_10)], [(1, g7_8)], [(1, g7_9)], [(1, g7_10)], [(1, g8_9)], [(1, g8_10)], [(1, g9_10)]] : List (Combo 6)).getD k.val []

set_option maxRecDepth 100000 in
theorem G45_orth : orthB G45 (fun _ => 64) = true := by decide +kernel

/-- The spin(10) generators are linearly independent (`2` regular): a free module of rank 45. -/
theorem spin10_free {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0) (c : Fin 45 → R) :
    (∀ v d, ∑ k, c k * act (G45 k) v d = 0) ↔ ∀ k, c k = 0 :=
  diag_criterion G45 (fun _ => 64) (orth_of_B G45_orth)
    (fun _ => by have := pow_two_regular h2 6; norm_num at this ⊢; exact this) c


/-! ### Stage PS -/
def PS_A : Combo 6 := [(1, Mono.one)]
def PS_B : Combo 6 := [(1, lo7)]
def PS_C : Combo 6 := [(1, lo7)]
def PS_D : Combo 6 := [(1, Mono.one)]
def PS_N (i : Fin 21) : Combo 6 := ([[(1, g1_2)],
  [(1, g1_3)],
  [(1, g1_4)],
  [(1, g1_5)],
  [(1, g1_6)],
  [(1, g2_3)],
  [(1, g2_4)],
  [(1, g2_5)],
  [(1, g2_6)],
  [(1, g3_4)],
  [(1, g3_5)],
  [(1, g3_6)],
  [(1, g4_5)],
  [(1, g4_6)],
  [(1, g5_6)],
  [(1, g7_8)],
  [(1, g7_9)],
  [(1, g7_10)],
  [(1, g8_9)],
  [(1, g8_10)],
  [(1, g9_10)]] : List (Combo 6)).getD i.val []
def PS_Cf (j : Fin 24) : Combo 6 := ([[(1, g1_7)],
  [(1, g1_8)],
  [(1, g1_9)],
  [(1, g1_10)],
  [(1, g2_7)],
  [(1, g2_8)],
  [(1, g2_9)],
  [(1, g2_10)],
  [(1, g3_7)],
  [(1, g3_8)],
  [(1, g3_9)],
  [(1, g3_10)],
  [(1, g4_7)],
  [(1, g4_8)],
  [(1, g4_9)],
  [(1, g4_10)],
  [(1, g5_7)],
  [(1, g5_8)],
  [(1, g5_9)],
  [(1, g5_10)],
  [(1, g6_7)],
  [(1, g6_8)],
  [(1, g6_9)],
  [(1, g6_10)]] : List (Combo 6)).getD j.val []
def PS_exp (j : Fin 24) : ℕ := ([8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem PS_ker_B : (List.finRange 21).all (fun i =>
    isZeroB (sandwich PS_A PS_B PS_C PS_D (PS_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem PS_orth_B : orthB (fun j => sandwich PS_A PS_B PS_C PS_D (PS_Cf j))
    (fun j => 2 ^ PS_exp j) = true := by decide +kernel

/-- **Pati–Salam** (eq. (7)): inside spin(10), `[X, L_{e₇}] = 0` iff the 24 generators that anticommute with `L_{e₇}` have zero coefficient; the commutant is spanned by the 21 generators `G_ij` (`i,j ≤ 6`), `L_{ε_m}L_{ε_n}`, `iL_{ε_n}L_{e₇}`: `so(6) ⊕ so(4) ≅ su(4) ⊕ su(2) ⊕ su(2)`. -/
theorem PS_commutant {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 21 → R) (b : Fin 24 → R) :
    (∀ v d, act PS_A (fun e => opOf PS_N a (act PS_B v) e + opOf PS_Cf b (act PS_B v) e) d -
        act PS_C (fun e => opOf PS_N a (act PS_D v) e + opOf PS_Cf b (act PS_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted PS_A PS_B PS_C PS_D PS_N PS_Cf (fun j => 2 ^ PS_exp j) ?_
    (orth_of_B PS_orth_B) ?_ a b
  · intro i
    have h := PS_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (PS_exp j) x hx


/-! ### Stage LR -/
def LR_A : Combo 6 := [(1, Mono.one)]
def LR_B : Combo 6 := [(1, ro7)]
def LR_C : Combo 6 := [(1, ro7)]
def LR_D : Combo 6 := [(1, Mono.one)]
def LR_N (i : Fin 15) : Combo 6 := ([[(1, g1_3)],
  [(1, g2_6)],
  [(1, g4_5)],
  [(1, g1_6), (1, g2_3)],
  [(1, g3_4), (-1, g1_5)],
  [(1, g1_4), (1, g3_5)],
  [(1, g1_2), (1, g3_6)],
  [(1, g2_5), (1, g4_6)],
  [(1, g5_6), (-1, g2_4)],
  [(1, g7_8)],
  [(1, g7_9)],
  [(1, g7_10)],
  [(1, g8_9)],
  [(1, g8_10)],
  [(1, g9_10)]] : List (Combo 6)).getD i.val []
def LR_Cf (j : Fin 6) : Combo 6 := ([[(1, g1_6), (-1, g2_3)],
  [(1, g3_4), (1, g1_5)],
  [(1, g1_4), (-1, g3_5)],
  [(1, g1_2), (-1, g3_6)],
  [(1, g2_5), (-1, g4_6)],
  [(1, g5_6), (1, g2_4)]] : List (Combo 6)).getD j.val []
def LR_exp (j : Fin 6) : ℕ := ([9, 9, 9, 9, 9, 9] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem LR_ker_B : (List.finRange 15).all (fun i =>
    isZeroB (sandwich LR_A LR_B LR_C LR_D (LR_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem LR_orth_B : orthB (fun j => sandwich LR_A LR_B LR_C LR_D (LR_Cf j))
    (fun j => 2 ^ LR_exp j) = true := by decide +kernel

/-- **Left–right symmetric** (eq. (8)): inside Pati–Salam, written in the adapted basis `u(3) ⊕ so(4)` (`Nf`) plus the 6 combinations `G16−G23, G34+G15, G14−G35, G12−G36, G25−G46, G56+G24` (`Cf`), `[X, R_{e₇}] = 0` iff the `Cf`-coefficients vanish: `u(3) ⊕ su(2)_L ⊕ su(2)_R` (dimension 15). (Over `R ∋ ½` the adapted basis spans Pati–Salam: `2G16 = (G16+G23) + (G16−G23)`, etc.) -/
theorem LR_commutant {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 15 → R) (b : Fin 6 → R) :
    (∀ v d, act LR_A (fun e => opOf LR_N a (act LR_B v) e + opOf LR_Cf b (act LR_B v) e) d -
        act LR_C (fun e => opOf LR_N a (act LR_D v) e + opOf LR_Cf b (act LR_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted LR_A LR_B LR_C LR_D LR_N LR_Cf (fun j => 2 ^ LR_exp j) ?_
    (orth_of_B LR_orth_B) ?_ a b
  · intro i
    have h := LR_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (LR_exp j) x hx


/-! ### Stage SM -/
def SM_A : Combo 6 := [(1, Mono.one)]
def SM_B : Combo 6 := [(1, lh3), (-1, l3il7)]
def SM_C : Combo 6 := [(1, lh3)]
def SM_D : Combo 6 := [(1, Mono.one), (-1, il7)]
def SM_N (i : Fin 13) : Combo 6 := ([[(1, g1_3)],
  [(1, g2_6)],
  [(1, g4_5)],
  [(1, g1_6), (1, g2_3)],
  [(1, g3_4), (-1, g1_5)],
  [(1, g1_4), (1, g3_5)],
  [(1, g1_2), (1, g3_6)],
  [(1, g2_5), (1, g4_6)],
  [(1, g5_6), (-1, g2_4)],
  [(1, lh1), (1, il7h1)],
  [(1, lh2), (1, il7h2)],
  [(1, lh3), (1, il7h3)],
  [(1, lh3), (-1, il7h3)]] : List (Combo 6)).getD i.val []
def SM_Cf (j : Fin 2) : Combo 6 := ([[(1, lh1), (-1, il7h1)],
  [(1, lh2), (-1, il7h2)]] : List (Combo 6)).getD j.val []
def SM_exp (j : Fin 2) : ℕ := ([11, 11] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem SM_ker_B : (List.finRange 13).all (fun i =>
    isZeroB (sandwich SM_A SM_B SM_C SM_D (SM_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem SM_orth_B : orthB (fun j => sandwich SM_A SM_B SM_C SM_D (SM_Cf j))
    (fun j => 2 ^ SM_exp j) = true := by decide +kernel

/-- **Standard Model + B−L** (eq. (9)): inside LR, in the basis `u(3)`, `2P_L L_{ε_n}` (`n = 1,2,3`), `2P_R L_{ε₃}` (`Nf`) and `2P_R L_{ε₁}, 2P_R L_{ε₂}` (`Cf`), with `2P_{L,R} = 1 ± iL_{e₇}`: `[X, L_{ε₃}]·2P_R = 0` iff the `Cf`-coefficients vanish: `u(3) ⊕ su(2)_L ⊕ u(1)` (dimension 13). -/
theorem SM_commutant {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 13 → R) (b : Fin 2 → R) :
    (∀ v d, act SM_A (fun e => opOf SM_N a (act SM_B v) e + opOf SM_Cf b (act SM_B v) e) d -
        act SM_C (fun e => opOf SM_N a (act SM_D v) e + opOf SM_Cf b (act SM_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted SM_A SM_B SM_C SM_D SM_N SM_Cf (fun j => 2 ^ SM_exp j) ?_
    (orth_of_B SM_orth_B) ?_ a b
  · intro i
    have h := SM_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (SM_exp j) x hx


/-! ### Stage EM -/
def EM_A : Combo 6 := [(1, kk)]
def EM_B : Combo 6 := [(1, kk)]
def EM_C : Combo 6 := [(1, Mono.one)]
def EM_D : Combo 6 := [(1, Mono.one)]
def EM_N (i : Fin 10) : Combo 6 := ([[(1, g1_3)],
  [(1, g2_6)],
  [(1, g4_5)],
  [(1, g1_6), (1, g2_3)],
  [(1, g3_4), (-1, g1_5)],
  [(1, g1_4), (1, g3_5)],
  [(1, g1_2), (1, g3_6)],
  [(1, g2_5), (1, g4_6)],
  [(1, g5_6), (-1, g2_4)],
  [(1, lh3), (1, il7h3), (1, lh3), (-1, il7h3)]] : List (Combo 6)).getD i.val []
def EM_Cf (j : Fin 3) : Combo 6 := ([[(1, lh1), (1, il7h1)],
  [(1, lh2), (1, il7h2)],
  [(1, lh3), (1, il7h3), (-1, lh3), (1, il7h3)]] : List (Combo 6)).getD j.val []
def EM_exp (j : Fin 3) : ℕ := ([8, 8, 10] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem EM_ker_B : (List.finRange 10).all (fun i =>
    isZeroB (sandwich EM_A EM_B EM_C EM_D (EM_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem EM_orth_B : orthB (fun j => sandwich EM_A EM_B EM_C EM_D (EM_Cf j))
    (fun j => 2 ^ EM_exp j) = true := by decide +kernel

/-- **Post-Higgs** (eq. (11)): inside SM, in the basis `u(3)`, `2L_{ε₃}` (`Nf`) and `2P_L L_{ε₁}, 2P_L L_{ε₂}, 2(P_L − P_R)L_{ε₃}` (`Cf`), invariance under complex conjugation `K X K = X` holds iff the `Cf`-coefficients vanish: `u(3) ⊕ u(1)` (dimension 10). -/
theorem EM_commutant {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 10 → R) (b : Fin 3 → R) :
    (∀ v d, act EM_A (fun e => opOf EM_N a (act EM_B v) e + opOf EM_Cf b (act EM_B v) e) d -
        act EM_C (fun e => opOf EM_N a (act EM_D v) e + opOf EM_Cf b (act EM_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted EM_A EM_B EM_C EM_D EM_N EM_Cf (fun j => 2 ^ EM_exp j) ?_
    (orth_of_B EM_orth_B) ?_ a b
  · intro i
    have h := EM_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (EM_exp j) x hx


set_option maxRecDepth 100000 in
/-- The 21 generators kept at stage PS are linearly independent (`2` regular). -/
theorem PS_N_orth : orthB PS_N (fun i => 2 ^ (([6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6] : List ℕ).getD i.val 0)) = true := by
  decide +kernel


set_option maxRecDepth 100000 in
/-- The 15 generators kept at stage LR are linearly independent (`2` regular). -/
theorem LR_N_orth : orthB LR_N (fun i => 2 ^ (([6, 6, 6, 7, 7, 7, 7, 7, 7, 6, 6, 6, 6, 6, 6] : List ℕ).getD i.val 0)) = true := by
  decide +kernel


set_option maxRecDepth 100000 in
/-- The 13 generators kept at stage SM are linearly independent (`2` regular). -/
theorem SM_N_orth : orthB SM_N (fun i => 2 ^ (([6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7] : List ℕ).getD i.val 0)) = true := by
  decide +kernel


set_option maxRecDepth 100000 in
/-- The 10 generators kept at stage EM are linearly independent (`2` regular). -/
theorem EM_N_orth : orthB EM_N (fun i => 2 ^ (([6, 6, 6, 7, 7, 7, 7, 7, 7, 8] : List ℕ).getD i.val 0)) = true := by
  decide +kernel


/-! ## Hypercharge and electric charge: spectra -/

/-- `12Y = 2(L₁₃ + L₂₆ + L₄₅) − 3·2P_R L_{ε₃}` (eq. (10) with `r = 12`). -/
def Y12 : Combo 6 := [(2, g1_3), (2, g2_6), (2, g4_5), (-3, lh3), (3, il7h3)]
/-- `12Q = 2(L₁₃ + L₂₆ + L₄₅) − 6 L_{ε₃}` (eq. (12) with `r = 12`). -/
def Q12 : Combo 6 := [(2, g1_3), (2, g2_6), (2, g4_5), (-6, lh3)]

set_option maxRecDepth 100000 in
/-- Five commuting involutions: `σ₁ = iL₁L₃`, `σ₂ = iL₂L₆`, `σ₃ = iL₄L₅`, `σ₄ = iL_{ε₃}`, `σ₅ = L_{e₇}L_{ε₃}`,
with `σ₅ = −σ₁σ₂σ₃σ₄`. -/
theorem sigma_facts :
    (∀ s ∈ [σ1, σ2, σ3, σ4, σ5], Mono.comp s s = Mono.one) ∧
    (∀ s ∈ [σ1, σ2, σ3, σ4, σ5], ∀ t ∈ [σ1, σ2, σ3, σ4, σ5], Mono.comp s t = Mono.comp t s) ∧
    σ5 = Mono.neg (Mono.comp σ1 (Mono.comp σ2 (Mono.comp σ3 σ4))) := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

set_option maxRecDepth 100000 in
theorem Y_sigma : isZeroB (sub (comp [(-1, ii)] Y12) [(-2, σ1), (-2, σ2), (-2, σ3), (3, σ4), (3, σ5)]) = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem Q_sigma : isZeroB (sub (comp [(-1, ii)] Q12) [(-2, σ1), (-2, σ2), (-2, σ3), (6, σ4)]) = true := by decide +kernel

/-- The joint eigenprojector `Π(ε) = Π_{k≤4} (1 + ε_k σ_k)`. -/
def Pi4 (e1 e2 e3 e4 : ℤ) : Combo 6 := proj [(σ1, e1), (σ2, e2), (σ3, e3), (σ4, e4)]

theorem sig_eig {R : Type*} [CommRing R] (e1 e2 e3 e4 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (h4 : e4 * e4 = 1) (v : Fin (2 ^ 6) → R) :
    (∀ d, Mono.act σ1 (act (Pi4 e1 e2 e3 e4) v) d = (e1 : R) * act (Pi4 e1 e2 e3 e4) v d) ∧
    (∀ d, Mono.act σ2 (act (Pi4 e1 e2 e3 e4) v) d = (e2 : R) * act (Pi4 e1 e2 e3 e4) v d) ∧
    (∀ d, Mono.act σ3 (act (Pi4 e1 e2 e3 e4) v) d = (e3 : R) * act (Pi4 e1 e2 e3 e4) v d) ∧
    (∀ d, Mono.act σ4 (act (Pi4 e1 e2 e3 e4) v) d = (e4 : R) * act (Pi4 e1 e2 e3 e4) v d) ∧
    (∀ d, Mono.act σ5 (act (Pi4 e1 e2 e3 e4) v) d =
      -((e1 : R) * e2 * e3 * e4) * act (Pi4 e1 e2 e3 e4) v d) := by
  obtain ⟨hsq, hcomm, h5⟩ := sigma_facts
  have hc : ∀ s ∈ [σ1, σ2, σ3, σ4, σ5], ∀ p ∈ [(σ1, e1), (σ2, e2), (σ3, e3), (σ4, e4)],
      Mono.comp s p.1 = Mono.comp p.1 s := by
    intro s hs p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl <;> exact hcomm s hs _ (by simp)
  have E : ∀ (s : Mono 6) (e : ℤ), s ∈ [σ1, σ2, σ3, σ4, σ5] → e * e = 1 →
      (s, e) ∈ [(σ1, e1), (σ2, e2), (σ3, e3), (σ4, e4)] →
      ∀ d, Mono.act s (act (Pi4 e1 e2 e3 e4) v) d = (e : R) * act (Pi4 e1 e2 e3 e4) v d :=
    fun s e hs he hm d => act_proj_eigen s e he (hsq s hs) _ hm (hc s hs) v d
  have k1 := E σ1 e1 (by simp) h1 (by simp)
  have k2 := E σ2 e2 (by simp) h2 (by simp)
  have k3 := E σ3 e3 (by simp) h3 (by simp)
  have k4 := E σ4 e4 (by simp) h4 (by simp)
  refine ⟨k1, k2, k3, k4, ?_⟩
  intro d
  rw [h5, Mono.act_neg, Mono.act_comp, Mono.act_comp, Mono.act_comp]
  have f4 : Mono.act σ4 (act (Pi4 e1 e2 e3 e4) v) = fun x => (e4 : R) * act (Pi4 e1 e2 e3 e4) v x :=
    funext k4
  have f3 : Mono.act σ3 (fun x => (e4 : R) * act (Pi4 e1 e2 e3 e4) v x) =
      fun x => (e4 : R) * ((e3 : R) * act (Pi4 e1 e2 e3 e4) v x) := by
    funext x; rw [Mono.act_scale, k3]
  have f2 : Mono.act σ2 (fun x => (e4 : R) * ((e3 : R) * act (Pi4 e1 e2 e3 e4) v x)) =
      fun x => (e4 : R) * ((e3 : R) * ((e2 : R) * act (Pi4 e1 e2 e3 e4) v x)) := by
    funext x
    have : (fun x => (e4 : R) * ((e3 : R) * act (Pi4 e1 e2 e3 e4) v x)) =
        fun x => ((e4 : R) * e3) * act (Pi4 e1 e2 e3 e4) v x := by funext y; ring
    rw [this, Mono.act_scale, k2]; ring
  rw [f4, f3, f2]
  simp only [Pi.neg_apply]
  have : (fun x => (e4 : R) * ((e3 : R) * ((e2 : R) * act (Pi4 e1 e2 e3 e4) v x))) =
      fun x => ((e4 : R) * e3 * e2) * act (Pi4 e1 e2 e3 e4) v x := by funext y; ring
  rw [this, Mono.act_scale, k1]; ring

/-- **Hypercharge spectrum.**  On the joint eigenprojector `Π(ε)`, `−i·12Y` acts by
`λ_Y(ε) = −2(ε₁+ε₂+ε₃) + 3ε₄ − 3ε₁ε₂ε₃ε₄`. -/
theorem Y_eigen {R : Type*} [CommRing R] (e1 e2 e3 e4 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (h4 : e4 * e4 = 1) (v : Fin (2 ^ 6) → R) (d : Fin (2 ^ 6)) :
    act (comp [(-1, ii)] Y12) (act (Pi4 e1 e2 e3 e4) v) d =
      ((-2 * (e1 + e2 + e3) + 3 * e4 - 3 * e1 * e2 * e3 * e4 : ℤ) : R) * act (Pi4 e1 e2 e3 e4) v d := by
  obtain ⟨k1, k2, k3, k4, k5⟩ := sig_eig e1 e2 e3 e4 h1 h2 h3 h4 v
  rw [act_eq_of_isZero_sub (isZero_of_B Y_sigma)]
  simp only [act_cons, act_nil, k1 d, k2 d, k3 d, k4 d, k5 d]
  push_cast; ring

theorem Q_eigen {R : Type*} [CommRing R] (e1 e2 e3 e4 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (h4 : e4 * e4 = 1) (v : Fin (2 ^ 6) → R) (d : Fin (2 ^ 6)) :
    act (comp [(-1, ii)] Q12) (act (Pi4 e1 e2 e3 e4) v) d =
      ((-2 * (e1 + e2 + e3) + 6 * e4 : ℤ) : R) * act (Pi4 e1 e2 e3 e4) v d := by
  obtain ⟨k1, k2, k3, k4, -⟩ := sig_eig e1 e2 e3 e4 h1 h2 h3 h4 v
  rw [act_eq_of_isZero_sub (isZero_of_B Q_sigma)]
  simp only [act_cons, act_nil, k1 d, k2 d, k3 d, k4 d]
  push_cast; ring

/-- The 16 sign patterns. -/
def signs4 : List (ℤ × ℤ × ℤ × ℤ) := [(1, 1, 1, 1), (1, 1, 1, -1), (1, 1, -1, 1), (1, 1, -1, -1), (1, -1, 1, 1), (1, -1, 1, -1), (1, -1, -1, 1), (1, -1, -1, -1), (-1, 1, 1, 1), (-1, 1, 1, -1), (-1, 1, -1, 1), (-1, 1, -1, -1), (-1, -1, 1, 1), (-1, -1, 1, -1), (-1, -1, -1, 1), (-1, -1, -1, -1)]

set_option maxRecDepth 100000 in
/-- Each `Π(ε)` has trace `64 = 16·4`; with `Π(ε)² = 16 Π(ε)` (`act_proj_on_eigen`) it is 16 times
a rank-4 projector: each joint eigenspace has real dimension 4. -/
theorem Pi4_trace : signs4.all (fun e => trB (Pi4 e.1 e.2.1 e.2.2.1 e.2.2.2) == 64) = true := by
  decide +kernel

/-- **Spectra** (in units of `1/12`): `12Y ∈ {−8,−6,0,2,4,12}` with pattern counts `3,2,1,6,3,1`
(real multiplicities ×4: `ū: −2/3`, `L: −1/2`, `ν̄: 0`, `Q_L: 1/6`, `d̄: 1/3`, `ē: 1`), and
`12Q ∈ {−12,−8,−4,0,4,8,12}` with counts `1,3,3,2,3,3,1`. -/
theorem Y_spectrum : signs4.map (fun e => -2 * (e.1 + e.2.1 + e.2.2.1) + 3 * e.2.2.2
    - 3 * e.1 * e.2.1 * e.2.2.1 * e.2.2.2) = [-6, -6, 4, -8, 4, -8, 2, 2, 4, -8, 2, 2, 2, 2, 12, 0] := by decide
theorem Q_spectrum : signs4.map (fun e => -2 * (e.1 + e.2.1 + e.2.2.1) + 6 * e.2.2.2) = [0, -12, 4, -8, 4, -8, 8, -4, 4, -8, 8, -4, 8, -4, 12, 0] := by
  decide

/-- Grade involution (2210 §2.3): conjugation by `L_{e₇}` negates `L_{e_j}`, `j ≤ 6`, so commuting
with `L_{e₇}` is invariance under `L_{e_j} ↦ −L_{e_j}`; `L_{e₇}² = R_{e₇}² = L_{ε₃}² = R_{ε₃}² = i² = −1`. -/
theorem complex_structures :
    (∀ j ∈ [lo1, lo2, lo3, lo4, lo5, lo6], Mono.comp lo7 j = Mono.neg (Mono.comp j lo7)) ∧
    (∀ s ∈ [lo7, ro7, lh3, rh3, ii], Mono.comp s s = Mono.neg Mono.one) := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

end QOU.PreTranscription.T2FureyDivisionAlgebraBreaking
