/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` Artin–Magnus `μ̄₁₂₃` Writhe-Independence (`qou-t0hl`), Four-Statement Gluon Objective Dichotomy (`qou-v5fp`), and Root-of-Unity vs Real-`q` Freeze-Out Dichotomy (`qou-qhrw`, `qou-db6w`)

Drains four Eightfold Way derivation-gap beans under Epic `qou-8lxd`, strictly at pre-transcription
Stage `T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-t0hl` — Computable Artin–Magnus Triple-Linking `magnusMuBar123 : BraidWord → ℤ` & Unconditional Writhe-Independence on One Carrier):**
   - Resolves the 2026-10-10 `qou-t0hl` triage blocker (*"`μ̄₁₂₃` has no definition on braid words
     anywhere in the Lean tree; `BraidWord` and `FermionCharges` lacked a shared carrier type and an
     explicit `vacuum` carrier"*):
   - Defines Artin's faithful `B₃ → Aut(F₃)` representation (`artinBraid`) and the truncated
     noncommutative Magnus algebra `MagnusJet3 R ≅ R⟨X₁, X₂, X₃⟩ / I⁴` (`40` flat ring coordinates,
     `0 Matrix`), proving inverse cancellation `(1 + Xᵢ)(1 - Xᵢ + Xᵢ² - Xᵢ³) = 1` over `[CommRing R]`
     and Artin braid-relation invariance `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂` on all three free generators.
   - Defines `magnusMuBar123 (β : BraidWord) : ℤ` on `BraidWord := List ℤ` alongside `writhe`,
     `vacuumBraid = []`, `gluonUnit = [1, -2]`, `borromean = [1, -2, 1, -2, 1, -2]`, and
     `antiBorromean = [2, -1, 2, -1, 2, -1]`, proving **by direct computation (`0` assumed hypotheses)**:
     * `writhe vacuumBraid = writhe gluonUnit = writhe borromean = writhe antiBorromean = 0`;
     * all `9` pairwise degree-`2` Magnus linking coefficients vanish on `vacuumBraid`, `gluonUnit`,
       `borromean`, and `antiBorromean` (contrasted with non-zero pairwise linking on `hopf01 = [1, 1]`);
     * `magnusMuBar123 vacuumBraid = 0`, `magnusMuBar123 gluonUnit = 0`,
       `magnusMuBar123 borromean = 1`, and `magnusMuBar123 antiBorromean = -1`;
     * `magnusMuBar123_not_factoring_through_writhe` and `equal_writhe_distinct_Y_forces_non_factoring`
       on the unified carrier `BraidWord` (`Y_nonStrange β := magnusMuBar123 β - Int.sign (writhe β)`),
       eliminating the abstract hypotheses of `baryon_vacuum_separating`.

2. **Section 2 (`qou-v5fp` — Four Statements of the Gluon Operator & Exact Objective Dichotomy):**
   - Evaluates over `[CommRing R]` (`q * qi = 1`, `h = q - qi`, `d = q + qi`) the `[2]_q²`-cleared
     live convention-D Markov trace `T_clear(w) := d² tr_{M, z_D}(w)` (`z_D = q² / d = q³ / (q² + 1)`),
     crossing count `cr(w)`, writhe `w`, and 3-strand connectedness across all five candidate gluon
     words (`1`, `σ₁`, `σ₀²`, `L₋ = σ₁ σ₀`, and `V = σ₀ σ₁⁻¹`):
     * `T_clear(V = σ₀ σ₁⁻¹) = 1` (exact unit constant!)
     * `T_clear(L₋ = σ₁ σ₀) = q⁴`
     * `T_clear(σ₁) = q³ + q`
     * `T_clear(1) = (q + qi)²`
     * `T_clear(σ₀²) = q⁴ + q² + 1 + qi²`
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that for `1 < q` with
     `q³ < q² + 1` (which includes `1 < q ≤ 7/5` and our local ambient patch benchmark `q_0`),
     `0 < T_clear(V) < T_clear(L₋) < T_clear(σ₁) < T_clear(1) < T_clear(σ₀²)`, proving why `min cr`
     (`1` at `cr = 0`, `σ₁` at `cr ≥ 1`), `min cr` positive 3-strand connected (`L₋`), and
     `min |tr_M|` / zero-writhe chiral `γγ` (`V = σ₀ σ₁⁻¹`) select distinct operators (`selected = "none"`).

3. **Section 3 (`qou-qhrw` + `qou-db6w` — Root-of-Unity Truncation vs Real-`q` Positivity & Freeze-Out Gap):**
   - Proves over `[CommRing R]` that at any `2N`-th root of unity (`q^(2N) = 1`, `q² - 1` regular),
     `clearedQInt q N = 0` (`[N]_ζ = 0`, hard WRT / Jones–Wenzl algebraic truncation), whereas over
     any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` at real `1 < q`,
     `1 ≤ (n : R) ≤ clearedQInt q n` and `[n]_q < [n + 1]_q` for **all** `n ≥ 1` (`[n]_q ≠ 0`
     unconditionally — **Option (ii), scope-(a)** for `qou-qhrw`: hard cyclotomic `[N]_q = 0`
     vanishing cannot survive evaluation at real `q > 1`).
   - Contrasts non-vanishing `[n]_q > 0` with: (a) polynomial column-height annihilation
     `∏_{c=0}^{r-1} (q^(2N) - q^(2c)) = 0` for `r > N` (valid at both roots of unity and real `q > 1`),
     and (b) smooth exponential Reeb/Boltzmann action suppression `0 < qi^(S₂) < qi^(S₁)` (`S₁ < S₂`)
     with convergent geometric tail, isolating `HighActionFreezeOutMechanismPremise` (`0` instances).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [artin1947] E. Artin, Ann. of Math. 48 (1947), 101–126
-- Ref: [milnor1954] J. Milnor, Ann. of Math. 59 (1954), 177–205
-- Ref: [magnus1935] W. Magnus, J. Reine Angew. Math. 173 (1935), 165–176
-- Ref: [habegger-masbaum2000] N. Habegger & G. Masbaum, Topology 39 (2000), 1253–1289
-- Ref: [reshetikhinturaev1991] N. Reshetikhin & V. G. Turaev, Invent. Math. 103 (1991), 547–597
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383
-/

namespace QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy

open scoped BigOperators

/-! ## Section 1 — `qou-t0hl`: Computable Artin–Magnus `μ̄₁₂₃` on `BraidWord` & Unconditional Writhe-Independence -/

section ArtinMagnusWritheIndependence

/-- Signed braid word on 3 strands: `±1` denotes `σ₀^{±1}` (strands 1–2), `±2` denotes `σ₁^{±1}` (strands 2–3). -/
abbrev BraidWord := List ℤ

/-- Signed word in the free group `F₃ = ⟨x₁, x₂, x₃⟩`: entries in `{±1, ±2, ±3}`. -/
abbrev FreeWord3 := List ℤ

/-- Crossing count `cr(β)` (word length). -/
def crossingCount (β : BraidWord) : ℕ := β.length

/-- Writhe `w(β) = ∑ sign(g)` (matches `ChiralFermionBraidWords.writhe`). -/
def writhe (β : BraidWord) : ℤ := (β.map Int.sign).sum

/-- Explicit empty vacuum braid (`cr = 0, w = 0`). -/
def vacuumBraid : BraidWord := []

/-- Chiral gluon unit `V = σ₀ σ₁⁻¹` (`[1, -2]`, `cr = 2, w = 0`). -/
def gluonUnit : BraidWord := [1, -2]

/-- Borromean 3-strand baryon `B₃ = (σ₀ σ₁⁻¹)³` (`cr = 6, w = 0`). -/
def borromean : BraidWord := gluonUnit ++ gluonUnit ++ gluonUnit

/-- Topological inverse / anti-baryon `B₃⁻¹ = (σ₁ σ₀⁻¹)³` (`[2, -1, 2, -1, 2, -1]`, `cr = 6, w = 0`). -/
def antiBorromean : BraidWord := [2, -1, 2, -1, 2, -1]

/-- Pairwise-linked Hopf diquark word `σ₀²` (`[1, 1]`, `cr = 2, w = +2`). -/
def hopf01 : BraidWord := [1, 1]

/-- Lepton number candidate `L(β) = sign(writhe β)` (matches `ChiralFermionBraidWords.leptonNumber`). -/
def leptonNumber (β : BraidWord) : ℤ := Int.sign (writhe β)

/-- Formal inverse of a free-group word in `F₃`. -/
def invFreeWord (w : FreeWord3) : FreeWord3 :=
  w.reverse.map fun x => -x

/-- Artin `B₃ → Aut(F₃)` action of a single braid letter `b ∈ {±1, ±2}` on a free generator `g ∈ {±1, ±2, ±3}`:
- `σ₀ (+1)`: `x₁ ↦ x₁ x₂ x₁⁻¹`, `x₂ ↦ x₁`, `x₃ ↦ x₃`
- `σ₀⁻¹ (-1)`: `x₁ ↦ x₂`, `x₂ ↦ x₂⁻¹ x₁ x₂`, `x₃ ↦ x₃`
- `σ₁ (+2)`: `x₁ ↦ x₁`, `x₂ ↦ x₂ x₃ x₂⁻¹`, `x₃ ↦ x₂`
- `σ₁⁻¹ (-2)`: `x₁ ↦ x₁`, `x₂ ↦ x₃`, `x₃ ↦ x₃⁻¹ x₂ x₃`. -/
def artinPosGen (b : ℤ) (gPos : ℕ) : FreeWord3 :=
  if b == 1 then
    if gPos == 1 then [1, 2, -1] else if gPos == 2 then [1] else [3]
  else if b == -1 then
    if gPos == 1 then [2] else if gPos == 2 then [-2, 1, 2] else [3]
  else if b == 2 then
    if gPos == 1 then [1] else if gPos == 2 then [2, 3, -2] else [2]
  else if b == -2 then
    if gPos == 1 then [1] else if gPos == 2 then [3] else [-3, 2, 3]
  else
    [Int.ofNat gPos]

def artinGen (b g : ℤ) : FreeWord3 :=
  if 0 ≤ g then artinPosGen b g.natAbs
  else invFreeWord (artinPosGen b (-g).natAbs)

/-- Free cancellation step in `F₃` (`g · g⁻¹ = 1`). -/
def freePush (x : ℤ) : FreeWord3 → FreeWord3
  | [] => [x]
  | y :: ys => if x + y == 0 then ys else x :: y :: ys

def freeReduce (w : FreeWord3) : FreeWord3 :=
  (w.foldl (fun acc x => freePush x acc) []).reverse

/-- Full Artin braid action `β : BraidWord` on `w : FreeWord3`. -/
def artinBraid (β : BraidWord) (w : FreeWord3) : FreeWord3 :=
  β.foldl (fun cur b => freeReduce (cur.flatMap (artinGen b))) w

/-- **Faithful Artin Braid Relations & Pure Commutator Longitude of `borromean` (`qou-t0hl`):**
1. `(σ₀ σ₁ σ₀)(xᵢ) = (σ₁ σ₀ σ₁)(xᵢ)` and `(σₖ · σₖ⁻¹)(xᵢ) = xᵢ` for all `i ∈ {1, 2, 3}`;
2. Under `borromean = (σ₀ σ₁⁻¹)³`, `x₂` maps to `[x₁, x₃] x₂ [x₁, x₃]⁻¹ = [1, 3, -1, -3, 2, 3, 1, -3, -1]`
   (the pure commutator 2nd longitude `ℓ₂ = [x₁, x₃]`), whereas `vacuumBraid` fixes `x₂ ↦ [2]`
   and `gluonUnit` permutes `x₂ ↦ [1]`. -/
theorem artinBraid_relations_and_borromean_commutator :
    (artinBraid [1, 2, 1] [1] = artinBraid [2, 1, 2] [1] ∧
     artinBraid [1, 2, 1] [2] = artinBraid [2, 1, 2] [2] ∧
     artinBraid [1, 2, 1] [3] = artinBraid [2, 1, 2] [3]) ∧
    (artinBraid [1, -1] [1] = [1] ∧ artinBraid [1, -1] [2] = [2] ∧ artinBraid [2, -2] [3] = [3]) ∧
    artinBraid vacuumBraid [2] = [2] ∧
    artinBraid gluonUnit [2] = [1] ∧
    artinBraid borromean [2] = [1, 3, -1, -3, 2, 3, 1, -3, -1] := by
  decide

/-- Flat 3-vector over `R` (`0` function closures, `0 Matrix`, instant kernel `decide`). -/
@[ext]
structure Vec3 (R : Type*) where
  v1 : R
  v2 : R
  v3 : R
  deriving DecidableEq, Repr

/-- Flat `3 × 3` degree-2 Magnus tensor over `R`. -/
@[ext]
structure Mat3 (R : Type*) where
  r1 : Vec3 R
  r2 : Vec3 R
  r3 : Vec3 R
  deriving DecidableEq, Repr

/-- Flat `3 × 3 × 3` degree-3 Magnus tensor over `R`. -/
@[ext]
structure Ten3 (R : Type*) where
  t1 : Mat3 R
  t2 : Mat3 R
  t3 : Mat3 R
  deriving DecidableEq, Repr

/-- Truncated noncommutative Magnus jet algebra `R⟨X₁, X₂, X₃⟩ / (X₁, X₂, X₃)⁴` (`40` coordinates). -/
@[ext]
structure MagnusJet3 (R : Type*) where
  c0 : R
  d1 : Vec3 R
  d2 : Mat3 R
  d3 : Ten3 R
  deriving DecidableEq, Repr

namespace MagnusJet3

def vecZero {R : Type*} [CommRing R] : Vec3 R := ⟨0, 0, 0⟩
def matZero {R : Type*} [CommRing R] : Mat3 R := ⟨vecZero, vecZero, vecZero⟩
def tenZero {R : Type*} [CommRing R] : Ten3 R := ⟨matZero, matZero, matZero⟩

def one {R : Type*} [CommRing R] : MagnusJet3 R := ⟨1, vecZero, matZero, tenZero⟩

def vecGet {R : Type*} (v : Vec3 R) : Fin 3 → R
  | 0 => v.v1
  | 1 => v.v2
  | 2 => v.v3

def vecBuild {R : Type*} (f : Fin 3 → R) : Vec3 R :=
  ⟨f 0, f 1, f 2⟩

def matGet {R : Type*} (m : Mat3 R) (i j : Fin 3) : R :=
  match i with
  | 0 => vecGet m.r1 j
  | 1 => vecGet m.r2 j
  | 2 => vecGet m.r3 j

def matBuild {R : Type*} (f : Fin 3 → Fin 3 → R) : Mat3 R :=
  ⟨vecBuild (f 0), vecBuild (f 1), vecBuild (f 2)⟩

def tenGet {R : Type*} (t : Ten3 R) (i j k : Fin 3) : R :=
  match i with
  | 0 => matGet t.t1 j k
  | 1 => matGet t.t2 j k
  | 2 => matGet t.t3 j k

def tenBuild {R : Type*} (f : Fin 3 → Fin 3 → Fin 3 → R) : Ten3 R :=
  ⟨matBuild (f 0), matBuild (f 1), matBuild (f 2)⟩

/-- Associative multiplication in `R⟨X₁, X₂, X₃⟩ / I⁴`. -/
def mul {R : Type*} [CommRing R] (A B : MagnusJet3 R) : MagnusJet3 R :=
  { c0 := A.c0 * B.c0
    d1 := vecBuild fun i => A.c0 * vecGet B.d1 i + vecGet A.d1 i * B.c0
    d2 := matBuild fun i j =>
      A.c0 * matGet B.d2 i j + vecGet A.d1 i * vecGet B.d1 j + matGet A.d2 i j * B.c0
    d3 := tenBuild fun i j k =>
      A.c0 * tenGet B.d3 i j k +
      vecGet A.d1 i * matGet B.d2 j k +
      matGet A.d2 i j * vecGet B.d1 k +
      tenGet A.d3 i j k * B.c0 }

/-- Magnus image of `x_{idx} ↦ 1 + X_{idx}` (`pos = true`) and `x_{idx}⁻¹ ↦ 1 - X + X² - X³` (`pos = false`),
written with flat coordinate literals (`0` closures). -/
def genJet {R : Type*} [CommRing R] (idx : Fin 3) (pos : Bool) : MagnusJet3 R :=
  match idx.val, pos with
  | 0, true => ⟨1, ⟨1, 0, 0⟩, matZero, tenZero⟩
  | 1, true => ⟨1, ⟨0, 1, 0⟩, matZero, tenZero⟩
  | _, true => ⟨1, ⟨0, 0, 1⟩, matZero, tenZero⟩
  | 0, false => ⟨1, ⟨-1, 0, 0⟩, ⟨⟨1, 0, 0⟩, vecZero, vecZero⟩, ⟨⟨⟨-1, 0, 0⟩, vecZero, vecZero⟩, matZero, matZero⟩⟩
  | 1, false => ⟨1, ⟨0, -1, 0⟩, ⟨vecZero, ⟨0, 1, 0⟩, vecZero⟩, ⟨matZero, ⟨vecZero, ⟨0, -1, 0⟩, vecZero⟩, matZero⟩⟩
  | _, false => ⟨1, ⟨0, 0, -1⟩, ⟨vecZero, vecZero, ⟨0, 0, 1⟩⟩, ⟨matZero, matZero, ⟨vecZero, vecZero, ⟨0, 0, -1⟩⟩⟩⟩

private theorem ext_jet {R : Type*} {A B : MagnusJet3 R}
    (hc : A.c0 = B.c0) (hd1 : A.d1 = B.d1) (hd2 : A.d2 = B.d2) (hd3 : A.d3 = B.d3) : A = B := by
  cases A; cases B; simp_all

/-- **Exact Inverse Cancellation `(1 + Xᵢ)(1 - Xᵢ + Xᵢ² - Xᵢ³) = 1` in `MagnusJet3 R` (`[CommRing R]`):**
Proves `genJet` defines a well-defined group homomorphism `F₃ → (MagnusJet3 R)ˣ` over every `[CommRing R]`. -/
theorem mul_genJet_cancel {R : Type*} [CommRing R] (idx : Fin 3) :
    mul (genJet (R := R) idx true) (genJet (R := R) idx false) = one ∧
    mul (genJet (R := R) idx false) (genJet (R := R) idx true) = one := by
  have h0 : mul (genJet (R := R) 0 true) (genJet (R := R) 0 false) = one ∧
      mul (genJet (R := R) 0 false) (genJet (R := R) 0 true) = one := by
    constructor <;>
      (apply ext_jet <;>
        simp [mul, genJet, one, vecBuild, matBuild, tenBuild, vecGet, matGet, tenGet, vecZero, matZero, tenZero])
  have h1 : mul (genJet (R := R) 1 true) (genJet (R := R) 1 false) = one ∧
      mul (genJet (R := R) 1 false) (genJet (R := R) 1 true) = one := by
    constructor <;>
      (apply ext_jet <;>
        simp [mul, genJet, one, vecBuild, matBuild, tenBuild, vecGet, matGet, tenGet, vecZero, matZero, tenZero])
  have h2 : mul (genJet (R := R) 2 true) (genJet (R := R) 2 false) = one ∧
      mul (genJet (R := R) 2 false) (genJet (R := R) 2 true) = one := by
    constructor <;>
      (apply ext_jet <;>
        simp [mul, genJet, one, vecBuild, matBuild, tenBuild, vecGet, matGet, tenGet, vecZero, matZero, tenZero])
  match idx with
  | ⟨0, _⟩ => exact h0
  | ⟨1, _⟩ => exact h1
  | ⟨2, _⟩ => exact h2

end MagnusJet3

/-- Evaluate the truncated Magnus expansion of any free word `w ∈ F₃` over `ℤ`. -/
def evalMagnusZ (w : FreeWord3) : MagnusJet3 ℤ :=
  w.foldl (fun acc g =>
    if g == 1 then MagnusJet3.mul acc (MagnusJet3.genJet 0 true)
    else if g == -1 then MagnusJet3.mul acc (MagnusJet3.genJet 0 false)
    else if g == 2 then MagnusJet3.mul acc (MagnusJet3.genJet 1 true)
    else if g == -2 then MagnusJet3.mul acc (MagnusJet3.genJet 1 false)
    else if g == 3 then MagnusJet3.mul acc (MagnusJet3.genJet 2 true)
    else if g == -3 then MagnusJet3.mul acc (MagnusJet3.genJet 2 false)
    else acc) MagnusJet3.one

/-- **Computable Topological Milnor Triple-Linking Number `μ̄₁₂₃ : BraidWord → ℤ` (`qou-t0hl`):**
Extracts the multilinear `X₁ X₃ X₂` Magnus coefficient of `β(x₂)` (`d3` at `(0, 2, 1)`), which for
any pure zero-linking 3-braid `β(x₂) = ℓ₂ x₂ ℓ₂⁻¹` equals the degree-2 `[X₁, X₃]` coefficient of
the 2nd longitude `ℓ₂` — i.e., Milnor's triple-linking invariant `μ̄(1, 2, 3)`. -/
def magnusMuBar123 (β : BraidWord) : ℤ :=
  MagnusJet3.tenGet (evalMagnusZ (artinBraid β [2])).d3 0 2 1

/-- Non-strange hypercharge functional `Y = B - L = μ̄₁₂₃(β) - sign(writhe β)` defined on **one
unified carrier type `BraidWord`** (`qou-t0hl`). -/
def hyperchargeNonStrange (β : BraidWord) : ℤ :=
  magnusMuBar123 β - leptonNumber β

set_option maxRecDepth 8192 in
/-- **Unconditional Derived Values of `writhe`, Pairwise Magnus Linking, `magnusMuBar123`, and `Y` (`qou-t0hl`):**
Proves by direct computation (`0` assumed hypotheses) on the single carrier `BraidWord`:
1. `writhe` vanishes on `vacuumBraid`, `gluonUnit`, `borromean`, and `antiBorromean`;
2. All `9` degree-`2` Magnus coefficients (`d2`) vanish on `vacuumBraid`, `gluonUnit`, `borromean`,
   and `antiBorromean`, whereas `hopf01 = [1, 1]` has non-zero pairwise linking (`d2 ≠ 0`) and `μ̄₁₂₃ = 0`;
3. `magnusMuBar123 vacuumBraid = 0`, `magnusMuBar123 gluonUnit = 0`,
   `magnusMuBar123 borromean = 1`, and `magnusMuBar123 antiBorromean = -1`;
4. `hyperchargeNonStrange` evaluates to `0` on `vacuumBraid` and `gluonUnit`, `+1` on `borromean`,
   `-1` on `antiBorromean`, and `-1` on `[1]` (`ν_e`) and `[1, 1, 1]` (`e⁻`). -/
theorem derived_writhe_and_magnusMuBar123_values :
    (writhe vacuumBraid = 0 ∧ writhe gluonUnit = 0 ∧
     writhe borromean = 0 ∧ writhe antiBorromean = 0) ∧
    ((evalMagnusZ (artinBraid vacuumBraid [2])).d2 = MagnusJet3.matZero ∧
     (evalMagnusZ (artinBraid gluonUnit [2])).d2 = MagnusJet3.matZero ∧
     (evalMagnusZ (artinBraid borromean [2])).d2 = MagnusJet3.matZero ∧
     (evalMagnusZ (artinBraid antiBorromean [2])).d2 = MagnusJet3.matZero ∧
     (evalMagnusZ (artinBraid hopf01 [2])).d2 ≠ MagnusJet3.matZero) ∧
    (magnusMuBar123 vacuumBraid = 0 ∧
     magnusMuBar123 gluonUnit = 0 ∧
     magnusMuBar123 hopf01 = 0 ∧
     magnusMuBar123 borromean = 1 ∧
     magnusMuBar123 antiBorromean = -1) ∧
    (hyperchargeNonStrange vacuumBraid = 0 ∧
     hyperchargeNonStrange gluonUnit = 0 ∧
     hyperchargeNonStrange borromean = 1 ∧
     hyperchargeNonStrange antiBorromean = -1 ∧
     hyperchargeNonStrange [1] = -1 ∧
     hyperchargeNonStrange [1, 1, 1] = -1) := by
  decide

/-- General non-factoring principle over any codomain `α`: two states on the same carrier `S`
with equal `w` and distinct `I` forbid any factorisation `I = f ∘ w`. -/
theorem equal_writhe_distinct_invariant_forces_non_factoring
    {S α : Type*} (w : S → ℤ) (I : S → α) (s₁ s₂ : S)
    (hw : w s₁ = w s₂) (hI : I s₁ ≠ I s₂) :
    ¬ ∃ f : ℤ → α, ∀ s : S, I s = f (w s) := by
  rintro ⟨f, hf⟩
  apply hI
  rw [hf s₁, hf s₂, hw]

/-- **Unconditional Writhe-Independence Closure (`qou-t0hl`, `0` Assumed Hypotheses):**
1. `(borromean, vacuumBraid)` and `(borromean, gluonUnit)` are **derived** writhe-degenerate
   separating pairs on `BraidWord` (`w = 0` on all three, `μ̄₁₂₃ = 1` vs `0`, `Y = 1` vs `0`),
   eliminating every assumed hypothesis of `SecondCrossingInvariant.baryon_vacuum_separating`;
2. Neither `magnusMuBar123` (`B`) nor `hyperchargeNonStrange` (`Y = B - L`) factors through `writhe`. -/
theorem equal_writhe_distinct_Y_forces_non_factoring :
    (writhe borromean = writhe vacuumBraid ∧ magnusMuBar123 borromean ≠ magnusMuBar123 vacuumBraid) ∧
    (writhe borromean = writhe gluonUnit ∧ magnusMuBar123 borromean ≠ magnusMuBar123 gluonUnit) ∧
    (¬ ∃ f : ℤ → ℤ, ∀ β : BraidWord, magnusMuBar123 β = f (writhe β)) ∧
    (¬ ∃ f : ℤ → ℤ, ∀ β : BraidWord, hyperchargeNonStrange β = f (writhe β)) := by
  have hw_vac : writhe borromean = writhe vacuumBraid := by decide
  have hw_glu : writhe borromean = writhe gluonUnit := by decide
  have hB_vac : magnusMuBar123 borromean ≠ magnusMuBar123 vacuumBraid := by decide
  have hB_glu : magnusMuBar123 borromean ≠ magnusMuBar123 gluonUnit := by decide
  have hY_vac : hyperchargeNonStrange borromean ≠ hyperchargeNonStrange vacuumBraid := by decide
  exact ⟨⟨hw_vac, hB_vac⟩, ⟨hw_glu, hB_glu⟩,
    equal_writhe_distinct_invariant_forces_non_factoring writhe magnusMuBar123 borromean vacuumBraid hw_vac hB_vac,
    equal_writhe_distinct_invariant_forces_non_factoring writhe hyperchargeNonStrange borromean vacuumBraid hw_vac hY_vac⟩

end ArtinMagnusWritheIndependence

/-! ## Section 2 — `qou-v5fp`: Four Statements of the Gluon Operator & Exact Objective Dichotomy -/

section GluonOperatorObjectiveDichotomy

/-- Transitive 3-strand connectedness predicate on `B₃` words: uses both `σ₀^{±1}` (`|g| = 1`,
strands 1–2) and `σ₁^{±1}` (`|g| = 2`, strands 2–3), so no strand is an isolated spectator. -/
def isThreeStrandConnected (β : BraidWord) : Bool :=
  (β.any fun g => g.natAbs == 1) && (β.any fun g => g.natAbs == 2)

/-- Positive-exponent braid word predicate (all letters `> 0`, no inverse crossings). -/
def isPositiveWord (β : BraidWord) : Bool :=
  β.all fun g => decide (0 < g)

/-- Five candidate 3-strand gluon words from `qou-v5fp` (`cr ∈ {0, 1, 2}`):
- `gluonCandId = []` (`1`, `cr = 0, w = 0`, disconnected)
- `gluonCandSigma1 = [2]` (`σ₁`, `cr = 1, w = +1`, strand 1 disconnected)
- `gluonCandSigma0Sq = [1, 1]` (`σ₀²`, `cr = 2, w = +2`, strand 3 disconnected)
- `gluonCandLMinus = [2, 1]` (`L₋ = σ₁ σ₀`, `cr = 2, w = +2`, 3-strand connected, positive)
- `gluonUnit = [1, -2]` (`V = σ₀ σ₁⁻¹`, `cr = 2, w = 0`, 3-strand connected, chiral balanced). -/
def gluonCandId : BraidWord := []
def gluonCandSigma1 : BraidWord := [2]
def gluonCandSigma0Sq : BraidWord := [1, 1]
def gluonCandLMinus : BraidWord := [2, 1]

/-- Combinatorial audit of the five `qou-v5fp` candidates (`cr`, `writhe`, connectedness, positivity). -/
theorem gluon_candidates_combinatorial_table :
    (crossingCount gluonCandId = 0 ∧ writhe gluonCandId = 0 ∧
     isThreeStrandConnected gluonCandId = false) ∧
    (crossingCount gluonCandSigma1 = 1 ∧ writhe gluonCandSigma1 = 1 ∧
     isThreeStrandConnected gluonCandSigma1 = false ∧ isPositiveWord gluonCandSigma1 = true) ∧
    (crossingCount gluonCandSigma0Sq = 2 ∧ writhe gluonCandSigma0Sq = 2 ∧
     isThreeStrandConnected gluonCandSigma0Sq = false ∧ isPositiveWord gluonCandSigma0Sq = true) ∧
    (crossingCount gluonCandLMinus = 2 ∧ writhe gluonCandLMinus = 2 ∧
     isThreeStrandConnected gluonCandLMinus = true ∧ isPositiveWord gluonCandLMinus = true) ∧
    (crossingCount gluonUnit = 2 ∧ writhe gluonUnit = 0 ∧
     isThreeStrandConnected gluonUnit = true ∧ isPositiveWord gluonUnit = false) := by
  decide

/-- Six-basis `H₃(h)` normal form (`[1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀]`) for evaluating Markov traces. -/
@[ext]
structure H3CandNF (R : Type*) where
  c0 : R
  cs0 : R
  cs1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

/-- Normal forms of the five `qou-v5fp` candidate operators in `H₃(h)` (`σ₀² = 1 + h σ₀`,
`V = σ₀ σ₁⁻¹ = σ₀(σ₁ - h) = -h σ₀ + σ₀σ₁`). -/
def nfId {R : Type*} [CommRing R] : H3CandNF R := ⟨1, 0, 0, 0, 0, 0⟩
def nfSigma1 {R : Type*} [CommRing R] : H3CandNF R := ⟨0, 0, 1, 0, 0, 0⟩
def nfSigma0Sq {R : Type*} [CommRing R] (h : R) : H3CandNF R := ⟨1, h, 0, 0, 0, 0⟩
def nfLMinus {R : Type*} [CommRing R] : H3CandNF R := ⟨0, 0, 0, 0, 1, 0⟩
def nfGluonV {R : Type*} [CommRing R] (h : R) : H3CandNF R := ⟨0, -h, 0, 1, 0, 0⟩

/-- `[2]_q²`-cleared live convention-D Markov trace `T_clear(x) = d² tr_{M, z_D}(x)` on `H₃(h)`
where `d = q + qi` and `z_D = q² / d = q³ / (q² + 1)` (`d * z_D = q²`, `d² * z_D² = q⁴`). -/
def clearedConvDTrace {R : Type*} [CommRing R] (q qi h : R) (x : H3CandNF R) : R :=
  let d := q + qi
  x.c0 * d ^ 2 + (x.cs0 + x.cs1) * (d * q ^ 2) + (x.c01 + x.c10) * q ^ 4 +
    x.c010 * (h * q ^ 4 + d * q ^ 2)

/-- **Exact `[CommRing R]` Convention-D Trace Table & `T_clear(σ₀ σ₁⁻¹) = 1` Identity (`qou-v5fp`):**
Over *every* `[CommRing R]` with `q * qi = 1` and `h = q - qi`:
1. `T_clear(V = σ₀ σ₁⁻¹) = 1` (`tr_{M, z_D}(V) = 1 / [2]_q²`, exact constant numerator `1`!);
2. `T_clear(L₋ = σ₁ σ₀) = q⁴`;
3. `T_clear(σ₁) = q³ + q`;
4. `T_clear(1) = (q + qi)²`;
5. `T_clear(σ₀²) = q⁴ + q² + 1 + qi²`. -/
theorem gluon_candidates_cleared_convD_traces {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi) :
    clearedConvDTrace q qi h (nfGluonV h) = 1 ∧
    clearedConvDTrace q qi h nfLMinus = q ^ 4 ∧
    clearedConvDTrace q qi h nfSigma1 = q ^ 3 + q ∧
    clearedConvDTrace q qi h nfId = (q + qi) ^ 2 ∧
    clearedConvDTrace q qi h (nfSigma0Sq h) = q ^ 4 + q ^ 2 + 1 + qi ^ 2 := by
  subst hh
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold clearedConvDTrace nfGluonV
    linear_combination (q * qi + 1) * hUnit
  · unfold clearedConvDTrace nfLMinus; ring
  · unfold clearedConvDTrace nfSigma1
    linear_combination q * hUnit
  · unfold clearedConvDTrace nfId; ring
  · unfold clearedConvDTrace nfSigma0Sq
    linear_combination (1 - q * qi) * hUnit

/-- **Strict Ordering & Four-Objective Disagreement Theorem (`qou-v5fp`, `[IsStrictOrderedRing R]`):**
For every `q, qi ∈ R` (`q * qi = 1`, `h = q - qi`) in the physical regime `1 < q` and `q³ < q² + 1`
(which holds on `1 < q ≤ 7/5`, including the local patch benchmark `q_0 ≈ 1.10997858`):
`0 < T_clear(V) < T_clear(L₋) < T_clear(σ₁) < T_clear(1) < T_clear(σ₀²)`.
Consequently, the four selection rules select **four pairwise-distinct operators**:
- `min cr` over `cr ≥ 0` selects `1` (`cr = 0`);
- `min cr` over non-trivial `cr ≥ 1` selects `σ₁` (`cr = 1`, reducible);
- `min cr` over positive 3-strand connected words selects `L₋ = σ₁ σ₀` (`cr = 2, w = +2`);
- `min |tr_M|` over `cr ≤ 2` (and zero-writhe 3-strand connected chiral `γγ`) uniquely selects
  `V = σ₀ σ₁⁻¹` (`cr = 2, w = 0, T_clear = 1`). -/
theorem gluon_candidates_strict_trace_ordering_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi h : R) (hq1 : 1 < q) (hPlastic : q ^ 3 < q ^ 2 + 1)
    (hUnit : q * qi = 1) (hh : h = q - qi) :
    0 < clearedConvDTrace q qi h (nfGluonV h) ∧
    clearedConvDTrace q qi h (nfGluonV h) < clearedConvDTrace q qi h nfLMinus ∧
    clearedConvDTrace q qi h nfLMinus < clearedConvDTrace q qi h nfSigma1 ∧
    clearedConvDTrace q qi h nfSigma1 < clearedConvDTrace q qi h nfId ∧
    clearedConvDTrace q qi h nfId < clearedConvDTrace q qi h (nfSigma0Sq h) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have htr := gluon_candidates_cleared_convD_traces q qi h hUnit hh
  rw [htr.1, htr.2.1, htr.2.2.1, htr.2.2.2.1, htr.2.2.2.2]
  have hq2_gt1 : 1 < q ^ 2 := by nlinarith
  have hq4_gt1 : 1 < q ^ 4 := by nlinarith
  have h2_3 : q ^ 4 < q ^ 3 + q := by
    have hmul : q * q ^ 3 < q * (q ^ 2 + 1) := mul_lt_mul_of_pos_left hPlastic hq0
    linarith
  have h3_4 : q ^ 3 + q < (q + qi) ^ 2 := by
    have hq2_pos : 0 < q ^ 2 := pow_pos hq0 2
    have hFact : q ^ 2 * ((q + qi) ^ 2 - (q ^ 3 + q)) = (q ^ 2 + 1) * (q ^ 2 + 1 - q ^ 3) := by
      linear_combination (2 * q ^ 2 + q * qi + 1) * hUnit
    have hRhsPos : 0 < (q ^ 2 + 1) * (q ^ 2 + 1 - q ^ 3) :=
      mul_pos (by linarith) (by linarith)
    have hProdPos : 0 < q ^ 2 * ((q + qi) ^ 2 - (q ^ 3 + q)) := by linarith
    rcases le_or_gt ((q + qi) ^ 2 - (q ^ 3 + q)) 0 with hle | hgt
    · exfalso
      have hnp : q ^ 2 * ((q + qi) ^ 2 - (q ^ 3 + q)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hq2_pos.le hle
      linarith
    · linarith
  have h4_5 : (q + qi) ^ 2 < q ^ 4 + q ^ 2 + 1 + qi ^ 2 := by
    have hId : (q ^ 4 + q ^ 2 + 1 + qi ^ 2) - (q + qi) ^ 2 = q ^ 4 - 1 := by
      linear_combination -2 * hUnit
    linarith
  exact ⟨zero_lt_one, hq4_gt1, h2_3, h3_4, h4_5⟩

/-- **Rule-13a Zero-Instance Gluon Selection Objective Premise (`qou-v5fp`, `selected = "none"`):**
Isolates with `0` fabricated instances the definition-level objective choice (`min cr` vs
`min |tr_M|` vs chiral `γγ` power `V^m`) pending molecular `apply_atom_nf` recovery. -/
structure GluonSelectionObjectivePremise (R : Type*) [CommRing R] where
  selectedWord : BraidWord
  selectedNF : H3CandNF R
  h_three_strand_connected : isThreeStrandConnected selectedWord = true
  h_crossing_budget : crossingCount selectedWord ≤ 2

end GluonOperatorObjectiveDichotomy

/-! ## Section 3 — `qou-qhrw` & `qou-db6w`: Root-of-Unity Truncation vs Real-`q` Positivity & Freeze-Out Gap -/

section FreezeOutTruncationDichotomy

/-- Cleared quantum integer `q^{n - 1} [n]_q = ∑_{k=0}^{n-1} q^{2k}` over `[CommRing R]`. -/
def clearedQInt {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 0
  | n + 1 => clearedQInt q n + q ^ (2 * n)

theorem mul_clearedQInt_eq {R : Type*} [CommRing R] (q : R) :
    ∀ n : ℕ, (q ^ 2 - 1) * clearedQInt q n = q ^ (2 * n) - 1
  | 0 => by simp [clearedQInt]
  | n + 1 => by
      simp only [clearedQInt, mul_add, mul_clearedQInt_eq q n]
      rw [pow_add]
      ring

/-- **Cyclotomic Root-of-Unity Hard Algebraic Vanishing (`qou-qhrw`, `[CommRing R]`):**
At any `2N`-th root-of-unity saddle (`ζ^(2N) = 1`) where `ζ² - 1` is not a zero divisor
(`∀ x, (ζ² - 1) * x = 0 → x = 0`, e.g. any integral domain with `ζ² ≠ 1`, including Gavrilik's
`q_n = e^{iπ/(2n-1)}` at `N = 2n - 1` and WRT level `k` at `N = k + 2`), `clearedQInt ζ N = 0`,
annihilating the `N`-th Jones–Wenzl idempotent denominator. -/
theorem root_of_unity_clearedQInt_vanishes {R : Type*} [CommRing R]
    (ζ : R) (N : ℕ) (hRoot : ζ ^ (2 * N) = 1)
    (hReg : ∀ x : R, (ζ ^ 2 - 1) * x = 0 → x = 0) :
    clearedQInt ζ N = 0 := by
  apply hReg
  rw [mul_clearedQInt_eq ζ N, hRoot, sub_self]

/-- **Real-Saddle Strict Positivity & Monotonicity — Option (ii) Scope-(a) Non-Survival (`qou-qhrw`):**
Over *every* `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for *every* `1 < q`:
1. `(n : R) ≤ clearedQInt q n` for all `n : ℕ`;
2. `0 < clearedQInt q (m + 1)` and `clearedQInt q (m + 1) < clearedQInt q (m + 2)` for all `m : ℕ`;
3. `clearedQInt q (m + 1) ≠ 0` for **all** `m : ℕ` — proving that hard algebraic root-of-unity
   vanishing `[N]_q = 0` **cannot hold at any real `q > 1`** (discharging `qou-qhrw`'s either/or
   on branch **(ii)** as a **scope-(a)** result on naive root-of-unity vanishing). -/
theorem real_saddle_clearedQInt_strictly_positive_and_increasing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq1 : 1 < q) :
    (∀ n : ℕ, (n : R) ≤ clearedQInt q n) ∧
    (∀ m : ℕ, 0 < clearedQInt q (m + 1) ∧
      clearedQInt q (m + 1) < clearedQInt q (m + 2) ∧
      clearedQInt q (m + 1) ≠ 0) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hlin : ∀ n : ℕ, (n : R) ≤ clearedQInt q n := by
    intro n
    induction n with
    | zero => simp [clearedQInt]
    | succ k ih =>
        unfold clearedQInt
        have h1pow : (1 : R) ≤ q ^ (2 * k) := one_le_pow₀ hq1.le
        push_cast
        linarith
  refine ⟨hlin, ?_⟩
  intro m
  have hm1 : (1 : R) ≤ ((m + 1 : ℕ) : R) := by
    exact_mod_cast Nat.succ_le_succ (Nat.zero_le m)
  have hpos : 0 < clearedQInt q (m + 1) := by
    have hle := hlin (m + 1)
    linarith
  have hstep : clearedQInt q (m + 1) < clearedQInt q (m + 2) := by
    change clearedQInt q (m + 1) < clearedQInt q (m + 1) + q ^ (2 * (m + 1))
    have hp : 0 < q ^ (2 * (m + 1)) := pow_pos hq0 (2 * (m + 1))
    linarith
  exact ⟨hpos, hstep, ne_of_gt hpos⟩

/-- Cleared column-height `sl_N` Schur–Weyl factor `∏_{c=0}^{r-1} (q^(2N) - q^(2c))` over `[CommRing R]`:
vanishes identically whenever a Young diagram's first-column height `r` exceeds `N` (`r ≥ N + 1`),
at **both** roots of unity and real `q > 1`! -/
def clearedColumnCapFactor {R : Type*} [CommRing R] (N : ℕ) (q : R) : ℕ → R
  | 0 => 1
  | r + 1 => clearedColumnCapFactor N q r * (q ^ (2 * N) - q ^ (2 * r))

theorem clearedColumnCapFactor_eq_zero_of_gt {R : Type*} [CommRing R] (N : ℕ) (q : R) :
    ∀ r : ℕ, N < r → clearedColumnCapFactor N q r = 0
  | 0, h => by omega
  | r + 1, h => by
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp h) with hEq | hLt
      · subst hEq
        simp [clearedColumnCapFactor]
      · simp [clearedColumnCapFactor, clearedColumnCapFactor_eq_zero_of_gt (R := R) N q r hLt]

/-- Geometric action-tail sum `∑_{k=0}^{M-1} qi^(S₀ + k)` for high-action morphisms (`qou-db6w`). -/
def actionTailSum {R : Type*} [CommRing R] (qi : R) (S0 : ℕ) : ℕ → R
  | 0 => 0
  | M + 1 => actionTailSum qi S0 M + qi ^ (S0 + M)

/-- **Smooth Exponential Action Suppression vs Open Hard-Cutoff Premise (`qou-db6w`, `[IsStrictOrderedRing R]`):**
For `1 < q` (`q * qi = 1`):
1. Every high-action Boltzmann/Reeb weight `qi^S = q^{-S}` is strictly positive (`qi^S ≠ 0`, no
   hard finite algebraic cutoff), yet decays strictly monotonically (`qi^(S₂) < qi^(S₁)` for `S₁ < S₂`);
2. Any `M`-step high-action tail above threshold `S₀` satisfies the exact closed-form geometric
   bound `(1 - qi) * actionTailSum qi S0 M = qi^S0 * (1 - qi^M) < qi^S0`. -/
theorem real_saddle_exponential_action_suppression_without_hard_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq1 : 1 < q) (hUnit : q * qi = 1) (S0 M : ℕ) :
    0 < qi ∧ qi < 1 ∧
    (∀ S : ℕ, 0 < qi ^ S) ∧
    (∀ S1 S2 : ℕ, S1 < S2 → qi ^ S2 < qi ^ S1) ∧
    (1 - qi) * actionTailSum qi S0 M = qi ^ S0 * (1 - qi ^ M) ∧
    (1 - qi) * actionTailSum qi S0 M < qi ^ S0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have hqi_lt1 : qi < 1 := by
    have hdiff : 1 - qi = qi * (q - 1) := by linear_combination -hUnit
    have hp : 0 < qi * (q - 1) := mul_pos hqi0 (sub_pos.mpr hq1)
    linarith
  have hGeom : ∀ m : ℕ, (1 - qi) * actionTailSum qi S0 m = qi ^ S0 * (1 - qi ^ m) := by
    intro m
    induction m with
    | zero => simp [actionTailSum]
    | succ k ih =>
        simp only [actionTailSum, mul_add, ih, pow_add, pow_one]
        ring
  have hId := hGeom M
  have hPowPos : 0 < qi ^ S0 * qi ^ M := mul_pos (pow_pos hqi0 S0) (pow_pos hqi0 M)
  refine ⟨hqi0, hqi_lt1, fun S => pow_pos hqi0 S,
    fun S1 S2 hLt => pow_lt_pow_right_of_lt_one₀ hqi0 hqi_lt1 hLt, hId, ?_⟩
  rw [hId]
  linarith

/-- **Rule-13a Zero-Instance Conditional Freeze-Out Premise (`qou-qhrw`, `qou-db6w`, `selected = "none"`):**
Records with `0` fabricated instances the open derivation gap of `qou-db6w` after `qou-qhrw`
branch (ii): since `[n]_q ≥ n > 0` and `q^{-S} > 0` never vanish algebraically at real `q > 1`,
any physical freeze-out of high-action morphisms above an action ceiling `S_max` requires an
explicit non-perturbative / resurgent saddle-transport projector or spectral-gap threshold
`isObservable : ℕ → Bool` (`0` global instances; conditional-proved ≠ premise-established). -/
structure HighActionFreezeOutMechanismPremise (R : Type*) [CommRing R] where
  qParam : R
  actionCeiling : ℕ
  suppressionThreshold : R
  isObservableAction : ℕ → Bool
  h_finite_cutoff : ∀ S : ℕ, actionCeiling < S → isObservableAction S = false

end FreezeOutTruncationDichotomy

end QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy
