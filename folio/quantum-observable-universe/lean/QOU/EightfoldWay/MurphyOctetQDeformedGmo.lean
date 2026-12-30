import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# q-deformed Gell-Mann–Okubo and the `Λ`–`Σ⁰` order of the weighted Murphy operator (Stage `T2` `[CommRing R]`)

Bean `qou-s9zb` (stability epic `qou-5vkl`), uplifted to Stage `T2` pre-fibre `[CommRing R]`
(`0 Matrix`, `0 [Field]`, `0 field_simp`, `0 Module`, `0 ℝ`, `0 sorry`).

## Setting

Jimbo braiding on three strands (`u < d < s`), cleared of denominators across **every**
commutative ring `R` via the polynomial common normalizer
`murphyCommonDenom q = 2 q⁴ (q² + 1) (q⁴ + q² + 1)` (`= 12` at `q = 1`, strictly positive for all
`q > 1` in every strictly ordered commutative ring):
* `blk6S1Cleared q` (`= q · σ₁`) and `blk6S2Cleared q` (`= q · σ₂`) on the 6-state `uds` block
  (`uds, usd, dus, dsu, sud, sdu`), bridged directly to the 27-state 3-strand cleared Jimbo
  operators `sigma1ThreeCleared` and `sigma2ThreeCleared` (`sigma1_block6`, `sigma2_block6`);
* `octetProj6Cleared` (clearing `q⁴ + q² + 1`), `isoSinglet6Cleared` and `isoTriplet6Cleared`
  (clearing `q² + 1`), with quasi-idempotency and braiding commutation proved over `[CommRing R]`;
* `block3S1Cleared` and `block3S2Cleared` on the 3-state `{a, a, b}` blocks (`N = uud`,
  `Σ⁺ = uus`, `Ξ⁰ = uss`);
* Both forward (`χ = true`, `σ`) and reversed (`χ = false`, `σ⁻¹`) Jucys–Murphy time orientations
  (owner ruling 2026-12-04, *"Record both, adopt neither"*).

## Main `[CommRing R]` & Ordered-Ring Results (`w_u = w_d = a`, `w_s = a + δ`)

* `xi_minus_n`:
  `massXi q a (a + δ) - massN q a a = q⁴ (q² + 1)(q⁴ + q² + 1) · δ (q² + 3)`
  (`= D(q) · δ (q² + 3) / 2`).
* `gmo_isospin_symmetric`:
  `2 (massN q a a + massXi q a (a + δ)) - 3 massLambda q a a (a + δ) - massSigmaPlus q a (a + δ)`
  `= q⁴ (q² + 1) · δ (q² - 1)² (2 q² + 3)` (`= D(q) · δ (q² - 1)² (2 q² + 3) / (2 (q⁴ + q² + 1))`).
* `sigma0_minus_lambda`:
  `massSigma0 q a a (a + δ) - massLambda q a a (a + δ) = -3 q⁴ (q² + 1) · δ (q⁴ - 1)`.
* `gmo_at_one`: at `q = 1`, for arbitrary `(w_u, w_d, w_s)`, the cleared GMO combination equals
  `12 (w_u - w_d)` (`= D(1) · (w_u - w_d)`).
* `lambda_above_sigma0`, `signs_of_orientation`, `gmo_sign_iff_lambda_above_sigma0`: proved over
  any strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
  (`0 [Field]`): for `1 < q` and `0 < δ`, `Ξ > N` in both orientations, and
  `0 < gmoχ χ q a δ ↔ χ = true ↔ massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ)`.
-/

namespace QOU.EightfoldWay.MurphyOctetQDeformedGmo

/-! ## Stage-`T2` Unrolled `3 × 3`, `3 × 6`, `6 × 3`, and `6 × 6` Endomorphism Combinators -/

section EndCombinators

variable {R : Type*} [CommRing R]

/-- `n × m` table carrier as a function `Fin n → Fin m → R` (`Stage T2`, `0 Matrix`). -/
abbrev Tab (n m : ℕ) (R : Type*) := Fin n → Fin m → R

def id6 : Tab 6 6 R := fun i j => if i = j then 1 else 0
def id3 : Tab 3 3 R := fun i j => if i = j then 1 else 0

def addTab {n m : ℕ} (A B : Tab n m R) : Tab n m R := fun i j => A i j + B i j
def subTab {n m : ℕ} (A B : Tab n m R) : Tab n m R := fun i j => A i j - B i j
def smulTab {n m : ℕ} (c : R) (A : Tab n m R) : Tab n m R := fun i j => c * A i j

def diag6 (d0 d1 d2 d3 d4 d5 : R) : Tab 6 6 R := fun i j =>
  if i = j then
    match i.val with
    | 0 => d0 | 1 => d1 | 2 => d2 | 3 => d3 | 4 => d4 | _ => d5
  else 0

def diag3 (d0 d1 d2 : R) : Tab 3 3 R := fun i j =>
  if i = j then
    match i.val with
    | 0 => d0 | 1 => d1 | _ => d2
  else 0

/-- Unrolled `6 × 6` multiplication (avoids `Finset.sum` overhead so `dsimp + ring` closes in ms). -/
def mul6 (A B : Tab 6 6 R) : Tab 6 6 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j +
    A i 3 * B 3 j + A i 4 * B 4 j + A i 5 * B 5 j

/-- Unrolled `(6 × 3) * (3 × 6)` multiplication. -/
def mul636 (A : Tab 6 3 R) (B : Tab 3 6 R) : Tab 6 6 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

/-- Unrolled `3 × 3` multiplication. -/
def mul3 (A B : Tab 3 3 R) : Tab 3 3 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

/-- Unrolled `6 × 6` trace. -/
def trace6 (A : Tab 6 6 R) : R :=
  A 0 0 + A 1 1 + A 2 2 + A 3 3 + A 4 4 + A 5 5

/-- Unrolled `3 × 3` trace. -/
def trace3 (A : Tab 3 3 R) : R :=
  A 0 0 + A 1 1 + A 2 2

/-- Helper constructing a `6 × 6` table from nested rows of 6 entries. -/
def mk6 (r0 r1 r2 r3 r4 r5 : R × R × R × R × R × R) : Tab 6 6 R := fun i j =>
  let row := match i.val with
    | 0 => r0 | 1 => r1 | 2 => r2 | 3 => r3 | 4 => r4 | _ => r5
  match j.val with
  | 0 => row.1 | 1 => row.2.1 | 2 => row.2.2.1
  | 3 => row.2.2.2.1 | 4 => row.2.2.2.2.1 | _ => row.2.2.2.2.2

/-- Helper constructing a `3 × 3` table from 3 triples. -/
def mk3 (r0 r1 r2 : R × R × R) : Tab 3 3 R := fun i j =>
  let row := match i.val with | 0 => r0 | 1 => r1 | _ => r2
  match j.val with | 0 => row.1 | 1 => row.2.1 | _ => row.2.2

end EndCombinators

/-! ## The `uds` 6-state block (cleared over `[CommRing R]`) -/

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Common positive polynomial normalizer `D(q) = 2 q⁴ (q² + 1) (q⁴ + q² + 1)` (`= 12` at `q = 1`). -/
def murphyCommonDenom (q : R) : R :=
  2 * q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- `q · σ₁` on the `uds` weight block (`uds, usd, dus, dsu, sud, sdu`), pure polynomial in `q`. -/
def blk6S1 (q : R) : Tab 6 6 R :=
  mk6 (0, 0, q, 0, 0, 0)
      (0, 0, 0, 0, q, 0)
      (q, 0, q ^ 2 - 1, 0, 0, 0)
      (0, 0, 0, 0, 0, q)
      (0, q, 0, 0, q ^ 2 - 1, 0)
      (0, 0, 0, q, 0, q ^ 2 - 1)

/-- `q · σ₂` on the `uds` weight block, pure polynomial in `q`. -/
def blk6S2 (q : R) : Tab 6 6 R :=
  mk6 (0, q, 0, 0, 0, 0)
      (q, q ^ 2 - 1, 0, 0, 0, 0)
      (0, 0, 0, q, 0, 0)
      (0, 0, q, q ^ 2 - 1, 0, 0)
      (0, 0, 0, 0, 0, q)
      (0, 0, 0, 0, q, q ^ 2 - 1)

/-- Isospin raising operator `Δ(E) : uds → uus` (`3 × 6`). -/
def isoE (q : R) : Tab 3 6 R := fun i j =>
  match i.val, j.val with
  | 0, 0 => 1 | 0, 2 => q
  | 1, 1 => 1 | 1, 3 => q
  | 2, 4 => 1 | 2, 5 => q
  | _, _ => 0

/-- Cleared (`q ×`) isospin lowering operator `q · Δ(F) : uus → uds` (`6 × 3`). -/
def isoF (q : R) : Tab 6 3 R := fun i j =>
  match i.val, j.val with
  | 0, 0 => 1 | 1, 1 => 1
  | 2, 0 => q | 3, 1 => q
  | 4, 2 => 1 | 5, 2 => q
  | _, _ => 0

/-- Normalizer `Σ_w q^{2ℓ(w)} = (q² + 1)(q⁴ + q² + 1)`. -/
def heckeNorm (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- Symmetrizer Hecke sum `Σ_w q^{ℓ(w)} T_w` on `uds` (already polynomial in `q`). -/
def heckeSym6 (q : R) : Tab 6 6 R :=
  let s1 := blk6S1 q
  let s2 := blk6S2 q
  let s12 := mul6 s1 s2
  let s21 := mul6 s2 s1
  let s121 := mul6 s12 s1
  addTab (addTab (addTab id6 (addTab s1 s2)) (addTab s12 s21)) s121

/-- Cleared (`q⁶ ×`) antisymmetrizer Hecke sum `q⁶ · Σ_w (-q⁻¹)^{ℓ(w)} T_w` on `uds`. -/
def heckeAnti6 (q : R) : Tab 6 6 R :=
  let s1 := blk6S1 q
  let s2 := blk6S2 q
  let s12 := mul6 s1 s2
  let s21 := mul6 s2 s1
  let s121 := mul6 s12 s1
  subTab
    (addTab (smulTab (q ^ 6) id6) (smulTab (q ^ 2) (addTab s12 s21)))
    (addTab (smulTab (q ^ 4) (addTab s1 s2)) s121)

/-- Full `heckeNorm(q)`-cleared octet projector `heckeNorm(q) · I - heckeSym6 - heckeAnti6`. -/
def octetProj6Full (q : R) : Tab 6 6 R :=
  subTab (subTab (smulTab (heckeNorm q) id6) (heckeSym6 q)) (heckeAnti6 q)

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `uds` (`(q² + 1) · octetProj6 = octetProj6Full`). -/
def octetProj6 (q : R) : Tab 6 6 R :=
  mk6 (2 * q ^ 2, q ^ 3 - q, q ^ 3 - q, -q ^ 2, -q ^ 2, 0)
      (q ^ 3 - q, q ^ 4 + 1, -q ^ 2, 0, 0, -q ^ 2)
      (q ^ 3 - q, -q ^ 2, q ^ 4 + 1, 0, 0, -q ^ 2)
      (-q ^ 2, 0, 0, q ^ 4 + 1, -q ^ 2, -q ^ 3 + q)
      (-q ^ 2, 0, 0, -q ^ 2, q ^ 4 + 1, -q ^ 3 + q)
      (0, -q ^ 2, -q ^ 2, -q ^ 3 + q, -q ^ 3 + q, 2 * q ^ 2)

/-- Cleared (`q ×`) `FE = (q · Δ(F)) Δ(E)` on `uds`. -/
def FE6 (q : R) : Tab 6 6 R := mul636 (isoF q) (isoE q)

/-- Cleared (`(q² + 1) ×`) isospin `I = 0` projector `(q² + 1) · I - q · FE` on `uds`. -/
def isoSinglet6 (q : R) : Tab 6 6 R := subTab (smulTab (q ^ 2 + 1) id6) (FE6 q)

/-- Cleared (`(q² + 1) ×`) isospin `I = 1` projector `q · FE` on `uds`. -/
def isoTriplet6 (q : R) : Tab 6 6 R := FE6 q

/-- Cleared (`q⁴ ×`) forward weighted Murphy operator on `uds`. -/
def murphy6 (q wu wd ws : R) : Tab 6 6 R :=
  let s1 := blk6S1 q
  let s2 := blk6S2 q
  let s11 := mul6 s1 s1
  let l3 := mul6 (mul6 s2 s11) s2
  addTab
    (addTab (smulTab (q ^ 4) (diag6 wu wu wd wd ws ws))
      (smulTab (q ^ 2) (mul6 (diag6 wd ws wu ws wu wd) s11)))
    (mul6 (diag6 ws wd ws wu wd wu) l3)

/-! ### Projector factorization, quasi-idempotency, and braiding commutation (`[CommRing R]`) -/

private lemma blk6S12_eq (q : R) :
    mul6 (blk6S1 q) (blk6S2 q) =
      mk6 (0, 0, 0, q ^ 2, 0, 0)
          (0, 0, 0, 0, 0, q ^ 2)
          (0, q ^ 2, 0, q ^ 3 - q, 0, 0)
          (0, 0, 0, 0, q ^ 2, q ^ 3 - q)
          (q ^ 2, q ^ 3 - q, 0, 0, 0, q ^ 3 - q)
          (0, 0, q ^ 2, q ^ 3 - q, q ^ 3 - q, q ^ 4 - 2 * q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S1, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6S21_eq (q : R) :
    mul6 (blk6S2 q) (blk6S1 q) =
      mk6 (0, 0, 0, 0, q ^ 2, 0)
          (0, 0, q ^ 2, 0, q ^ 3 - q, 0)
          (0, 0, 0, 0, 0, q ^ 2)
          (q ^ 2, 0, q ^ 3 - q, 0, 0, q ^ 3 - q)
          (0, 0, 0, q ^ 2, 0, q ^ 3 - q)
          (0, q ^ 2, 0, q ^ 3 - q, q ^ 3 - q, q ^ 4 - 2 * q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S1, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6S121_eq (q : R) :
    mul6 (mul6 (blk6S1 q) (blk6S2 q)) (blk6S1 q) =
      mk6 (0, 0, 0, 0, 0, q ^ 3)
          (0, 0, 0, q ^ 3, 0, q ^ 4 - q ^ 2)
          (0, 0, 0, 0, q ^ 3, q ^ 4 - q ^ 2)
          (0, q ^ 3, 0, q ^ 4 - q ^ 2, q ^ 4 - q ^ 2, q ^ 5 - 2 * q ^ 3 + q)
          (0, 0, q ^ 3, q ^ 4 - q ^ 2, q ^ 4 - q ^ 2, q ^ 5 - 2 * q ^ 3 + q)
          (q ^ 3, q ^ 4 - q ^ 2, q ^ 4 - q ^ 2, q ^ 5 - 2 * q ^ 3 + q,
            q ^ 5 - 2 * q ^ 3 + q, q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1) := by
  rw [blk6S12_eq]
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S1, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem octetProj6_mul_q2_add_one_eq_full (q : R) :
    smulTab (q ^ 2 + 1) (octetProj6 q) = octetProj6Full q := by
  unfold octetProj6Full heckeSym6 heckeAnti6
  dsimp only []
  rw [blk6S121_eq, blk6S12_eq, blk6S21_eq]
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [smulTab, octetProj6, heckeNorm, blk6S1, blk6S2, mk6, id6, addTab, subTab, Fin.coe_ofNat_eq_mod]) <;>
    ring

theorem octetProj6_idem (q : R) :
    mul6 (octetProj6 q) (octetProj6 q) = smulTab (q ^ 4 + q ^ 2 + 1) (octetProj6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, smulTab, octetProj6, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem octetProj6_comm_s1 (q : R) :
    mul6 (octetProj6 q) (blk6S1 q) = mul6 (blk6S1 q) (octetProj6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, octetProj6, blk6S1, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem octetProj6_comm_s2 (q : R) :
    mul6 (octetProj6 q) (blk6S2 q) = mul6 (blk6S2 q) (octetProj6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, octetProj6, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

-- Lean 4.35 port: `simp` replaces `dsimp` for `Fin`-literal matches and needs more time.
set_option maxHeartbeats 1000000 in
theorem isoSinglet6_idem (q : R) :
    mul6 (isoSinglet6 q) (isoSinglet6 q) = smulTab (q ^ 2 + 1) (isoSinglet6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, smulTab, isoSinglet6, subTab, id6, FE6, mul636, isoF, isoE, Fin.coe_ofNat_eq_mod]) <;> ring

-- Lean 4.35 port: `simp` replaces `dsimp` for `Fin`-literal matches and needs more time.
set_option maxHeartbeats 1000000 in
theorem FE_comm_s1 (q : R) :
    mul6 (FE6 q) (blk6S1 q) = mul6 (blk6S1 q) (FE6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, FE6, mul636, isoF, isoE, blk6S1, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

-- Lean 4.35 port: `simp` replaces `dsimp` for `Fin`-literal matches and needs more time.
set_option maxHeartbeats 1000000 in
theorem FE_comm_s2 (q : R) :
    mul6 (FE6 q) (blk6S2 q) = mul6 (blk6S2 q) (FE6 q) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, FE6, mul636, isoF, isoE, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem tr_lambdaProj (q : R) :
    trace6 (mul6 (octetProj6 q) (isoSinglet6 q)) = 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) := by
  (try simp [trace6, mul6, octetProj6, mk6, isoSinglet6, subTab, smulTab, id6, FE6, mul636, isoF, isoE, Fin.coe_ofNat_eq_mod])
  ring

theorem tr_sigma0Proj (q : R) :
    trace6 (mul6 (octetProj6 q) (isoTriplet6 q)) = 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) := by
  (try simp [trace6, mul6, octetProj6, mk6, isoTriplet6, FE6, mul636, isoF, isoE, Fin.coe_ofNat_eq_mod])
  ring

/-- Cleared (`D(q) ×`) `Λ` mass on `uds`. -/
def massLambda (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6 q) (isoSinglet6 q)) (murphy6 q wu wd ws))

/-- Cleared (`D(q) ×`) `Σ⁰` mass on `uds`. -/
def massSigma0 (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6 q) (isoTriplet6 q)) (murphy6 q wu wd ws))

private lemma blk6S11_eq (q : R) :
    mul6 (blk6S1 q) (blk6S1 q) =
      mk6 (q ^ 2, 0, q ^ 3 - q, 0, 0, 0)
          (0, q ^ 2, 0, 0, q ^ 3 - q, 0)
          (q ^ 3 - q, 0, q ^ 4 - q ^ 2 + 1, 0, 0, 0)
          (0, 0, 0, q ^ 2, 0, q ^ 3 - q)
          (0, q ^ 3 - q, 0, 0, q ^ 4 - q ^ 2 + 1, 0)
          (0, 0, 0, q ^ 3 - q, 0, q ^ 4 - q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S1, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6S2S11_eq (q : R) :
    mul6 (blk6S2 q) (mul6 (blk6S1 q) (blk6S1 q)) =
      mk6 (0, q ^ 3, 0, 0, q ^ 4 - q ^ 2, 0)
          (q ^ 3, q ^ 4 - q ^ 2, q ^ 4 - q ^ 2, 0, q ^ 5 - 2 * q ^ 3 + q, 0)
          (0, 0, 0, q ^ 3, 0, q ^ 4 - q ^ 2)
          (q ^ 4 - q ^ 2, 0, q ^ 5 - q ^ 3 + q, q ^ 4 - q ^ 2, 0, q ^ 5 - 2 * q ^ 3 + q)
          (0, 0, 0, q ^ 4 - q ^ 2, 0, q ^ 5 - q ^ 3 + q)
          (0, q ^ 4 - q ^ 2, 0, q ^ 5 - 2 * q ^ 3 + q, q ^ 5 - q ^ 3 + q,
            q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1) := by
  rw [blk6S11_eq]
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6L3_eq (q : R) :
    mul6 (mul6 (blk6S2 q) (mul6 (blk6S1 q) (blk6S1 q))) (blk6S2 q) =
      mk6 (q ^ 4, q ^ 5 - q ^ 3, 0, 0, 0, q ^ 5 - q ^ 3)
          (q ^ 5 - q ^ 3, q ^ 6 - q ^ 4 + q ^ 2, 0, q ^ 5 - q ^ 3, 0, q ^ 6 - 2 * q ^ 4 + q ^ 2)
          (0, 0, q ^ 4, q ^ 5 - q ^ 3, q ^ 5 - q ^ 3, q ^ 6 - 2 * q ^ 4 + q ^ 2)
          (0, q ^ 5 - q ^ 3, q ^ 5 - q ^ 3, 2 * q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2,
            q ^ 6 - 2 * q ^ 4 + q ^ 2, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q)
          (0, 0, q ^ 5 - q ^ 3, q ^ 6 - 2 * q ^ 4 + q ^ 2, q ^ 6 - q ^ 4 + q ^ 2,
            q ^ 7 - 2 * q ^ 5 + 2 * q ^ 3 - q)
          (q ^ 5 - q ^ 3, q ^ 6 - 2 * q ^ 4 + q ^ 2, q ^ 6 - 2 * q ^ 4 + q ^ 2,
            q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, q ^ 7 - 2 * q ^ 5 + 2 * q ^ 3 - q,
            q ^ 8 - 2 * q ^ 6 + 3 * q ^ 4 - 2 * q ^ 2 + 1) := by
  rw [blk6S2S11_eq]
  funext i j; fin_cases i <;> fin_cases j <;> (try simp [mul6, blk6S2, mk6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma octetSing6_eq (q : R) :
    mul6 (octetProj6 q) (isoSinglet6 q) =
      mk6 (q ^ 4 + q ^ 2, q ^ 5, -q ^ 3 - q, -q ^ 4, -q ^ 4, q ^ 3)
          (q ^ 5, q ^ 6 + q ^ 2, -q ^ 4, -q ^ 5 - q, q ^ 3, -q ^ 2)
          (-q ^ 3 - q, -q ^ 4, q ^ 2 + 1, q ^ 3, q ^ 3, -q ^ 2)
          (-q ^ 4, -q ^ 5 - q, q ^ 3, q ^ 4 + 1, -q ^ 2, q)
          (-q ^ 4, q ^ 3, q ^ 3, -q ^ 2, q ^ 6 + q ^ 4, -q ^ 5 - q ^ 3)
          (q ^ 3, -q ^ 2, -q ^ 2, q, -q ^ 5 - q ^ 3, q ^ 4 + q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;>
    (try simp [mul6, octetProj6, mk6, isoSinglet6, subTab, smulTab, id6, FE6, mul636, isoF, isoE, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma octetTrip6_eq (q : R) :
    mul6 (octetProj6 q) (isoTriplet6 q) =
      mk6 (q ^ 4 + q ^ 2, -q, q ^ 5 + q ^ 3, -q ^ 2, -q ^ 2, -q ^ 3)
          (-q, q ^ 4 + 1, -q ^ 2, q ^ 5 + q, -q ^ 3, -q ^ 4)
          (q ^ 5 + q ^ 3, -q ^ 2, q ^ 6 + q ^ 4, -q ^ 3, -q ^ 3, -q ^ 4)
          (-q ^ 2, q ^ 5 + q, -q ^ 3, q ^ 6 + q ^ 2, -q ^ 4, -q ^ 5)
          (-q ^ 2, -q ^ 3, -q ^ 3, -q ^ 4, q ^ 2 + 1, q ^ 3 + q)
          (-q ^ 3, -q ^ 4, -q ^ 4, -q ^ 5, q ^ 3 + q, q ^ 4 + q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;>
    (try simp [mul6, octetProj6, mk6, isoTriplet6, FE6, mul636, isoF, isoE, Fin.coe_ofNat_eq_mod]) <;> ring

theorem massLambda_eq (q wu wd ws : R) :
    massLambda q wu wd ws =
      q ^ 2 * (q ^ 10 * wd + q ^ 10 * wu + q ^ 8 * wd + 3 * q ^ 8 * ws + 2 * q ^ 8 * wu +
        2 * q ^ 6 * wd + 6 * q ^ 6 * ws + 2 * q ^ 6 * wu + 4 * q ^ 4 * wd + 3 * q ^ 4 * ws +
        3 * q ^ 4 * wu + 4 * q ^ 2 * wd + 2 * q ^ 2 * wu + 2 * wu) := by
  unfold massLambda murphy6
  dsimp only []
  rw [octetSing6_eq, blk6L3_eq, blk6S11_eq]
  (try simp [trace6, mul6, mk6, addTab, smulTab, diag6, Fin.coe_ofNat_eq_mod])
  ring

theorem massSigma0_eq (q wu wd ws : R) :
    massSigma0 q wu wd ws =
      q ^ 2 * (2 * q ^ 10 * wu + 4 * q ^ 8 * wd + 2 * q ^ 8 * wu + 4 * q ^ 6 * wd +
        3 * q ^ 6 * ws + 3 * q ^ 6 * wu + 2 * q ^ 4 * wd + 6 * q ^ 4 * ws + 2 * q ^ 4 * wu +
        q ^ 2 * wd + 3 * q ^ 2 * ws + 2 * q ^ 2 * wu + wd + wu) := by
  unfold massSigma0 murphy6
  dsimp only []
  rw [octetTrip6_eq, blk6L3_eq, blk6S11_eq]
  (try simp [trace6, mul6, mk6, addTab, smulTab, diag6, Fin.coe_ofNat_eq_mod])
  ring

/-! ## The `{a, a, b}` 3-state blocks: `N`, `Σ⁺`, `Ξ⁰` (`[CommRing R]`) -/

/-- Cleared (`q ×`) `σ₁` on `{a, a, b}` (`aab, aba, baa`) with cleared braiding entries `eac, ebc`. -/
def block3S1 (q eac ebc : R) : Tab 3 3 R :=
  mk3 (q ^ 2, 0, 0) (0, eac, q) (0, q, ebc)

/-- Cleared (`q ×`) `σ₂` on `{a, a, b}` (`aab, aba, baa`). -/
def block3S2 (q eac ebc : R) : Tab 3 3 R :=
  mk3 (eac, q, 0) (q, ebc, 0) (0, 0, q ^ 2)

/-- Symmetrizer Hecke sum on `{a, a, b}`. -/
def heckeSym3 (q eac ebc : R) : Tab 3 3 R :=
  let b1 := block3S1 q eac ebc
  let b2 := block3S2 q eac ebc
  let b12 := mul3 b1 b2
  let b21 := mul3 b2 b1
  let b121 := mul3 b12 b1
  addTab (addTab (addTab id3 (addTab b1 b2)) (addTab b12 b21)) b121

/-- Cleared (`q⁶ ×`) antisymmetrizer Hecke sum on `{a, a, b}`. -/
def heckeAnti3 (q eac ebc : R) : Tab 3 3 R :=
  let b1 := block3S1 q eac ebc
  let b2 := block3S2 q eac ebc
  let b12 := mul3 b1 b2
  let b21 := mul3 b2 b1
  let b121 := mul3 b12 b1
  subTab
    (addTab (smulTab (q ^ 6) id3) (smulTab (q ^ 2) (addTab b12 b21)))
    (addTab (smulTab (q ^ 4) (addTab b1 b2)) b121)

/-- Full `heckeNorm(q)`-cleared octet projector on `{a, a, b}`. -/
def octetProj3Full (q eac ebc : R) : Tab 3 3 R :=
  subTab (subTab (smulTab (heckeNorm q) id3) (heckeSym3 q eac ebc)) (heckeAnti3 q eac ebc)

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `{u, u, d}` / `{u, u, s}` (`(eac, ebc) = (0, q² - 1)`). -/
def octetProj3N (q : R) : Tab 3 3 R :=
  mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2)
      (-q, q ^ 4 + 1, -q ^ 3)
      (-q ^ 2, -q ^ 3, q ^ 2 + 1)

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `{s, s, u}` (`(eac, ebc) = (q² - 1, 0)`). -/
def octetProj3Xi (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2 + 1, -q ^ 3, -q ^ 2)
      (-q ^ 3, q ^ 4 + 1, -q)
      (-q ^ 2, -q, q ^ 4 + q ^ 2)

theorem octetProj3N_mul_q2_add_one (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3N q) = octetProj3Full q 0 (q ^ 2 - 1) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [smulTab, octetProj3N, octetProj3Full, heckeNorm, heckeSym3, heckeAnti3,
      block3S1, block3S2, mk3, id3, addTab, subTab, mul3, Fin.coe_ofNat_eq_mod]) <;> ring

theorem octetProj3Xi_mul_q2_add_one (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3Xi q) = octetProj3Full q (q ^ 2 - 1) 0 := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [smulTab, octetProj3Xi, octetProj3Full, heckeNorm, heckeSym3, heckeAnti3,
      block3S1, block3S2, mk3, id3, addTab, subTab, mul3, Fin.coe_ofNat_eq_mod]) <;> ring

/-- Cleared (`q⁴ ×`) forward Murphy operator on `{a, a, b}`. -/
def murphy3 (q eac ebc A B : R) : Tab 3 3 R :=
  let b1 := block3S1 q eac ebc
  let b2 := block3S2 q eac ebc
  let b11 := mul3 b1 b1
  let l3 := mul3 (mul3 b2 b11) b2
  addTab
    (addTab (smulTab (q ^ 4) (diag3 A A B))
      (smulTab (q ^ 2) (mul3 (diag3 A B A) b11)))
    (mul3 (diag3 B A A) l3)

/-- Cleared (`D(q) ×`) `N = uud` mass. -/
def massN (q wu wd : R) : R :=
  (q ^ 2 + 1) * trace3 (mul3 (octetProj3N q) (murphy3 q 0 (q ^ 2 - 1) wu wd))

/-- Cleared (`D(q) ×`) `Σ⁺ = uus` mass. -/
def massSigmaPlus (q wu ws : R) : R := massN q wu ws

/-- Cleared (`D(q) ×`) `Ξ⁰ = uss` mass. -/
def massXi (q wu ws : R) : R :=
  (q ^ 2 + 1) * trace3 (mul3 (octetProj3Xi q) (murphy3 q (q ^ 2 - 1) 0 ws wu))

theorem massSigmaPlus_eq_massN (q A B : R) : massSigmaPlus q A B = massN q A B := rfl

theorem massN_eq (q A B : R) :
    massN q A B =
      q ^ 2 * (q ^ 2 + 1) *
        (2 * A * q ^ 8 + 4 * A * q ^ 6 + 3 * A * q ^ 4 + A * q ^ 2 + 2 * A +
          3 * B * q ^ 4 + 3 * B * q ^ 2) := by
  (try simp [massN, trace3, mul3, octetProj3N, murphy3, block3S1, block3S2, mk3,
    addTab, smulTab, diag3, Fin.coe_ofNat_eq_mod])
  ring

theorem massXi_eq (q wu ws : R) :
    massXi q wu ws =
      q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) *
        (ws * q ^ 4 + 3 * ws * q ^ 2 + wu * q ^ 4 - wu * q ^ 2 + 2 * wu) := by
  (try simp [massXi, trace3, mul3, octetProj3Xi, murphy3, block3S1, block3S2, mk3,
    addTab, smulTab, diag3, Fin.coe_ofNat_eq_mod])
  ring

/-! ## GMO and the `Λ`–`Σ⁰` order (`[CommRing R]`) -/

/-- **`Ξ − N`** cleared by `D(q) = 2 q⁴ (q² + 1)(q⁴ + q² + 1)` at `w_u = w_d = a`, `w_s = a + δ`. -/
theorem xi_minus_n (q a δ : R) :
    massXi q a (a + δ) - massN q a a =
      q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 2 + 3) := by
  rw [massXi_eq, massN_eq]; ring

/-- **q-deformed GMO** cleared by `D(q)` (order `u < d < s`). -/
theorem gmo_isospin_symmetric (q a δ : R) :
    2 * (massN q a a + massXi q a (a + δ)) - 3 * massLambda q a a (a + δ) -
        massSigmaPlus q a (a + δ) =
      q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 2 - 1) ^ 2 * (2 * q ^ 2 + 3) := by
  rw [massSigmaPlus_eq_massN, massN_eq, massN_eq, massXi_eq, massLambda_eq]; ring

/-- **`Σ⁰ − Λ`** cleared by `D(q)` at isospin-symmetric weights. -/
theorem sigma0_minus_lambda (q a δ : R) :
    massSigma0 q a a (a + δ) - massLambda q a a (a + δ) =
      -(3 * q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 4 - 1)) := by
  rw [massSigma0_eq, massLambda_eq]; ring

/-- **At `q = 1` (`D(1) = 12`) GMO holds for isospin-symmetric weights**; for general weights the
cleared defect is pure isospin breaking `12 · (w_u − w_d)`. -/
theorem gmo_at_one (wu wd ws : R) :
    murphyCommonDenom (1 : R) = 12 ∧
      2 * (massN 1 wu wd + massXi 1 wu ws) - 3 * massLambda 1 wu wd ws -
        massSigmaPlus 1 wu ws = 12 * (wu - wd) := by
  refine ⟨by unfold murphyCommonDenom; ring, ?_⟩
  rw [massSigmaPlus_eq_massN, massN_eq, massN_eq, massXi_eq, massLambda_eq]; ring

/-! ## Reversed Time Orientation (`q · σ⁻¹ = q · σ − (q² − 1) · I`, `[CommRing R]`) -/

/-- Cleared (`q ×`) `σ₁⁻¹` on `uds`. -/
def blk6S1inv (q : R) : Tab 6 6 R := subTab (blk6S1 q) (smulTab (q ^ 2 - 1) id6)

/-- Cleared (`q ×`) `σ₂⁻¹` on `uds`. -/
def blk6S2inv (q : R) : Tab 6 6 R := subTab (blk6S2 q) (smulTab (q ^ 2 - 1) id6)

theorem blk6S1_mul_inv (q : R) : mul6 (blk6S1 q) (blk6S1inv q) = smulTab (q ^ 2) id6 := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, blk6S1inv, blk6S1, mk6, subTab, smulTab, id6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem blk6S2_mul_inv (q : R) : mul6 (blk6S2 q) (blk6S2inv q) = smulTab (q ^ 2) id6 := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    (try simp [mul6, blk6S2inv, blk6S2, mk6, subTab, smulTab, id6, Fin.coe_ofNat_eq_mod]) <;> ring

/-- Cleared (`q⁴ ×`) reversed weighted Murphy operator on `uds`. -/
def murphy6Rev (q wu wd ws : R) : Tab 6 6 R :=
  let t1 := blk6S1inv q
  let t2 := blk6S2inv q
  let t11 := mul6 t1 t1
  let tl3 := mul6 (mul6 t2 t11) t2
  addTab
    (addTab (smulTab (q ^ 4) (diag6 wu wu wd wd ws ws))
      (smulTab (q ^ 2) (mul6 (diag6 wd ws wu ws wu wd) t11)))
    (mul6 (diag6 ws wd ws wu wd wu) tl3)

def massLambdaRev (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6 q) (isoSinglet6 q)) (murphy6Rev q wu wd ws))

def massSigma0Rev (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6 q) (isoTriplet6 q)) (murphy6Rev q wu wd ws))

private lemma blk6T11_eq (q : R) :
    mul6 (blk6S1inv q) (blk6S1inv q) =
      mk6 (q ^ 4 - q ^ 2 + 1, 0, -q ^ 3 + q, 0, 0, 0)
          (0, q ^ 4 - q ^ 2 + 1, 0, 0, -q ^ 3 + q, 0)
          (-q ^ 3 + q, 0, q ^ 2, 0, 0, 0)
          (0, 0, 0, q ^ 4 - q ^ 2 + 1, 0, -q ^ 3 + q)
          (0, -q ^ 3 + q, 0, 0, q ^ 2, 0)
          (0, 0, 0, -q ^ 3 + q, 0, q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;>
    (try simp [mul6, blk6S1inv, blk6S1, mk6, subTab, smulTab, id6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6T2T11_eq (q : R) :
    mul6 (blk6S2inv q) (mul6 (blk6S1inv q) (blk6S1inv q)) =
      mk6 (-q ^ 6 + 2 * q ^ 4 - 2 * q ^ 2 + 1, q ^ 5 - q ^ 3 + q, q ^ 5 - 2 * q ^ 3 + q,
            0, -q ^ 4 + q ^ 2, 0)
          (q ^ 5 - q ^ 3 + q, 0, -q ^ 4 + q ^ 2, 0, 0, 0)
          (q ^ 5 - 2 * q ^ 3 + q, 0, -q ^ 4 + q ^ 2, q ^ 5 - q ^ 3 + q, 0, -q ^ 4 + q ^ 2)
          (-q ^ 4 + q ^ 2, 0, q ^ 3, 0, 0, 0)
          (0, q ^ 5 - 2 * q ^ 3 + q, 0, -q ^ 4 + q ^ 2, -q ^ 4 + q ^ 2, q ^ 3)
          (0, -q ^ 4 + q ^ 2, 0, 0, q ^ 3, 0) := by
  rw [blk6T11_eq]
  funext i j; fin_cases i <;> fin_cases j <;>
    (try simp [mul6, blk6S2inv, blk6S2, mk6, subTab, smulTab, id6, Fin.coe_ofNat_eq_mod]) <;> ring

private lemma blk6TL3_eq (q : R) :
    mul6 (mul6 (blk6S2inv q) (mul6 (blk6S1inv q) (blk6S1inv q))) (blk6S2inv q) =
      mk6 (q ^ 8 - 2 * q ^ 6 + 3 * q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + 2 * q ^ 5 - 2 * q ^ 3 + q,
            -q ^ 7 + 3 * q ^ 5 - 3 * q ^ 3 + q, q ^ 6 - 2 * q ^ 4 + q ^ 2,
            q ^ 6 - 2 * q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3)
          (-q ^ 7 + 2 * q ^ 5 - 2 * q ^ 3 + q, q ^ 6 - q ^ 4 + q ^ 2,
            q ^ 6 - 2 * q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, 0, 0)
          (-q ^ 7 + 3 * q ^ 5 - 3 * q ^ 3 + q, q ^ 6 - 2 * q ^ 4 + q ^ 2,
            2 * q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, 0)
          (q ^ 6 - 2 * q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, q ^ 4, 0, 0)
          (q ^ 6 - 2 * q ^ 4 + q ^ 2, 0, -q ^ 5 + q ^ 3, 0, q ^ 6 - q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3)
          (-q ^ 5 + q ^ 3, 0, 0, 0, -q ^ 5 + q ^ 3, q ^ 4) := by
  rw [blk6T2T11_eq]
  funext i j; fin_cases i <;> fin_cases j <;>
    (try simp [mul6, blk6S2inv, blk6S2, mk6, subTab, smulTab, id6, Fin.coe_ofNat_eq_mod]) <;> ring

theorem massLambdaRev_eq (q wu wd ws : R) :
    massLambdaRev q wu wd ws =
      q ^ 2 * (q ^ 10 * wd + q ^ 10 * ws + 2 * q ^ 8 * wd + q ^ 8 * ws + 3 * q ^ 8 * wu +
        5 * q ^ 6 * wd + 2 * q ^ 6 * ws + 3 * q ^ 6 * wu + q ^ 4 * wd + 3 * q ^ 4 * ws +
        6 * q ^ 4 * wu + 3 * q ^ 2 * wd + 3 * q ^ 2 * ws + 2 * ws) := by
  unfold massLambdaRev murphy6Rev
  dsimp only []
  rw [octetSing6_eq, blk6TL3_eq, blk6T11_eq]
  (try simp [trace6, mul6, mk6, addTab, smulTab, diag6, Fin.coe_ofNat_eq_mod])
  ring

theorem massSigma0Rev_eq (q wu wd ws : R) :
    massSigma0Rev q wu wd ws =
      q ^ 2 * (2 * q ^ 10 * ws + 3 * q ^ 8 * wd + 3 * q ^ 8 * ws + q ^ 6 * wd + 3 * q ^ 6 * ws +
        6 * q ^ 6 * wu + 5 * q ^ 4 * wd + 2 * q ^ 4 * ws + 3 * q ^ 4 * wu + 2 * q ^ 2 * wd +
        q ^ 2 * ws + 3 * q ^ 2 * wu + wd + ws) := by
  unfold massSigma0Rev murphy6Rev
  dsimp only []
  rw [octetTrip6_eq, blk6TL3_eq, blk6T11_eq]
  (try simp [trace6, mul6, mk6, addTab, smulTab, diag6, Fin.coe_ofNat_eq_mod])
  ring

/-- Cleared (`q⁴ ×`) reversed Murphy operator on `{a, a, b}`. -/
def murphy3Rev (q eac ebc A B : R) : Tab 3 3 R :=
  let t1 := subTab (block3S1 q eac ebc) (smulTab (q ^ 2 - 1) id3)
  let t2 := subTab (block3S2 q eac ebc) (smulTab (q ^ 2 - 1) id3)
  let t11 := mul3 t1 t1
  let tl3 := mul3 (mul3 t2 t11) t2
  addTab
    (addTab (smulTab (q ^ 4) (diag3 A A B))
      (smulTab (q ^ 2) (mul3 (diag3 A B A) t11)))
    (mul3 (diag3 B A A) tl3)

def massNRev (q wu wd : R) : R :=
  (q ^ 2 + 1) * trace3 (mul3 (octetProj3N q) (murphy3Rev q 0 (q ^ 2 - 1) wu wd))

def massXiRev (q wu ws : R) : R :=
  (q ^ 2 + 1) * trace3 (mul3 (octetProj3Xi q) (murphy3Rev q (q ^ 2 - 1) 0 ws wu))

theorem massNRev_eq (q wu wd : R) :
    massNRev q wu wd =
      q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) *
        (2 * q ^ 4 * wd - q ^ 2 * wd + 3 * q ^ 2 * wu + wd + wu) := by
  (try simp [massNRev, trace3, mul3, octetProj3N, murphy3Rev, block3S1, block3S2, mk3,
    addTab, subTab, smulTab, id3, diag3, Fin.coe_ofNat_eq_mod])
  ring

theorem massXiRev_eq (q wu ws : R) :
    massXiRev q wu ws =
      q ^ 2 * (q ^ 2 + 1) *
        (2 * q ^ 8 * ws + q ^ 6 * ws + 3 * q ^ 6 * wu + 3 * q ^ 4 * ws + 3 * q ^ 4 * wu +
          4 * q ^ 2 * ws + 2 * ws) := by
  (try simp [massXiRev, trace3, mul3, octetProj3Xi, murphy3Rev, block3S1, block3S2, mk3,
    addTab, subTab, smulTab, id3, diag3, Fin.coe_ofNat_eq_mod])
  ring

theorem xi_minus_n_rev (q a δ : R) :
    massXiRev q a (a + δ) - massNRev q a a =
      q ^ 2 * (q ^ 2 + 1) * δ * (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2) := by
  rw [massXiRev_eq, massNRev_eq]; ring

/-- **q-deformed GMO, reversed orientation (`[CommRing R]`, cleared by `D(q)`).** -/
theorem gmo_isospin_symmetric_rev (q a δ : R) :
    2 * (massNRev q a a + massXiRev q a (a + δ)) - 3 * massLambdaRev q a a (a + δ) -
        massNRev q a (a + δ) =
      -(q ^ 2 * (q ^ 2 + 1) * δ * (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 3)) := by
  rw [massNRev_eq, massNRev_eq, massXiRev_eq, massLambdaRev_eq]; ring

/-- **`Σ⁰ − Λ`, reversed orientation (`[CommRing R]`, cleared by `D(q)`).** -/
theorem sigma0_minus_lambda_rev (q a δ : R) :
    massSigma0Rev q a a (a + δ) - massLambdaRev q a a (a + δ) =
      q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 4 - 1) := by
  rw [massSigma0Rev_eq, massLambdaRev_eq]; ring

/-- Orientation-indexed cleared octet masses (`χ = true` forward, `χ = false` reversed). -/
def massNχ (χ : Bool) (q wu wd : R) : R := if χ then massN q wu wd else massNRev q wu wd
def massXiχ (χ : Bool) (q wu ws : R) : R := if χ then massXi q wu ws else massXiRev q wu ws
def massLambdaχ (χ : Bool) (q wu wd ws : R) : R :=
  if χ then massLambda q wu wd ws else massLambdaRev q wu wd ws
def massSigma0χ (χ : Bool) (q wu wd ws : R) : R :=
  if χ then massSigma0 q wu wd ws else massSigma0Rev q wu wd ws

/-- Cleared (`D(q) ×`) GMO combination `2(N + Ξ) − 3Λ − Σ` at isospin-symmetric weights. -/
def gmoχ (χ : Bool) (q a δ : R) : R :=
  2 * (massNχ χ q a a + massXiχ χ q a (a + δ)) - 3 * massLambdaχ χ q a a (a + δ) -
    massNχ χ q a (a + δ)

end CommRingAlgebra

/-! ## Strict Ordering Theorems over Ordered Commutative Rings (`0 [Field]`) -/

section OrderedCommRing

/-- **The forward operator puts `Λ` above `Σ⁰`** over any strictly ordered commutative ring:
for `1 < q` and `0 < δ`, `0 < murphyCommonDenom q`, `massSigma0 < massLambda`, and `massN < massXi`. -/
theorem lambda_above_sigma0 {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    0 < murphyCommonDenom q ∧
      massSigma0 q a a (a + δ) < massLambda q a a (a + δ) ∧
      massN q a a < massXi q a (a + δ) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq4_gt1 : 1 < q ^ 4 := one_lt_pow₀ hq (by norm_num)
  have hq4m1 : 0 < q ^ 4 - 1 := sub_pos.mpr hq4_gt1
  have hden : 0 < murphyCommonDenom q := by
    unfold murphyCommonDenom; positivity
  refine ⟨hden, ?_, ?_⟩
  · have h := sigma0_minus_lambda q a δ
    have hpos : 0 < 3 * q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 4 - 1) := by positivity
    linarith
  · have h := xi_minus_n q a δ
    have hpos : 0 < q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 2 + 3) := by positivity
    linarith

/-- **One bit decides both signs** over any strictly ordered commutative ring (`0 [Field]`):
for `1 < q`, `0 < δ`, `Ξ > N` in both orientations, `0 < gmoχ χ q a δ ↔ χ = true`, and
`massSigma0χ < massLambdaχ ↔ χ = true`. -/
theorem signs_of_orientation {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (χ : Bool) (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    massNχ χ q a a < massXiχ χ q a (a + δ) ∧
      (0 < gmoχ χ q a δ ↔ χ = true) ∧
      (massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ) ↔ χ = true) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hsq : 0 < (q ^ 2 - 1) ^ 2 := pow_pos (sub_pos.mpr hq2_gt1) 2
  have hq4m1 : 0 < q ^ 4 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  cases χ
  · simp only [massNχ, massXiχ, massLambdaχ, massSigma0χ, gmoχ, Bool.false_eq_true, if_false]
    refine ⟨?_, ?_, ?_⟩
    · have h := xi_minus_n_rev q a δ
      have hp : 0 < q ^ 2 * (q ^ 2 + 1) * δ *
          (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2) := by positivity
      linarith
    · rw [gmo_isospin_symmetric_rev q a δ]
      simp only [iff_false, not_lt]
      have hp : 0 ≤ q ^ 2 * (q ^ 2 + 1) * δ * (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 3) := by
        positivity
      linarith
    · simp only [iff_false, not_lt]
      have h := sigma0_minus_lambda_rev q a δ
      have hp : 0 < q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 4 - 1) := by positivity
      linarith
  · simp only [massNχ, massXiχ, massLambdaχ, massSigma0χ, gmoχ, if_true]
    refine ⟨(lambda_above_sigma0 q a δ hq hδ).2.2, ?_, ?_⟩
    · simp only [iff_true]
      have hg := gmo_isospin_symmetric q a δ
      rw [massSigmaPlus_eq_massN] at hg
      rw [hg]
      positivity
    · simp only [iff_true]
      exact (lambda_above_sigma0 q a δ hq hδ).2.1

/-- **In the flavour order `u < d < s` the two signs are locked**: whatever the orientation `χ`,
`0 < gmoχ ↔ Σ⁰ < Λ`. The lock depends on the flavour order: it fails in `u < s < d` and `s < u < d`
(`MurphyOctetMiddleOrders.gmo_lock_fails_USD`, `gmo_lock_fails_SUD`). The order-independent
statement is that the orientation alone fixes the order of `Λ` and `Σ⁰`
(`MurphyOctetMiddleOrders.lambda_order_of_orientation`). -/
theorem gmo_sign_iff_lambda_above_sigma0 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (χ : Bool) (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    0 < gmoχ χ q a δ ↔ massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ) := by
  obtain ⟨-, h1, h2⟩ := signs_of_orientation χ q a δ hq hδ
  rw [h1, h2]

end OrderedCommRing

/-! ## Bridge: `blk6S1` and `blk6S2` are the `uds` restriction of the 27-state 3-strand Jimbo braiding (`[CommRing R]`) -/

section Bridge

variable {R : Type*} [CommRing R]

/-- Three-strand flavour word `(f₁, f₂, f₃) ∈ Fin 3 × Fin 3 × Fin 3`. -/
abbrev Word3 := Fin 3 × Fin 3 × Fin 3

/-- Cleared (`q ×`) level-3 two-strand Jimbo braiding `q · Ř` on `Fin 3 × Fin 3` over `[CommRing R]`. -/
def jimbo3Cleared (q : R) (x y : Fin 3 × Fin 3) : R :=
  if y.1 = y.2 then (if x = y then q ^ 2 else 0)
  else (if x = (y.2, y.1) then q else 0) + (if y.2 < y.1 ∧ x = y then q ^ 2 - 1 else 0)

/-- Cleared (`q ×`) `σ₁ = (q · Ř) ⊗ 1` on the 27-state space `Word3`. -/
def sigma1ThreeCleared (q : R) (wOut wIn : Word3) : R :=
  if wOut.2.2 = wIn.2.2 then jimbo3Cleared q (wOut.1, wOut.2.1) (wIn.1, wIn.2.1) else 0

/-- Cleared (`q ×`) `σ₂ = 1 ⊗ (q · Ř)` on the 27-state space `Word3`. -/
def sigma2ThreeCleared (q : R) (wOut wIn : Word3) : R :=
  if wOut.1 = wIn.1 then jimbo3Cleared q (wOut.2.1, wOut.2.2) (wIn.2.1, wIn.2.2) else 0

/-- The six words of the `uds` weight space (`u = 0, d = 1, s = 2`, order `u < d < s`). -/
def udsEmb : Fin 6 → Word3
  | ⟨0, _⟩ => (0, 1, 2)
  | ⟨1, _⟩ => (0, 2, 1)
  | ⟨2, _⟩ => (1, 0, 2)
  | ⟨3, _⟩ => (1, 2, 0)
  | ⟨4, _⟩ => (2, 0, 1)
  | ⟨5, _⟩ => (2, 1, 0)

/-- **`q · σ₁` restricted to `udsEmb` equals `blk6S1 q`** over every `[CommRing R]`. -/
theorem sigma1_block6 (q : R) :
    (fun i j : Fin 6 => sigma1ThreeCleared q (udsEmb i) (udsEmb j)) = blk6S1 q := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma1ThreeCleared, jimbo3Cleared, udsEmb, blk6S1, mk6]

/-- **`q · σ₂` restricted to `udsEmb` equals `blk6S2 q`** over every `[CommRing R]`. -/
theorem sigma2_block6 (q : R) :
    (fun i j : Fin 6 => sigma2ThreeCleared q (udsEmb i) (udsEmb j)) = blk6S2 q := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma2ThreeCleared, jimbo3Cleared, udsEmb, blk6S2, mk6]

end Bridge

/-- **Every item of the page on the `q`-deformed octet relation.** First the construction: the two
crossings on the six words of content `uds` are the restriction of the three-strand braiding, and the
octet projectors come from the Hecke sums. (1) The projectors are idempotent up to a factor and commute
with the crossings. (2) The three differences of masses for the forward orientation, and (3) for the
reversed one. (4) At `q = 1` the forward octet combination is `12 (w_u − w_d)`. (5) The signs over an
ordered ring with `1 < q` and `0 < δ`. -/
theorem q_deformed_gmo_every_item :
    (∀ {R : Type*} [CommRing R] (q a δ : R),
      -- the construction
      ((fun i j : Fin 6 => sigma1ThreeCleared q (udsEmb i) (udsEmb j)) = blk6S1 q) ∧
      ((fun i j : Fin 6 => sigma2ThreeCleared q (udsEmb i) (udsEmb j)) = blk6S2 q) ∧
      (smulTab (q ^ 2 + 1) (octetProj6 q) = octetProj6Full q) ∧
      (smulTab (q ^ 2 + 1) (octetProj3N q) = octetProj3Full q 0 (q ^ 2 - 1)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3Xi q) = octetProj3Full q (q ^ 2 - 1) 0) ∧
      (mul6 (blk6S1 q) (blk6S1inv q) = smulTab (q ^ 2) id6) ∧
      (mul6 (blk6S2 q) (blk6S2inv q) = smulTab (q ^ 2) id6) ∧
      -- item 1
      (mul6 (octetProj6 q) (octetProj6 q) = smulTab (q ^ 4 + q ^ 2 + 1) (octetProj6 q)) ∧
      (mul6 (octetProj6 q) (blk6S1 q) = mul6 (blk6S1 q) (octetProj6 q)) ∧
      (mul6 (octetProj6 q) (blk6S2 q) = mul6 (blk6S2 q) (octetProj6 q)) ∧
      (mul6 (isoSinglet6 q) (isoSinglet6 q) = smulTab (q ^ 2 + 1) (isoSinglet6 q)) ∧
      (mul6 (FE6 q) (blk6S1 q) = mul6 (blk6S1 q) (FE6 q)) ∧
      (mul6 (FE6 q) (blk6S2 q) = mul6 (blk6S2 q) (FE6 q)) ∧
      -- item 2
      (∀ A B : R, massSigmaPlus q A B = massN q A B) ∧
      (massXi q a (a + δ) - massN q a a =
        q ^ 4 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 2 + 3)) ∧
      (2 * (massN q a a + massXi q a (a + δ)) - 3 * massLambda q a a (a + δ) -
        massSigmaPlus q a (a + δ) =
        q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 2 - 1) ^ 2 * (2 * q ^ 2 + 3)) ∧
      (massSigma0 q a a (a + δ) - massLambda q a a (a + δ) =
        -(3 * q ^ 4 * (q ^ 2 + 1) * δ * (q ^ 4 - 1))) ∧
      -- item 3
      (massXiRev q a (a + δ) - massNRev q a a =
        q ^ 2 * (q ^ 2 + 1) * δ * (2 * q ^ 8 + q ^ 6 + 3 * q ^ 4 + 4 * q ^ 2 + 2)) ∧
      (2 * (massNRev q a a + massXiRev q a (a + δ)) - 3 * massLambdaRev q a a (a + δ) -
        massNRev q a (a + δ) =
        -(q ^ 2 * (q ^ 2 + 1) * δ * (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 3))) ∧
      (massSigma0Rev q a a (a + δ) - massLambdaRev q a a (a + δ) =
        q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * δ * (q ^ 4 - 1)) ∧
      -- item 4
      (∀ wu wd ws : R, murphyCommonDenom (1 : R) = 12 ∧
        2 * (massN 1 wu wd + massXi 1 wu ws) - 3 * massLambda 1 wu wd ws -
        massSigmaPlus 1 wu ws = 12 * (wu - wd))) ∧
    -- item 5
    ∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (χ : Bool) (q a δ : R),
      1 < q → 0 < δ →
      (massNχ χ q a a < massXiχ χ q a (a + δ) ∧
        (0 < gmoχ χ q a δ ↔ χ = true) ∧
        (massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ) ↔ χ = true)) ∧
      (0 < gmoχ χ q a δ ↔ massSigma0χ χ q a a (a + δ) < massLambdaχ χ q a a (a + δ)) :=
  ⟨fun q a δ => ⟨(sigma1_block6 q),
      (sigma2_block6 q),
      (octetProj6_mul_q2_add_one_eq_full q),
      (octetProj3N_mul_q2_add_one q),
      (octetProj3Xi_mul_q2_add_one q),
      (blk6S1_mul_inv q),
      (blk6S2_mul_inv q),
      (octetProj6_idem q),
      (octetProj6_comm_s1 q),
      (octetProj6_comm_s2 q),
      (isoSinglet6_idem q),
      (FE_comm_s1 q),
      (FE_comm_s2 q),
      (fun A B => massSigmaPlus_eq_massN q A B),
      (xi_minus_n q a δ),
      (gmo_isospin_symmetric q a δ),
      (sigma0_minus_lambda q a δ),
      (xi_minus_n_rev q a δ),
      (gmo_isospin_symmetric_rev q a δ),
      (sigma0_minus_lambda_rev q a δ),
      (fun wu wd ws => gmo_at_one wu wd ws)⟩,
    fun χ q a δ hq hδ => ⟨signs_of_orientation χ q a δ hq hδ,
      gmo_sign_iff_lambda_above_sigma0 χ q a δ hq hδ⟩⟩

end QOU.EightfoldWay.MurphyOctetQDeformedGmo
