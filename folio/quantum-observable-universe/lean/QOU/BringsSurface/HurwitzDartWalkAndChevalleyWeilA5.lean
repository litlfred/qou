import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Data.List.Perm.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Group

/-!
# `QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5`

Stage-`T2` (`[CommRing R]` and finite permutation combinatorics on `Equiv.Perm (Fin 5)`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 ℝ/ℂ`,
`0 classical`, `0 native_decide`) formalization advancing Bring's-surface derivation
closures `qou-pzsi` (+ `qou-gu23`) and `qou-w8es`:

## Part A (`qou-pzsi` + `qou-gu23`) — Explicit Non-Letter-Sum Hurwitz Braid-Monodromy Map to `{5,4}` Cellular Curves & Dart-Walk Embedding Energy

1. **`{5,4}` Klein–Bring cellular dart geometry (`Dart = Equiv.Perm (Fin 5)`, `|S₅| = 120`)**:
   - Right-action vertex rotation `rotS = (1 2 3 4)` (order `4`, `30` degree-4 right-angled
     vertices), edge reversal `flipA = (0 1)` (order `2`, `60` edges), left/right `±π/2`
     pentagonal corner turns `faceL = flipA * rotS` and `faceR = flipA * rotS ^ 3` (order `5`,
     `24` pentagonal faces, `χ = 30 - 60 + 24 = -6`, `g = 4`), and straight hyperbolic
     geodesic continuation `geoStep = flipA * rotS ^ 2` across opposite edges of a degree-4
     right-angled vertex (proved to have **order `6`**, partitioning the `120` darts into
     `20` oriented / `10` unoriented closed right-angled Petrie geodesics with
     `flipA * geoStep * flipA = geoStep⁻¹`).
   - **Global Bellman-certified optimal `{5,4}` cellular dart-walk atlas** `optWalk : Dart → List CellMove`:
     every `g : Dart` is realized by an explicit cellular walk (`optWalk_eval`) satisfying
     Bellman's one-step triangle inequality (`optCost_bellman`), proving by structural
     induction (`optCost_global_minimum`) that `optWalk g` achieves the **global minimum**
     `2 * edges + turnSq` across all finite cellular walks of arbitrary unbounded length.
2. **Artin Hurwitz braid-monodromy action `B₃ ↷ G³` & closed `{5,4}` cellular curves**:
   - Proves exact inverse cancellation (`hurwitzStep_inv`), the Artin Yang–Baxter braid
     relation (`hurwitz_yang_baxter`: `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁` over any `[Group G]`), general
     far commutativity (`hurwitzN_far_comm` for `|i - j| ≥ 2`), and total-monodromy
     preservation (`hurwitzActWord_prod`), guaranteeing that `fullClosedWalk bw τ` closes
     (`d * evalCellWalk (fullClosedWalk bw τ) = d`) on every base dart `d ∈ S₅`.
   - Defines `[CommRing R]`-valued `{5,4}` cellular dart-walk embedding energy
     `hurwitzEnergyR wEdge wTurn bw τ : R`, proves its invariance under all Artin braid
     relations (`hurwitzEnergyR_braid_rel`, `hurwitzEnergyR_cancel`), proves scope-(b)
     blindness of all letter-sum functionals on letter-multiset permutations
     (`letterSumR_perm_eq`), and proves explicit `[CommRing R]` separation across all four
     equal-multiset, equal-writhe twin families (`hurwitzEnergyR_separates_multiset_twins`):
     * `[s1, s0]` vs `[s0, s1]` (`4 * wEdge`),
     * double-Hopf `σ₀² σ₁²` vs prime trefoil `(σ₀ σ₁)²` (`11` edges each, pure corner-turn
       bending gap `2 * wTurn`),
     * `qou-pzsi` 11-letter positive nucleon dressings `NUC9 · σ₁σ₀` vs `NUC9 · σ₀σ₁`
       (`-4 * wEdge + 6 * wTurn`),
     * `qou-pzsi` 8-letter signed-core dressings `(σ₀ σ₁⁻¹)³ · σ₁σ₀` vs `(σ₀ σ₁⁻¹)³ · σ₀σ₁`
       (`2 * wEdge - 2 * wTurn`).
   - Defines the **closed-braid conjugacy-invariant Hurwitz fixed-point trace**
     `hurwitzFixedOn`, proves strict closed-braid Markov conjugacy invariance
     `hurwitzFixedOn S (invWord γ ++ bw ++ γ) = hurwitzFixedOn S bw` via constructive
     `Finset.card_equiv`, and proves that on Bring's punctured `A₄ ⊂ A₅ ⊂ S₅` boundary-holonomy
     fiber `A4PuncturedFiber` (`144` triples with boundary holonomy `M_∂ = (0 1)(2 3) ≠ 1`),
     `a4HurwitzFixedCount` equates conjugate unknot words (`[s1, s0]` and `[s0, s1]` both `= 1`)
     while simultaneously separating all three non-conjugate equal-multiset, equal-writhe
     link pairs at `m = 1` (`24 vs 9`, `4 vs 12`, and `1 vs 9`).

## Part B (`qou-w8es`) — Non-Circular Cellular Hopf–Lefschetz / Wootton–Chevalley–Weil Proof of `H¹(Bring) = 2 W₄`

Directly on Bring's `{5,4}` cellular cochain complex `0 → C⁰(ℤ³⁰) → C¹(ℤ⁶⁰) → C²(ℤ²⁴) → 0`
(with zero analytic Riemann-surface period-matrix input, zero circular Gauss–Manin rank-8
assumption, and zero analytic Lefschetz/Riemann-existence hypothesis):
- Exact oriented cellular traces `cellTraceC0`, `cellTraceC1` (incorporating the `-1`
  orientation reversal when `x⁻¹ g x = flipA`, vanishing identically on `A₅ \ {1}` by
  edge-freeness), `cellTraceC2`, and `cellH1Trace g = 2 - cellTraceC0 g + cellTraceC1 g - cellTraceC2 g`.
- Proves `cellH1Trace g = 2 * psiS5 g` across all `120` elements of `S₅` and
  `cellH1Trace g = 2 * chiW4 g` across all `60` elements of `A₅`, with `∑_{g ∈ A₅} chiW4(g)² = 60 = |A₅|`
  (irreducibility of `W₄` upon restriction from `S₅` to `A₅`).
- Proves over any `[CommRing R]` equipped with a golden-ratio generator `φ : R` (`φ² = φ + 1`,
  witnessed constructively on `GoldenInt = ℤ × ℤ`) the complete 5-irrep `A₅` character
  orthonormality (`1, 3₊, 3₋, 4, 5`, each of squared norm `60 : R`) and exact multiplicity tuple
  `60 · ⟨χ_{H¹}, χ_ρ⟩ = (0, 0, 0, 120, 0)` (`H¹ = 2 W₄`), plus irreducibility of the
  dimension-3 piece `3_{A₄}` upon restriction `W₄|_{A₄} = 1 ⊕ 3_{A₄}` (`∑_{g ∈ A₄} χ₃(g)² = 12 = |A₄|`).

Ref: [chevalley-weil1934], [edge1978], [ohara1991], [broughton-paulhus-wootton2022],
[paulhus-wootton2025], [thiem-vinroot2007], [lewis-vinroot2026], [radhakrishnan2024].
-/

set_option autoImplicit false

namespace QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5

open Equiv Finset

/-! ## Section 1. Bring's `{5,4}` Regular Map Darts, Geodesic Order-6 Step, & Optimal Dart-Walk Atlas -/

/-- Oriented flags / darts of Bring's `{5,4}` regular map (`|S₅| = 120`). -/
abbrev Dart := Perm (Fin 5)

/-- Right-action vertex rotation `S = (1 2 3 4)` of order `4` (`30` degree-4 right-angled vertices). -/
def rotS : Dart := swap 1 2 * swap 2 3 * swap 3 4

/-- Right-action edge reversal involution `A = (0 1)` of order `2` (`60` edges). -/
def flipA : Dart := swap 0 1

/-- `+π/2` pentagonal facial boundary turn `A · S` of order `5` (`24` pentagonal faces).

Convention: the surface is seen from the side on which `S` turns clockwise about a vertex. After
the edge is crossed by `A` the dart points back, so `A · S` is then a left turn and `A · S³` a right
turn. Seen from the other side, left and right are exchanged. -/
def faceL : Dart := flipA * rotS

/-- `-π/2` opposite pentagonal facial boundary turn `A · S³` of order `5`. -/
def faceR : Dart := flipA * (rotS * rotS * rotS)

/-- Straight hyperbolic geodesic continuation `G = A · S²` across opposite edges of a
right-angled degree-4 `{5,4}` vertex (`2 · π/2 = π`, zero corner turn, order `6`). -/
def geoStep : Dart := flipA * (rotS * rotS)

set_option maxRecDepth 100000 in
/-- Orders, reversal symmetry, and Euler characteristic `χ = 30 - 60 + 24 = -6` (`g = 4`)
of the elementary `{5,4}` cellular steps on `Dart = Perm (Fin 5)`. -/
theorem bring54_cellular_step_orders_and_reversal :
    rotS ^ 4 = 1 ∧ rotS ^ 2 ≠ 1 ∧
    flipA ^ 2 = 1 ∧ flipA ≠ 1 ∧
    faceL ^ 5 = 1 ∧ faceL ≠ 1 ∧
    faceR ^ 5 = 1 ∧ faceR ≠ 1 ∧
    geoStep ^ 6 = 1 ∧ geoStep ^ 3 ≠ 1 ∧ geoStep ^ 2 ≠ 1 ∧
    flipA * geoStep * flipA = geoStep⁻¹ ∧
    ((30 : ℤ) - 60 + 24 = -6) ∧ ((2 : ℤ) - 2 * 4 = -6) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide, by decide, by norm_num, by norm_num⟩

/-- Elementary cellular dart transitions on Bring's right-angled `{5,4}` pentagonal map:
each move crosses `1` edge and incurs `0`, `1`, or `4` units of squared `π/2` corner-turn
curvature (`Δθ ∈ {0, ±π/2, π}`). -/
inductive CellMove
  | geo
  | turnL
  | turnR
  | uturn
  deriving DecidableEq, Repr

/-- Group element in `Dart = Perm (Fin 5)` multiplying on the right for an elementary `{5,4}` move. -/
def CellMove.toDart : CellMove → Dart
  | .geo => geoStep
  | .turnL => faceL
  | .turnR => faceR
  | .uturn => flipA

/-- Squared right-angle corner-turn defect `(Δθ / (π/2))² ∈ {0, 1, 4}` of a `{5,4}` move. -/
def CellMove.turnSq : CellMove → ℕ
  | .geo => 0
  | .turnL => 1
  | .turnR => 1
  | .uturn => 4

/-- Canonical integer metric weight `2 * edges + turnSq ∈ {2, 3, 6}` of a single `{5,4}` move. -/
def CellMove.cost (m : CellMove) : ℕ := 2 + m.turnSq

/-- Evaluate a `{5,4}` cellular walk starting from base dart `d` by right multiplication. -/
def evalCellWalkFrom (d : Dart) : List CellMove → Dart
  | [] => d
  | m :: ms => evalCellWalkFrom (d * m.toDart) ms

/-- Evaluate a `{5,4}` cellular walk starting from the identity dart `1`. -/
def evalCellWalk (cw : List CellMove) : Dart := evalCellWalkFrom 1 cw

theorem evalCellWalkFrom_append (cw₁ cw₂ : List CellMove) :
    ∀ d : Dart, evalCellWalkFrom d (cw₁ ++ cw₂) = evalCellWalkFrom (evalCellWalkFrom d cw₁) cw₂ := by
  induction cw₁ with
  | nil => intro d; rfl
  | cons m ms ih => intro d; exact ih (d * m.toDart)

theorem evalCellWalkFrom_mul (cw : List CellMove) :
    ∀ d₁ d₂ : Dart, evalCellWalkFrom (d₁ * d₂) cw = d₁ * evalCellWalkFrom d₂ cw := by
  induction cw with
  | nil => intro d₁ d₂; rfl
  | cons m ms ih =>
      intro d₁ d₂
      simp only [evalCellWalkFrom]
      rw [mul_assoc, ih]

theorem evalCellWalk_append (cw₁ cw₂ : List CellMove) :
    evalCellWalk (cw₁ ++ cw₂) = evalCellWalk cw₁ * evalCellWalk cw₂ := by
  unfold evalCellWalk
  rw [evalCellWalkFrom_append, ← mul_one (evalCellWalkFrom 1 cw₁), evalCellWalkFrom_mul]
  simp [mul_one]

/-- Combinatorial edge count of a `{5,4}` cellular walk. -/
def walkEdges (cw : List CellMove) : ℕ := cw.length

/-- Integrated squared corner-turn bending energy `∑ (Δθ_k / (π/2))²` of a `{5,4}` cellular walk. -/
def walkTurnSq : List CellMove → ℕ
  | [] => 0
  | m :: ms => m.turnSq + walkTurnSq ms

/-- Canonical integer cellular dart-walk cost `2 * walkEdges cw + walkTurnSq cw`. -/
def walkCost : List CellMove → ℕ
  | [] => 0
  | m :: ms => m.cost + walkCost ms

theorem walkEdges_append (cw₁ cw₂ : List CellMove) :
    walkEdges (cw₁ ++ cw₂) = walkEdges cw₁ + walkEdges cw₂ :=
  List.length_append

theorem walkTurnSq_append : ∀ cw₁ cw₂ : List CellMove,
    walkTurnSq (cw₁ ++ cw₂) = walkTurnSq cw₁ + walkTurnSq cw₂
  | [], _ => by simp [walkTurnSq]
  | m :: ms, cw₂ => by
      simp only [List.cons_append, walkTurnSq, walkTurnSq_append ms cw₂, Nat.add_assoc]

/-- `[CommRing R]`-valued `{5,4}` cellular dart-walk energy weighting edge length by `wEdge`
and squared `π/2` corner-turn curvature by `wTurn`. -/
def walkEnergyR {R : Type*} [CommRing R] (wEdge wTurn : R) (cw : List CellMove) : R :=
  (walkEdges cw : R) * wEdge + (walkTurnSq cw : R) * wTurn

theorem walkEnergyR_append {R : Type*} [CommRing R] (wEdge wTurn : R) (cw₁ cw₂ : List CellMove) :
    walkEnergyR wEdge wTurn (cw₁ ++ cw₂) = walkEnergyR wEdge wTurn cw₁ + walkEnergyR wEdge wTurn cw₂ := by
  unfold walkEnergyR
  rw [walkEdges_append, walkTurnSq_append]
  push_cast
  ring

/-- Lehmer index `Perm (Fin 5) → {0, …, 119}` for O(1) lookup into the 120-dart optimal walk atlas. -/
def lehmerCode (g : Dart) : ℕ :=
  let p0 := (g 0).val
  let p1 := (g 1).val
  let p2 := (g 2).val
  let p3 := (g 3).val
  let a0 := p0
  let a1 := p1 - (if p1 > p0 then 1 else 0)
  let a2 := p2 - (if p2 > p0 then 1 else 0) - (if p2 > p1 then 1 else 0)
  let a3 := p3 - (if p3 > p0 then 1 else 0) - (if p3 > p1 then 1 else 0) -
    (if p3 > p2 then 1 else 0)
  ((a0 * 4 + a1) * 3 + a2) * 2 + a3

/-- Exact 120-dart optimal `{5,4}` cellular geodesic-and-turn walk atlas on `S₅` (diameter `5` edges,
maximum cost `13`), certified globally optimal over all unbounded walks below via Bellman's inequality. -/
def optWalkTable : Array (List CellMove) := #[
  [], [.turnR, .geo, .turnR, .turnR], [.turnR, .turnR, .geo, .turnR], [.turnL, .turnR, .turnL], [.turnR, .turnL, .turnR], [.geo, .geo, .geo],
  [.geo, .turnL, .turnL, .turnL], [.geo, .geo, .turnL], [.turnR, .turnL, .turnL], [.uturn, .turnL], [.turnR, .turnR, .geo, .turnL], [.turnL, .turnL, .geo, .geo],
  [.turnR, .geo, .turnR, .geo], [.turnR, .turnL, .geo], [.geo, .geo, .uturn], [.turnL, .geo, .turnL, .geo], [.uturn, .geo], [.turnL, .turnR, .geo],
  [.uturn, .turnR], [.turnR, .turnR, .geo, .geo], [.turnL, .turnR, .turnR], [.geo, .turnR, .turnR, .turnR], [.turnR, .geo, .turnR, .turnL], [.geo, .geo, .turnR],
  [.uturn], [.geo, .turnL, .turnR, .geo], [.geo, .turnR, .turnL, .geo], [.geo, .turnR, .geo, .turnR, .geo], [.geo, .turnL, .geo, .turnL, .geo], [.turnR, .geo, .geo, .turnL],
  [.turnL, .turnR, .turnL, .turnR], [.geo, .geo, .geo, .turnR], [.turnR, .turnL, .turnR, .geo], [.turnL], [.turnL, .turnL, .turnR, .turnL], [.geo, .turnL, .turnR, .turnR],
  [.geo, .turnL, .turnR, .turnL], [.turnR, .turnL, .turnR, .turnR], [.geo, .geo, .geo, .geo], [.geo, .turnR, .turnL, .turnR], [.geo], [.turnL, .turnR, .turnL, .turnL],
  [.turnR], [.geo, .turnR, .turnL, .turnL], [.turnL, .turnR, .turnL, .geo], [.turnR, .turnL, .turnR, .turnL], [.turnR, .turnR, .turnL, .turnR], [.geo, .geo, .geo, .turnL],
  [.turnL, .turnR], [.geo, .geo, .turnL, .uturn], [.geo, .turnR, .turnR], [.geo, .geo, .turnR, .geo, .geo], [.geo, .turnL, .geo, .turnR], [.turnR, .geo, .turnR],
  [.turnR, .turnR, .turnR, .geo], [.turnR, .geo, .geo], [.geo, .turnL, .geo, .turnL], [.turnL, .uturn], [.geo, .turnR, .turnL], [.geo, .geo, .turnL, .turnL],
  [.geo, .geo, .turnL, .turnR], [.geo, .turnL, .geo, .geo], [.turnR, .geo, .turnL], [.geo, .turnR, .uturn], [.turnL, .turnL], [.uturn, .turnL, .turnL],
  [.turnL, .geo], [.geo, .turnR, .geo], [.uturn, .turnL, .geo], [.geo, .turnL, .geo, .uturn], [.geo, .geo, .turnL, .geo], [.turnR, .geo, .uturn],
  [.turnL, .turnL, .geo], [.turnL, .geo, .turnR, .geo], [.geo, .geo], [.turnR, .turnR, .geo], [.geo, .geo, .geo, .geo, .geo], [.turnR, .geo, .turnL, .geo],
  [.turnR, .turnR, .turnL], [.turnL, .turnR, .geo, .turnR], [.uturn, .geo, .geo], [.turnL, .turnL, .turnR], [.geo, .uturn], [.turnR, .turnL, .geo, .turnL],
  [.turnR, .turnL, .geo, .turnR], [.uturn, .geo, .turnR], [.turnL, .turnR, .geo, .geo], [.geo, .turnR], [.turnL, .turnL, .uturn], [.turnR, .turnR, .turnR],
  [.turnL, .turnL, .turnL], [.geo, .turnL], [.turnR, .turnR, .uturn], [.uturn, .geo, .turnL], [.turnR, .turnL, .geo, .geo], [.turnL, .turnR, .geo, .turnL],
  [.geo, .geo, .turnL, .geo, .geo], [.turnL, .geo, .turnL], [.geo, .turnL, .turnL], [.turnR, .turnL], [.geo, .turnR, .geo, .turnL], [.geo, .geo, .turnR, .uturn],
  [.turnR, .uturn], [.geo, .geo, .turnR, .turnR], [.geo, .turnR, .geo, .turnR], [.turnL, .turnL, .turnL, .geo], [.geo, .turnL, .turnR], [.turnL, .geo, .geo],
  [.turnL, .geo, .uturn], [.geo, .turnR, .geo, .uturn], [.geo, .geo, .turnR, .geo], [.geo, .turnL, .geo], [.uturn, .turnR, .geo], [.turnR, .geo],
  [.uturn, .turnR, .turnR], [.geo, .turnL, .uturn], [.turnR, .turnR], [.geo, .turnR, .geo, .geo], [.turnL, .geo, .turnR], [.geo, .geo, .turnR, .turnL]
]

/-- Canonical optimal `{5,4}` cellular walk representing any dart `g ∈ S₅`. -/
def optWalk (g : Dart) : List CellMove := optWalkTable.getD (lehmerCode g) []

/-- Optimal cellular dart-walk cost `2 * edges + turnSq` of `g ∈ S₅`. -/
def optCost (g : Dart) : ℕ := walkCost (optWalk g)

theorem optWalk_one : optWalk 1 = [] := by decide

set_option maxRecDepth 100000 in
/-- **Soundness of the `{5,4}` dart-walk atlas**: every `g ∈ S₅` is reached exactly by `optWalk g`. -/
theorem optWalk_eval : ∀ g : Dart, evalCellWalk (optWalk g) = g := by decide

set_option maxRecDepth 100000 in
/-- **Bellman 1-step triangle inequality** across all `120 × 4 = 480` `(dart, move)` transitions. -/
theorem optCost_bellman : ∀ (g : Dart) (m : CellMove),
    optCost (g * m.toDart) ≤ optCost g + m.cost := by
  intro g m
  revert g
  cases m <;> decide

theorem optCost_le_walkCostFrom : ∀ (cw : List CellMove) (d : Dart),
    optCost (evalCellWalkFrom d cw) ≤ optCost d + walkCost cw
  | [], d => by simp [evalCellWalkFrom, walkCost]
  | m :: ms, d => by
      simp only [evalCellWalkFrom, walkCost]
      calc optCost (evalCellWalkFrom (d * m.toDart) ms)
          ≤ optCost (d * m.toDart) + walkCost ms := optCost_le_walkCostFrom ms (d * m.toDart)
        _ ≤ (optCost d + m.cost) + walkCost ms := Nat.add_le_add_right (optCost_bellman d m) _
        _ = optCost d + (m.cost + walkCost ms) := Nat.add_assoc _ _ _

/-- **Global optimality over all unbounded `{5,4}` cellular walks**: for any dart `g` and any
walk `cw : List CellMove` evaluating to `g`, `optCost g ≤ walkCost cw`. -/
theorem optCost_global_minimum (cw : List CellMove) :
    optCost (evalCellWalk cw) ≤ walkCost cw := by
  have h := optCost_le_walkCostFrom cw 1
  have h0 : optCost 1 = 0 := by simp [optCost, optWalk_one, walkCost]
  rw [h0, Nat.zero_add] at h
  exact h

/-! ## Section 2. Artin's Hurwitz Braid Action `B_n ↷ G^n`, Closed `{5,4}` Curves, & Twin Separation -/

/-- General `n`-strand Hurwitz generator `σ_i` on strand monodromy sequences `ℕ → G`,
proving far commutativity `σ_i σ_j = σ_j σ_i` for `i + 2 ≤ j` over any `[Group G]`. -/
def hurwitzPosSeq {G : Type*} [Group G] (i : ℕ) (τ : ℕ → G) : ℕ → G :=
  fun k =>
    if k = i then τ i * τ (i + 1) * (τ i)⁻¹
    else if k = i + 1 then τ i
    else τ k

/-- **Far commutativity** of Artin's Hurwitz action `B_n ↷ G^n` whenever `i + 2 ≤ j`. -/
theorem hurwitzN_far_comm {G : Type*} [Group G] (i j : ℕ) (hij : i + 2 ≤ j) (τ : ℕ → G) :
    hurwitzPosSeq i (hurwitzPosSeq j τ) = hurwitzPosSeq j (hurwitzPosSeq i τ) := by
  funext k
  have hi1_lt_j : i + 1 < j := Nat.lt_of_lt_of_le (Nat.lt_succ_self (i + 1)) hij
  have hi_lt_i1 : i < i + 1 := Nat.lt_succ_self i
  have hi_lt_j : i < j := Nat.lt_trans hi_lt_i1 hi1_lt_j
  have hij_ne : i ≠ j := Nat.ne_of_lt hi_lt_j
  have hij1_ne : i ≠ j + 1 := Nat.ne_of_lt (Nat.lt_trans hi_lt_j (Nat.lt_succ_self j))
  have hi1j_ne : i + 1 ≠ j := Nat.ne_of_lt hi1_lt_j
  have hi1j1_ne : i + 1 ≠ j + 1 := fun h => hij_ne (Nat.succ.inj h)
  unfold hurwitzPosSeq
  by_cases hki : k = i
  · subst hki
    simp only [↓reduceIte, hij_ne, hij1_ne, hi1j_ne, hi1j1_ne]
  · by_cases hki1 : k = i + 1
    · subst hki1
      simp only [hki, ↓reduceIte, hi1j_ne, hi1j1_ne, hij_ne, hij1_ne]
    · by_cases hkj : k = j
      · subst hkj
        simp only [hki, hki1, ↓reduceIte, Ne.symm hij1_ne, Ne.symm hi1j1_ne]
      · by_cases hkj1 : k = j + 1
        · subst hkj1
          simp only [hki, hki1, hkj, ↓reduceIte, Ne.symm hij_ne, Ne.symm hi1j_ne]
        · simp only [hki, hki1, hkj, hkj1, ↓reduceIte]

/-- Signed Artin braid generators `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹` of `B₃`. -/
inductive BraidGen3
  | s0
  | s0Inv
  | s1
  | s1Inv
  deriving DecidableEq, Repr

/-- Formal inverse of a 3-strand Artin generator. -/
def BraidGen3.inv : BraidGen3 → BraidGen3
  | .s0 => .s0Inv
  | .s0Inv => .s0
  | .s1 => .s1Inv
  | .s1Inv => .s1

@[simp] theorem BraidGen3.inv_inv (g : BraidGen3) : g.inv.inv = g := by
  cases g <;> rfl

/-- Formal inverse of a 3-strand braid word. -/
def invWord (bw : List BraidGen3) : List BraidGen3 :=
  (bw.map BraidGen3.inv).reverse

theorem invWord_invWord (bw : List BraidGen3) : invWord (invWord bw) = bw := by
  simp [invWord, List.map_reverse, List.map_map, Function.comp_def]

/-- Signed exponent sum (writhe) of a 3-strand braid word. -/
def writhe : List BraidGen3 → ℤ
  | [] => 0
  | .s0 :: rest => 1 + writhe rest
  | .s0Inv :: rest => -1 + writhe rest
  | .s1 :: rest => 1 + writhe rest
  | .s1Inv :: rest => -1 + writhe rest

/-- Arbitrary letter-sum functional `E_sum(w) = ∑_{ℓ ∈ w} f(ℓ)` over `[CommRing R]`. -/
def letterSumR {R : Type*} [CommRing R] (f : BraidGen3 → R) : List BraidGen3 → R
  | [] => 0
  | g :: gs => f g + letterSumR f gs

/-- **Scope-(b) letter-sum blindness (`qou-pzsi`)**: every letter-sum functional over any
`[CommRing R]` takes identical values on braid words sharing the same letter multiset. -/
theorem letterSumR_perm_eq {R : Type*} [CommRing R] (f : BraidGen3 → R)
    {w₁ w₂ : List BraidGen3} (hp : w₁.Perm w₂) :
    letterSumR f w₁ = letterSumR f w₂ := by
  induction hp with
  | nil => rfl
  | cons x _ ih => simp only [letterSumR, ih]
  | swap x y l => simp only [letterSumR]; ring
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- Elementary Hurwitz braid-monodromy action `B₃ ↷ G³` over any `[Group G]`. -/
def hurwitzStep {G : Type*} [Group G] : BraidGen3 → G × G × G → G × G × G
  | .s0, (a, b, c) => (a * b * a⁻¹, a, c)
  | .s0Inv, (a, b, c) => (b, b⁻¹ * a * b, c)
  | .s1, (a, b, c) => (a, b * c * b⁻¹, b)
  | .s1Inv, (a, b, c) => (a, c, c⁻¹ * b * c)

/-- Left-to-right braid-word Hurwitz action on `G × G × G`. -/
def hurwitzActWord {G : Type*} [Group G] : List BraidGen3 → G × G × G → G × G × G
  | [], τ => τ
  | g :: gs, τ => hurwitzActWord gs (hurwitzStep g τ)

theorem hurwitzActWord_append {G : Type*} [Group G] (w₁ w₂ : List BraidGen3) :
    ∀ τ : G × G × G, hurwitzActWord (w₁ ++ w₂) τ = hurwitzActWord w₂ (hurwitzActWord w₁ τ) := by
  induction w₁ with
  | nil => intro τ; rfl
  | cons g gs ih => intro τ; exact ih (hurwitzStep g τ)

/-- Exact inverse cancellation `σ_i⁻¹(σ_i(τ)) = τ` and `σ_i(σ_i⁻¹(τ)) = τ` over any `[Group G]`. -/
theorem hurwitzStep_inv {G : Type*} [Group G] (g : BraidGen3) (τ : G × G × G) :
    hurwitzStep g.inv (hurwitzStep g τ) = τ := by
  rcases τ with ⟨a, b, c⟩
  cases g <;> exact Prod.ext (by simp [BraidGen3.inv, hurwitzStep, mul_assoc])
    (Prod.ext (by simp [BraidGen3.inv, hurwitzStep, mul_assoc])
      (by simp [BraidGen3.inv, hurwitzStep, mul_assoc]))

theorem hurwitzStep_inv_left {G : Type*} [Group G] (g : BraidGen3) (τ : G × G × G) :
    hurwitzStep g (hurwitzStep g.inv τ) = τ := by
  have h := hurwitzStep_inv g.inv τ
  rw [BraidGen3.inv_inv] at h
  exact h

theorem hurwitzActWord_right_inv {G : Type*} [Group G] :
    ∀ (bw : List BraidGen3) (τ : G × G × G), hurwitzActWord (bw ++ invWord bw) τ = τ
  | [], τ => rfl
  | g :: gs, τ => by
      have hassoc : (g :: gs) ++ invWord (g :: gs) = g :: ((gs ++ invWord gs) ++ [g.inv]) := by
        simp [invWord, List.append_assoc]
      rw [hassoc]
      simp only [hurwitzActWord, hurwitzActWord_append, hurwitzActWord_right_inv gs]
      exact hurwitzStep_inv g τ

theorem hurwitzActWord_left_inv {G : Type*} [Group G] (bw : List BraidGen3) (τ : G × G × G) :
    hurwitzActWord (invWord bw ++ bw) τ = τ := by
  have h := hurwitzActWord_right_inv (invWord bw) τ
  rw [invWord_invWord] at h
  exact h

/-- **Artin Yang–Baxter braid relation** `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁` on `G × G × G` over any `[Group G]`. -/
theorem hurwitz_yang_baxter {G : Type*} [Group G] (τ : G × G × G) :
    hurwitzActWord [.s0, .s1, .s0] τ = hurwitzActWord [.s1, .s0, .s1] τ := by
  rcases τ with ⟨a, b, c⟩
  exact Prod.ext (by dsimp [hurwitzActWord, hurwitzStep]; group) (Prod.ext rfl rfl)

/-- **Total-monodromy boundary invariant** `a · b · c` preserved by every braid word in `B₃`. -/
theorem hurwitzStep_prod {G : Type*} [Group G] (g : BraidGen3) (τ : G × G × G) :
    let τ' := hurwitzStep g τ
    τ'.1 * τ'.2.1 * τ'.2.2 = τ.1 * τ.2.1 * τ.2.2 := by
  rcases τ with ⟨a, b, c⟩
  cases g <;> simp only [hurwitzStep] <;> group

theorem hurwitzActWord_prod {G : Type*} [Group G] :
    ∀ (bw : List BraidGen3) (τ : G × G × G),
      let τ' := hurwitzActWord bw τ
      τ'.1 * τ'.2.1 * τ'.2.2 = τ.1 * τ.2.1 * τ.2.2
  | [], _ => rfl
  | g :: gs, τ => (hurwitzActWord_prod gs (hurwitzStep g τ)).trans (hurwitzStep_prod g τ)

/-- Explicit closed `{5,4}` cellular dart-walk mapped from any 3-strand braid word `bw` and
Hurwitz monodromy triple `τ ∈ S₅³` (appending the boundary-return leg `(h₀ h₁ h₂)⁻¹`, which is
empty `[]` whenever `τ` is a Belyi triple `τ₁ τ₂ τ₃ = 1`). -/
def fullClosedWalk (bw : List BraidGen3) (τ : Dart × Dart × Dart) : List CellMove :=
  let (h₀, h₁, h₂) := hurwitzActWord bw τ
  optWalk h₀ ++ optWalk h₁ ++ optWalk h₂ ++ optWalk (h₀ * h₁ * h₂)⁻¹

/-- **Exact cellular closure on Bring's `{5,4}` map**: for every base dart `d ∈ S₅`, every braid
word `bw`, and every Hurwitz triple `τ`, traversing `fullClosedWalk bw τ` returns to `d`. -/
theorem fullClosedWalk_closes_on_every_dart (d : Dart) (bw : List BraidGen3)
    (τ : Dart × Dart × Dart) :
    evalCellWalkFrom d (fullClosedWalk bw τ) = d := by
  have hmul : evalCellWalkFrom d (fullClosedWalk bw τ) =
      d * evalCellWalk (fullClosedWalk bw τ) := by
    unfold evalCellWalk
    rw [← mul_one d, evalCellWalkFrom_mul]
    simp [mul_one]
  rw [hmul]
  unfold fullClosedWalk
  rcases hurwitzActWord bw τ with ⟨h₀, h₁, h₂⟩
  simp only [evalCellWalk_append, optWalk_eval]
  group

/-- **`[CommRing R]`-valued Bring `{5,4}` cellular dart-walk embedding energy** `E_Bring(bw; τ)`. -/
def hurwitzEnergyR {R : Type*} [CommRing R] (wEdge wTurn : R)
    (bw : List BraidGen3) (τ : Dart × Dart × Dart) : R :=
  walkEnergyR wEdge wTurn (fullClosedWalk bw τ)

/-- `hurwitzEnergyR` respects free-group inverse cancellation inside any braid word. -/
theorem hurwitzEnergyR_cancel {R : Type*} [CommRing R] (wEdge wTurn : R)
    (u v : List BraidGen3) (g : BraidGen3) (τ : Dart × Dart × Dart) :
    hurwitzEnergyR wEdge wTurn (u ++ [g, g.inv] ++ v) τ =
      hurwitzEnergyR wEdge wTurn (u ++ v) τ := by
  unfold hurwitzEnergyR fullClosedWalk
  have hact : hurwitzActWord (u ++ [g, g.inv] ++ v) τ = hurwitzActWord (u ++ v) τ := by
    simp only [hurwitzActWord_append, hurwitzActWord, hurwitzStep_inv]
  rw [hact]

/-- `hurwitzEnergyR` respects the Artin braid relation `σ₀ σ₁ σ₀ = σ₁ σ₀ σ₁` inside any braid word. -/
theorem hurwitzEnergyR_braid_rel {R : Type*} [CommRing R] (wEdge wTurn : R)
    (u v : List BraidGen3) (τ : Dart × Dart × Dart) :
    hurwitzEnergyR wEdge wTurn (u ++ [.s0, .s1, .s0] ++ v) τ =
      hurwitzEnergyR wEdge wTurn (u ++ [.s1, .s0, .s1] ++ v) τ := by
  unfold hurwitzEnergyR fullClosedWalk
  have hact : hurwitzActWord (u ++ [.s0, .s1, .s0] ++ v) τ =
      hurwitzActWord (u ++ [.s1, .s0, .s1] ++ v) τ := by
    simp only [hurwitzActWord_append, hurwitz_yang_baxter]
  rw [hact]

/-- Canonical `{5,4}` Belyi monodromy triple `τ_Bring = (A, S, (A · S)⁻¹)` of orders `(2, 4, 5)`
with `τ₁ τ₂ τ₃ = 1` and `⟨τ₁, τ₂, τ₃⟩ = S₅`. -/
def tauBring : Dart × Dart × Dart := (flipA, rotS, faceL⁻¹)

set_option maxRecDepth 100000 in
theorem tauBring_belyi :
    tauBring.1 ^ 2 = 1 ∧ tauBring.2.1 ^ 4 = 1 ∧ tauBring.2.1 ^ 2 ≠ 1 ∧
    tauBring.2.2 ^ 5 = 1 ∧ tauBring.1 * tauBring.2.1 * tauBring.2.2 = 1 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- The four equal-multiset, equal-writhe twin families from `qou-pzsi`:
1. Open 2-letter twins `[s1, s0]` vs `[s0, s1]` (writhe `+2`);
2. Non-conjugate 4-letter links `σ₀² σ₁²` (3-component double-Hopf) vs `(σ₀ σ₁)²` (prime trefoil, writhe `+4`);
3. `qou-pzsi` 11-letter positive nucleon dressings `NUC9 · σ₁σ₀` vs `NUC9 · σ₀σ₁` (writhe `+11`);
4. `qou-pzsi` 8-letter signed-core nucleon dressings `(σ₀ σ₁⁻¹)³ · σ₁σ₀` vs `(σ₀ σ₁⁻¹)³ · σ₀σ₁` (writhe `+2`). -/
def wOpenA : List BraidGen3 := [.s1, .s0]
def wOpenB : List BraidGen3 := [.s0, .s1]

def wDoubleHopf : List BraidGen3 := [.s0, .s0, .s1, .s1]
def wTrefoil4 : List BraidGen3 := [.s0, .s1, .s0, .s1]

def nuc9Pos : List BraidGen3 := [.s0, .s1, .s0, .s1, .s0, .s1, .s0, .s0, .s1]
def nuc11PosA : List BraidGen3 := nuc9Pos ++ [.s1, .s0]
def nuc11PosB : List BraidGen3 := nuc9Pos ++ [.s0, .s1]

def signedCore6 : List BraidGen3 := [.s0, .s1Inv, .s0, .s1Inv, .s0, .s1Inv]
def signedCore8A : List BraidGen3 := signedCore6 ++ [.s1, .s0]
def signedCore8B : List BraidGen3 := signedCore6 ++ [.s0, .s1]

theorem twin_families_share_multiset_and_writhe :
    wOpenA.Perm wOpenB ∧ writhe wOpenA = writhe wOpenB ∧
    wDoubleHopf.Perm wTrefoil4 ∧ writhe wDoubleHopf = writhe wTrefoil4 ∧
    nuc11PosA.Perm nuc11PosB ∧ writhe nuc11PosA = writhe nuc11PosB ∧
    signedCore8A.Perm signedCore8B ∧ writhe signedCore8A = writhe signedCore8B := by
  have hpOpen : wOpenA.Perm wOpenB := List.Perm.swap BraidGen3.s0 BraidGen3.s1 []
  have hp4 : wDoubleHopf.Perm wTrefoil4 :=
    List.Perm.cons BraidGen3.s0 (List.Perm.swap BraidGen3.s1 BraidGen3.s0 [BraidGen3.s1])
  refine ⟨hpOpen, by decide, hp4, by decide,
    hpOpen.append_left nuc9Pos, by decide,
    hpOpen.append_left signedCore6, by decide⟩

set_option maxRecDepth 100000 in
/-- Exact `(edges, turnSq)` evaluation of `fullClosedWalk` on `tauBring` across all four twin pairs. -/
theorem twin_families_cellular_counts :
    (walkEdges (fullClosedWalk wOpenA tauBring), walkTurnSq (fullClosedWalk wOpenA tauBring)) = (8, 10) ∧
    (walkEdges (fullClosedWalk wOpenB tauBring), walkTurnSq (fullClosedWalk wOpenB tauBring)) = (4, 10) ∧
    (walkEdges (fullClosedWalk wDoubleHopf tauBring), walkTurnSq (fullClosedWalk wDoubleHopf tauBring)) = (11, 11) ∧
    (walkEdges (fullClosedWalk wTrefoil4 tauBring), walkTurnSq (fullClosedWalk wTrefoil4 tauBring)) = (11, 9) ∧
    (walkEdges (fullClosedWalk nuc11PosA tauBring), walkTurnSq (fullClosedWalk nuc11PosA tauBring)) = (9, 13) ∧
    (walkEdges (fullClosedWalk nuc11PosB tauBring), walkTurnSq (fullClosedWalk nuc11PosB tauBring)) = (13, 7) ∧
    (walkEdges (fullClosedWalk signedCore8A tauBring), walkTurnSq (fullClosedWalk signedCore8A tauBring)) = (12, 8) ∧
    (walkEdges (fullClosedWalk signedCore8B tauBring), walkTurnSq (fullClosedWalk signedCore8B tauBring)) = (10, 10) := by
  decide

/-- **`[CommRing R]` Twin-Separation Theorem (`qou-pzsi`)**: while every letter-sum functional
ties all four twin pairs identically (`letterSumR_perm_eq`), Bring's `{5,4}` Hurwitz dart-walk
energy separates every pair over any `[CommRing R]`, including a **pure corner-turn curvature
separation `2 * wTurn` at identical 11-edge combinatorial length** between `σ₀² σ₁²` and `(σ₀ σ₁)²`. -/
theorem hurwitzEnergyR_separates_multiset_twins {R : Type*} [CommRing R] (wEdge wTurn : R) :
    hurwitzEnergyR wEdge wTurn wOpenA tauBring -
      hurwitzEnergyR wEdge wTurn wOpenB tauBring = 4 * wEdge ∧
    hurwitzEnergyR wEdge wTurn wDoubleHopf tauBring -
      hurwitzEnergyR wEdge wTurn wTrefoil4 tauBring = 2 * wTurn ∧
    hurwitzEnergyR wEdge wTurn nuc11PosA tauBring -
      hurwitzEnergyR wEdge wTurn nuc11PosB tauBring = -4 * wEdge + 6 * wTurn ∧
    hurwitzEnergyR wEdge wTurn signedCore8A tauBring -
      hurwitzEnergyR wEdge wTurn signedCore8B tauBring = 2 * wEdge - 2 * wTurn := by
  rcases twin_families_cellular_counts with
    ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold hurwitzEnergyR walkEnergyR
  simp only [Prod.mk.injEq] at h1 h2 h3 h4 h5 h6 h7 h8
  rw [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2, h4.1, h4.2, h5.1, h5.2, h6.1, h6.2, h7.1, h7.2, h8.1, h8.2]
  push_cast
  refine ⟨by ring, by ring, by ring, by ring⟩

/-! ## Section 3. Closed-Braid Conjugacy-Invariant Hurwitz Trace & Simultaneous Link Separation -/

/-- Constructive permutation of `G × G × G` induced by any braid word `γ ∈ B₃`. -/
def hurwitzEquiv {G : Type*} [Group G] (γ : List BraidGen3) : (G × G × G) ≃ (G × G × G) where
  toFun := hurwitzActWord γ
  invFun := hurwitzActWord (invWord γ)
  left_inv τ := by rw [← hurwitzActWord_append, hurwitzActWord_right_inv]
  right_inv τ := by rw [← hurwitzActWord_append, hurwitzActWord_left_inv]

/-- Hurwitz fixed-point count on any finite subset `S ⊆ G × G × G`. -/
def hurwitzFixedOn {G : Type*} [Group G] [DecidableEq G]
    (S : Finset (G × G × G)) (bw : List BraidGen3) : ℕ :=
  (S.filter fun τ => hurwitzActWord bw τ = τ).card

theorem mem_invariant_of_word {G : Type*} [Group G]
    {S : Finset (G × G × G)}
    (hS : ∀ g : BraidGen3, ∀ τ ∈ S, hurwitzStep g τ ∈ S) :
    ∀ (w : List BraidGen3) {τ : G × G × G}, τ ∈ S → hurwitzActWord w τ ∈ S
  | [], _, hτ => hτ
  | g :: gs, _, hτ => mem_invariant_of_word hS gs (hS g _ hτ)

/-- **Closed-braid Markov conjugacy invariance**: on any `B₃`-invariant finite Hurwitz set `S`,
`hurwitzFixedOn S` is strictly invariant under `bw ↦ γ⁻¹ · bw · γ` for every `γ ∈ B₃`. -/
theorem hurwitzFixedOn_conj_invariant {G : Type*} [Group G] [DecidableEq G]
    (S : Finset (G × G × G))
    (hS : ∀ g : BraidGen3, ∀ τ ∈ S, hurwitzStep g τ ∈ S)
    (γ bw : List BraidGen3) :
    hurwitzFixedOn S (invWord γ ++ bw ++ γ) = hurwitzFixedOn S bw := by
  unfold hurwitzFixedOn
  refine Finset.card_equiv (hurwitzEquiv (invWord γ)) fun τ => ?_
  simp only [Finset.mem_filter, hurwitzEquiv, Equiv.coe_fn_mk]
  constructor
  · rintro ⟨hτS, hfix⟩
    refine ⟨mem_invariant_of_word hS (invWord γ) hτS, ?_⟩
    have h1 : hurwitzActWord (invWord γ ++ bw ++ γ) τ =
        hurwitzActWord γ (hurwitzActWord bw (hurwitzActWord (invWord γ) τ)) := by
      simp only [hurwitzActWord_append]
    rw [h1] at hfix
    have h2 := congrArg (hurwitzActWord (invWord γ)) hfix
    rw [← hurwitzActWord_append, hurwitzActWord_right_inv] at h2
    exact h2
  · rintro ⟨hinvS, hfix⟩
    have hτS : τ ∈ S := by
      have hm := mem_invariant_of_word hS γ hinvS
      rw [← hurwitzActWord_append, hurwitzActWord_left_inv] at hm
      exact hm
    refine ⟨hτS, ?_⟩
    simp only [hurwitzActWord_append, hfix]
    rw [← hurwitzActWord_append, hurwitzActWord_left_inv]

/-- Tetrahedral flavor subgroup `A₄ = {g ∈ A₅ : g(4) = 4} ⊂ A₅ ⊂ S₅ = Dart` (`|A₄| = 12`). -/
def A4Set : Finset Dart :=
  univ.filter fun g : Dart => Perm.sign g = 1 ∧ g 4 = 4

/-- Non-trivial boundary puncture holonomy `M_∂ = (0 1)(2 3) ∈ A₄ \ {1}` of order `2`. -/
def boundaryHolonomyA4 : Dart := swap 0 1 * swap 2 3

/-- The 144-element punctured `A₄` Hurwitz fiber `{(a, b, c) ∈ A₄³ : a b c = M_∂}` constructed
via duplicate-free `Finset.map`. -/
def A4PuncturedFiber : Finset (Dart × Dart × Dart) :=
  (A4Set ×ˢ A4Set).map
    ⟨fun p => (p.1, p.2, (p.1 * p.2)⁻¹ * boundaryHolonomyA4),
     show Function.Injective
         (fun p : Dart × Dart => (p.1, p.2, (p.1 * p.2)⁻¹ * boundaryHolonomyA4)) from
       fun p q h => by
       cases p
       cases q
       simp only [Prod.mk.injEq] at h
       exact Prod.ext h.1 h.2.1⟩

private theorem mem_a4Set_iff (g : Dart) : g ∈ A4Set ↔ Perm.sign g = 1 ∧ g 4 = 4 := by
  simp [A4Set]

private theorem a4Set_mul {a b : Dart} (ha : a ∈ A4Set) (hb : b ∈ A4Set) : a * b ∈ A4Set := by
  rw [mem_a4Set_iff] at ha hb ⊢
  refine ⟨?_, ?_⟩
  · rw [Perm.sign_mul, ha.1, hb.1, mul_one]
  · simp [Perm.mul_apply, hb.2, ha.2]

private theorem a4Set_inv {a : Dart} (ha : a ∈ A4Set) : a⁻¹ ∈ A4Set := by
  rw [mem_a4Set_iff] at ha ⊢
  refine ⟨?_, ?_⟩
  · rw [Perm.sign_inv, ha.1]
  · have h : a⁻¹ (a 4) = 4 := Equiv.symm_apply_apply a 4
    rwa [ha.2] at h

private theorem boundaryHolonomyA4_mem : boundaryHolonomyA4 ∈ A4Set := by
  decide

private theorem mem_a4PuncturedFiber_iff (τ : Dart × Dart × Dart) :
    τ ∈ A4PuncturedFiber ↔
      τ.1 ∈ A4Set ∧ τ.2.1 ∈ A4Set ∧ τ.1 * τ.2.1 * τ.2.2 = boundaryHolonomyA4 := by
  rcases τ with ⟨a, b, c⟩
  simp only [A4PuncturedFiber, Finset.mem_map, Finset.mem_product, Function.Embedding.coeFn_mk,
    Prod.mk.injEq, Prod.exists]
  constructor
  · rintro ⟨a', b', ⟨ha', hb'⟩, rfl, rfl, rfl⟩
    refine ⟨ha', hb', ?_⟩
    group
  · rintro ⟨ha, hb, habc⟩
    refine ⟨a, b, ⟨ha, hb⟩, rfl, rfl, ?_⟩
    calc
      (a * b)⁻¹ * boundaryHolonomyA4 = (a * b)⁻¹ * (a * b * c) := by rw [← habc]
      _ = c := by group

set_option maxRecDepth 100000 in
theorem a4PuncturedFiber_card_and_invariant :
    A4Set.card = 12 ∧ A4PuncturedFiber.card = 144 ∧
    ∀ g : BraidGen3, ∀ τ ∈ A4PuncturedFiber, hurwitzStep g τ ∈ A4PuncturedFiber := by
  have hcard12 : A4Set.card = 12 := by decide
  have hcard144 : A4PuncturedFiber.card = 144 := by
    simp [A4PuncturedFiber, Finset.card_map, Finset.card_product, hcard12]
  refine ⟨hcard12, hcard144, ?_⟩
  intro g τ hτ
  rw [mem_a4PuncturedFiber_iff] at hτ ⊢
  rcases τ with ⟨a, b, c⟩
  rcases hτ with ⟨ha, hb, habc⟩
  have hc : c ∈ A4Set := by
    have hceq : c = (a * b)⁻¹ * boundaryHolonomyA4 := by
      calc
        c = (a * b)⁻¹ * (a * b * c) := by group
        _ = (a * b)⁻¹ * boundaryHolonomyA4 := by rw [habc]
    rw [hceq]
    exact a4Set_mul (a4Set_inv (a4Set_mul ha hb)) boundaryHolonomyA4_mem
  have hprod := hurwitzStep_prod g (a, b, c)
  dsimp at hprod
  rw [habc] at hprod
  cases g with
  | s0 =>
      exact ⟨a4Set_mul (a4Set_mul ha hb) (a4Set_inv ha), ha, hprod⟩
  | s0Inv =>
      exact ⟨hb, a4Set_mul (a4Set_mul (a4Set_inv hb) ha) hb, hprod⟩
  | s1 =>
      exact ⟨ha, a4Set_mul (a4Set_mul hb hc) (a4Set_inv hb), hprod⟩
  | s1Inv =>
      exact ⟨ha, hc, hprod⟩

/-- Canonical closed-braid conjugacy-invariant Hurwitz fixed-point functional on Bring's
punctured `A₄ ⊂ S₅` fiber (`144` triples). -/
def a4HurwitzFixedCount (bw : List BraidGen3) : ℕ :=
  hurwitzFixedOn A4PuncturedFiber bw

theorem a4HurwitzFixedCount_conj_invariant (γ bw : List BraidGen3) :
    a4HurwitzFixedCount (invWord γ ++ bw ++ γ) = a4HurwitzFixedCount bw :=
  hurwitzFixedOn_conj_invariant A4PuncturedFiber a4PuncturedFiber_card_and_invariant.2.2 γ bw

private def packDart (g : Dart) : ℕ :=
  (g 0).val + 5 * ((g 1).val + 5 * ((g 2).val + 5 * ((g 3).val + 5 * (g 4).val)))

private def slotPacked (u : ℕ) : ℕ → ℕ
  | 0 => u % 5
  | 1 => (u / 5) % 5
  | 2 => (u / 25) % 5
  | 3 => (u / 125) % 5
  | _ => (u / 625) % 5

private theorem slotPacked_packDart (g : Dart) (i : Fin 5) :
    slotPacked (packDart g) i.val = (g i).val := by
  have h0 := (g 0).isLt
  have h1 := (g 1).isLt
  have h2 := (g 2).isLt
  have h3 := (g 3).isLt
  have h4 := (g 4).isLt
  rcases i with ⟨i, hi⟩
  match i with
  | 0 => show slotPacked (packDart g) 0 = (g 0).val; simp only [slotPacked, packDart]; omega
  | 1 => show slotPacked (packDart g) 1 = (g 1).val; simp only [slotPacked, packDart]; omega
  | 2 => show slotPacked (packDart g) 2 = (g 2).val; simp only [slotPacked, packDart]; omega
  | 3 => show slotPacked (packDart g) 3 = (g 3).val; simp only [slotPacked, packDart]; omega
  | 4 => show slotPacked (packDart g) 4 = (g 4).val; simp only [slotPacked, packDart]; omega
  | n + 5 => omega

private theorem packDart_inj {g₁ g₂ : Dart} (h : packDart g₁ = packDart g₂) : g₁ = g₂ := by
  ext i
  have hs := congrArg (fun u => slotPacked u i.val) h
  simpa only [slotPacked_packDart] using hs

private def mulPacked (u v : ℕ) : ℕ :=
  slotPacked u (v % 5) +
    5 * (slotPacked u ((v / 5) % 5) +
      5 * (slotPacked u ((v / 25) % 5) +
        5 * (slotPacked u ((v / 125) % 5) +
          5 * slotPacked u ((v / 625) % 5))))

private theorem packDart_mul (g₁ g₂ : Dart) :
    packDart (g₁ * g₂) = mulPacked (packDart g₁) (packDart g₂) := by
  have s0 : (packDart g₂) % 5 = (g₂ 0).val := slotPacked_packDart g₂ 0
  have s1 : (packDart g₂ / 5) % 5 = (g₂ 1).val := slotPacked_packDart g₂ 1
  have s2 : (packDart g₂ / 25) % 5 = (g₂ 2).val := slotPacked_packDart g₂ 2
  have s3 : (packDart g₂ / 125) % 5 = (g₂ 3).val := slotPacked_packDart g₂ 3
  have s4 : (packDart g₂ / 625) % 5 = (g₂ 4).val := slotPacked_packDart g₂ 4
  unfold mulPacked
  rw [s0, s1, s2, s3, s4,
    slotPacked_packDart g₁ (g₂ 0),
    slotPacked_packDart g₁ (g₂ 1),
    slotPacked_packDart g₁ (g₂ 2),
    slotPacked_packDart g₁ (g₂ 3),
    slotPacked_packDart g₁ (g₂ 4)]
  rfl

private def invSlotPacked (u t : ℕ) : ℕ :=
  if u % 5 == t then 0
  else if (u / 5) % 5 == t then 1
  else if (u / 25) % 5 == t then 2
  else if (u / 125) % 5 == t then 3
  else 4

private def invPacked (u : ℕ) : ℕ :=
  invSlotPacked u 0 +
    5 * (invSlotPacked u 1 +
      5 * (invSlotPacked u 2 +
        5 * (invSlotPacked u 3 + 5 * invSlotPacked u 4)))

set_option maxRecDepth 100000 in
private theorem packDart_inv : ∀ g : Dart, packDart g⁻¹ = invPacked (packDart g) := by
  decide

private def packTriple (τ : Dart × Dart × Dart) : ℕ × ℕ × ℕ :=
  (packDart τ.1, packDart τ.2.1, packDart τ.2.2)

private def packTripleEmb : (Dart × Dart × Dart) ↪ (ℕ × ℕ × ℕ) where
  toFun := packTriple
  inj' τ₁ τ₂ h := by
    rcases τ₁ with ⟨a₁, b₁, c₁⟩
    rcases τ₂ with ⟨a₂, b₂, c₂⟩
    simp only [packTriple, Prod.mk.injEq] at h
    exact Prod.ext (packDart_inj h.1) (Prod.ext (packDart_inj h.2.1) (packDart_inj h.2.2))

private def hurwitzStepPacked : BraidGen3 → ℕ × ℕ × ℕ → ℕ × ℕ × ℕ
  | .s0, (a, b, c) => (mulPacked (mulPacked a b) (invPacked a), a, c)
  | .s0Inv, (a, b, c) => (b, mulPacked (mulPacked (invPacked b) a) b, c)
  | .s1, (a, b, c) => (a, mulPacked (mulPacked b c) (invPacked b), b)
  | .s1Inv, (a, b, c) => (a, c, mulPacked (mulPacked (invPacked c) b) c)

private theorem packTriple_hurwitzStep (g : BraidGen3) (τ : Dart × Dart × Dart) :
    packTriple (hurwitzStep g τ) = hurwitzStepPacked g (packTriple τ) := by
  rcases τ with ⟨a, b, c⟩
  cases g <;> simp only [hurwitzStep, hurwitzStepPacked, packTriple, packDart_mul, packDart_inv]

private def hurwitzActPacked : List BraidGen3 → ℕ × ℕ × ℕ → ℕ × ℕ × ℕ
  | [], t => t
  | g :: gs, t => hurwitzActPacked gs (hurwitzStepPacked g t)

private theorem packTriple_hurwitzActWord :
    ∀ (bw : List BraidGen3) (τ : Dart × Dart × Dart),
      packTriple (hurwitzActWord bw τ) = hurwitzActPacked bw (packTriple τ)
  | [], _ => rfl
  | g :: gs, τ => by
      simp only [hurwitzActWord, hurwitzActPacked, ← packTriple_hurwitzStep]
      exact packTriple_hurwitzActWord gs (hurwitzStep g τ)

private def a4PackedFiber : Finset (ℕ × ℕ × ℕ) :=
  A4PuncturedFiber.map packTripleEmb

private theorem a4HurwitzFixedCount_eq_packed (bw : List BraidGen3) :
    a4HurwitzFixedCount bw =
      (a4PackedFiber.filter fun t => hurwitzActPacked bw t = t).card := by
  unfold a4HurwitzFixedCount hurwitzFixedOn a4PackedFiber
  rw [Finset.filter_map, Finset.card_map]
  congr 1
  ext τ
  rw [Finset.mem_filter, Finset.mem_filter]
  constructor
  · rintro ⟨hτ, hfix⟩
    exact ⟨hτ, show hurwitzActPacked bw (packTriple τ) = packTriple τ by
      rw [← packTriple_hurwitzActWord, hfix]⟩
  · rintro ⟨hτ, hfix⟩
    change hurwitzActPacked bw (packTriple τ) = packTriple τ at hfix
    rw [← packTriple_hurwitzActWord] at hfix
    exact ⟨hτ, packTripleEmb.inj' hfix⟩

set_option maxHeartbeats 800000 in
set_option maxRecDepth 100000 in
/-- **Simultaneous closed-braid link separation at `m = 1` (`qou-pzsi`)**:
`a4HurwitzFixedCount` assigns identical value `1` to the conjugate unknot words `[s1, s0]` and
`[s0, s1]`, while strictly separating all three non-conjugate equal-multiset, equal-writhe twin
families: `σ₀² σ₁²` (`24`) vs `(σ₀ σ₁)²` (`9`), positive `NUC9 · σ₁σ₀` (`4`) vs `NUC9 · σ₀σ₁` (`12`),
and signed `(σ₀ σ₁⁻¹)³ · σ₁σ₀` (`1`) vs `(σ₀ σ₁⁻¹)³ · σ₁σ₀` (`9`). -/
theorem a4HurwitzFixedCount_separates_closed_link_twins :
    a4HurwitzFixedCount wOpenA = 1 ∧ a4HurwitzFixedCount wOpenB = 1 ∧
    a4HurwitzFixedCount wDoubleHopf = 24 ∧ a4HurwitzFixedCount wTrefoil4 = 9 ∧
    a4HurwitzFixedCount nuc11PosA = 4 ∧ a4HurwitzFixedCount nuc11PosB = 12 ∧
    a4HurwitzFixedCount signedCore8A = 1 ∧ a4HurwitzFixedCount signedCore8B = 9 := by
  simp only [a4HurwitzFixedCount_eq_packed]
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-! ## Section 4. Part B (`qou-w8es`) — Non-Circular Cellular Hopf–Lefschetz / Chevalley–Weil `H¹ = 2 W₄` -/

/-- Cellular `0`-cochain trace `tr(g | C⁰(ℤ³⁰))` on the `30` vertex cosets `x⟨rotS⟩` (`|⟨rotS⟩| = 4`). -/
def cellTraceC0 (g : Dart) : ℤ :=
  (((univ.filter fun x : Dart => ∃ k : Fin 4, rotS ^ (k : ℕ) = x⁻¹ * g * x).card / 4 : ℕ) : ℤ)

/-- Oriented cellular `1`-cochain trace `tr(g | C¹(ℤ⁶⁰))` on the `60` edge cosets `x⟨flipA⟩`:
`+1` per fixed edge preserving orientation (`x⁻¹ g x = 1`), `-1` per fixed edge reversing
orientation (`x⁻¹ g x = flipA`, since `z(x · flipA) = -z(x)` on `C¹`). -/
def cellTraceC1 (g : Dart) : ℤ :=
  (((univ.filter fun x : Dart => x⁻¹ * g * x = 1).card : ℤ) -
   ((univ.filter fun x : Dart => x⁻¹ * g * x = flipA).card : ℤ)) / 2

/-- Cellular `2`-cochain trace `tr(g | C²(ℤ²⁴))` on the `24` pentagonal face cosets `x⟨faceL⟩` (`|⟨faceL⟩| = 5`). -/
def cellTraceC2 (g : Dart) : ℤ :=
  (((univ.filter fun x : Dart => ∃ k : Fin 5, faceL ^ (k : ℕ) = x⁻¹ * g * x).card / 5 : ℕ) : ℤ)

/-- Non-circular cellular Hopf–Lefschetz character `χ_{H¹}^{cell}(g) = 2 - tr(g|C⁰) + tr(g|C¹) - tr(g|C²)`
computed directly from Bring's `{5,4}` cellular complex `0 → C⁰(ℤ³⁰) → C¹(ℤ⁶⁰) → C²(ℤ²⁴) → 0`. -/
def cellH1Trace (g : Dart) : ℤ :=
  2 - cellTraceC0 g + cellTraceC1 g - cellTraceC2 g

/-- Character `ψ(g) = sgn(g) · (#Fix₅(g) - 1)` of the 4-dimensional `S₅`-irrep `W ⊗ sgn`. -/
def psiS5 (g : Dart) : ℤ :=
  (Perm.sign g : ℤ) * (((univ.filter fun i : Fin 5 => g i = i).card : ℤ) - 1)

/-- Restricted `A₅`-character `χ_{W₄}(g) = #Fix₅(g) - 1` of the 4-dimensional standard irrep `W₄`. -/
def chiW4 (g : Dart) : ℤ :=
  ((univ.filter fun i : Fin 5 => g i = i).card : ℤ) - 1

theorem cellTraceC0_conj (g y : Dart) : cellTraceC0 (y * g * y⁻¹) = cellTraceC0 g := by
  unfold cellTraceC0
  congr 2
  refine Finset.card_equiv (Equiv.mulLeft y⁻¹) fun x => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft]
  have h : x⁻¹ * (y * g * y⁻¹) * x = (y⁻¹ * x)⁻¹ * g * (y⁻¹ * x) := by group
  rw [h]

theorem cellTraceC1_conj (g y : Dart) : cellTraceC1 (y * g * y⁻¹) = cellTraceC1 g := by
  unfold cellTraceC1
  have h1 : (univ.filter fun x : Dart => x⁻¹ * (y * g * y⁻¹) * x = 1).card =
      (univ.filter fun x : Dart => x⁻¹ * g * x = 1).card := by
    refine Finset.card_equiv (Equiv.mulLeft y⁻¹) fun x => ?_
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft]
    have h : x⁻¹ * (y * g * y⁻¹) * x = (y⁻¹ * x)⁻¹ * g * (y⁻¹ * x) := by group
    rw [h]
  have h2 : (univ.filter fun x : Dart => x⁻¹ * (y * g * y⁻¹) * x = flipA).card =
      (univ.filter fun x : Dart => x⁻¹ * g * x = flipA).card := by
    refine Finset.card_equiv (Equiv.mulLeft y⁻¹) fun x => ?_
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft]
    have h : x⁻¹ * (y * g * y⁻¹) * x = (y⁻¹ * x)⁻¹ * g * (y⁻¹ * x) := by group
    rw [h]
  rw [h1, h2]

theorem cellTraceC2_conj (g y : Dart) : cellTraceC2 (y * g * y⁻¹) = cellTraceC2 g := by
  unfold cellTraceC2
  congr 2
  refine Finset.card_equiv (Equiv.mulLeft y⁻¹) fun x => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft]
  have h : x⁻¹ * (y * g * y⁻¹) * x = (y⁻¹ * x)⁻¹ * g * (y⁻¹ * x) := by group
  rw [h]

theorem cellH1Trace_conj (g y : Dart) : cellH1Trace (y * g * y⁻¹) = cellH1Trace g := by
  unfold cellH1Trace
  rw [cellTraceC0_conj, cellTraceC1_conj, cellTraceC2_conj]

theorem psiS5_conj (g y : Dart) : psiS5 (y * g * y⁻¹) = psiS5 g := by
  unfold psiS5
  have hs : Perm.sign (y * g * y⁻¹) = Perm.sign g := by
    rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, mul_comm (Perm.sign y), mul_assoc,
      Int.units_mul_self, mul_one]
  have hf : (univ.filter fun i : Fin 5 => (y * g * y⁻¹) i = i).card =
      (univ.filter fun i : Fin 5 => g i = i).card :=
    Finset.card_equiv (y⁻¹ : Dart) fun i => by
      rw [Finset.mem_filter, Finset.mem_filter]
      simp only [Finset.mem_univ, true_and, Perm.mul_apply]
      constructor
      · intro h; have := congrArg (y⁻¹ : Dart) h; simpa using this
      · intro h; rw [h]; simp
  rw [hs, hf]

set_option maxRecDepth 100000 in
theorem s5_cycleType_cases : ∀ g : Dart, g.cycleType = 0 ∨ g.cycleType = {2} ∨
    g.cycleType = {2, 2} ∨ g.cycleType = {3} ∨ g.cycleType = {3, 2} ∨ g.cycleType = {4} ∨
    g.cycleType = {5} := by decide

theorem cellH1Trace_of_rep {r g : Dart} (hct : r.cycleType = g.cycleType)
    (hr : cellH1Trace r = 2 * psiS5 r) : cellH1Trace g = 2 * psiS5 g := by
  obtain ⟨y, hy⟩ := isConj_iff.mp (Perm.isConj_iff_cycleType_eq.mpr hct)
  rw [← hy, cellH1Trace_conj, psiS5_conj, hr]

set_option maxHeartbeats 800000 in
set_option maxRecDepth 100000 in
/-- **Exact cellular Hopf–Lefschetz / Chevalley–Weil theorem on all of `S₅`**:
without any analytic Riemann-surface Lefschetz or Riemann-existence hypothesis, Bring's
`{5,4}` cellular cochain complex satisfies `χ_{H¹}^{cell}(g) = 2 · χ_{W ⊗ sgn}(g)` for all `g ∈ S₅`. -/
theorem cellH1Trace_eq_two_psiS5 (g : Dart) : cellH1Trace g = 2 * psiS5 g := by
  rcases s5_cycleType_cases g with h | h | h | h | h | h | h
  · exact cellH1Trace_of_rep (r := 1) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := swap 0 1) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := swap 0 1 * swap 2 3) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := swap 0 1 * swap 1 2) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := swap 0 1 * swap 1 2 * swap 3 4) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := swap 0 1 * swap 1 2 * swap 2 3) (by rw [h]; decide) (by decide)
  · exact cellH1Trace_of_rep (r := finRotate 5) (by rw [h]; decide) (by decide)

/-- Alternating icosahedral subgroup `A₅ ⊂ S₅ = Dart` (`|A₅| = 60`). -/
def A5Set : Finset Dart := univ.filter fun g : Dart => Perm.sign g = 1

/-- Every non-identity element of `A₅` acts freely on the `60` edges (`cellTraceC1 g = 0`). -/
theorem a5_nonid_edge_trace_zero (g : Dart) (hg : g ∈ A5Set) (hne : g ≠ 1) :
    cellTraceC1 g = 0 := by
  have hs : Perm.sign g = 1 := (Finset.mem_filter.mp hg).2
  unfold cellTraceC1
  have h1 : (univ.filter fun x : Dart => x⁻¹ * g * x = 1).card = 0 := by
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro x _ hx
    have : g = 1 := by
      have h := congrArg (fun z => x * z * x⁻¹) hx
      simpa [mul_assoc] using h
    exact hne this
  have h2 : (univ.filter fun x : Dart => x⁻¹ * g * x = flipA).card = 0 := by
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro x _ hx
    have hsg := congrArg Perm.sign hx
    have hsg_lhs : Perm.sign (x⁻¹ * g * x) = 1 := by
      rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, hs, mul_one, Int.units_mul_self]
    rw [hsg_lhs] at hsg
    have hA : Perm.sign flipA = -1 := by decide
    rw [hA] at hsg
    exact absurd hsg (by decide)
  rw [h1, h2]
  norm_num

/-- **Exact `A₅` restriction (`qou-w8es`)**: for every `g ∈ A₅`, `cellH1Trace g = 2 * chiW4 g`. -/
theorem cellH1Trace_eq_two_chiW4_A5 (g : Dart) (hg : g ∈ A5Set) :
    cellH1Trace g = 2 * chiW4 g := by
  have hs : Perm.sign g = 1 := (Finset.mem_filter.mp hg).2
  rw [cellH1Trace_eq_two_psiS5]
  unfold psiS5 chiW4
  rw [hs]
  simp

/-- Explicit representatives `(1, (0 1)(2 3), (0 1 2), (0 1 2 3 4), (0 1 2 4 3))` of the five
conjugacy classes of `A₅` (`1, 15·[2²], 20·[3], 12·[5A], 12·[5B]`). -/
def repA5_1 : Dart := 1
def repA5_22 : Dart := swap 0 1 * swap 2 3
def repA5_3 : Dart := swap 0 1 * swap 1 2
def repA5_5A : Dart := finRotate 5
def repA5_5B : Dart := (finRotate 5) ^ 2

set_option maxHeartbeats 800000 in
set_option maxRecDepth 100000 in
/-- Exact cellular cochain fixed-point table `(C⁰, C¹, C², χ_{H¹})` across all 5 `A₅` classes. -/
theorem a5_cellular_cochain_class_table :
    (cellTraceC0 repA5_1, cellTraceC1 repA5_1, cellTraceC2 repA5_1, cellH1Trace repA5_1) = (30, 60, 24, 8) ∧
    (cellTraceC0 repA5_22, cellTraceC1 repA5_22, cellTraceC2 repA5_22, cellH1Trace repA5_22) = (2, 0, 0, 0) ∧
    (cellTraceC0 repA5_3, cellTraceC1 repA5_3, cellTraceC2 repA5_3, cellH1Trace repA5_3) = (0, 0, 0, 2) ∧
    (cellTraceC0 repA5_5A, cellTraceC1 repA5_5A, cellTraceC2 repA5_5A, cellH1Trace repA5_5A) = (0, 0, 4, -2) ∧
    (cellTraceC0 repA5_5B, cellTraceC1 repA5_5B, cellTraceC2 repA5_5B, cellH1Trace repA5_5B) = (0, 0, 4, -2) := by
  decide

set_option maxRecDepth 100000 in
/-- **`A₅`-Irreducibility of `W₄` and `H¹ = 2 W₄` over `ℤ` (`qou-w8es`)**:
`∑_{g ∈ A₅} χ_{W₄}(g)² = 60 = |A₅|` (norm `1`), `∑_{g ∈ A₅} χ_{W₄}(g) = 0`, and
`∑_{g ∈ A₅} χ_{H¹}^{cell}(g) · χ_{W₄}(g) = 120 = 2 · |A₅|`. -/
theorem chiW4_irreducible_and_h1_multiplicity_two_on_A5 :
    A5Set.card = 60 ∧
    (∑ g ∈ A5Set, chiW4 g) = 0 ∧
    (∑ g ∈ A5Set, chiW4 g ^ 2) = 60 ∧
    (∑ g ∈ A5Set, (2 * chiW4 g) * chiW4 g) = 120 ∧
    (∑ g ∈ A5Set, (2 * chiW4 g) ^ 2) = 240 := by
  decide

/-- Fast `O(1)` classifier splitting the `24` five-cycles of `A₅` into the two `12`-element
`A₅`-conjugacy classes `5A` (`A₅`-conjugate to `finRotate 5`) and `5B` (`(finRotate 5)²`). -/
def isClass5A (g : Dart) : Bool :=
  let v0 := (0 : ℕ)
  let v1 := (g 0).val
  let v2 := (g (g 0)).val
  let v3 := (g (g (g 0))).val
  let v4 := (g (g (g (g 0)))).val
  let invs :=
    (if v0 > v1 then 1 else 0) + (if v0 > v2 then 1 else 0) + (if v0 > v3 then 1 else 0) + (if v0 > v4 then 1 else 0) +
    (if v1 > v2 then 1 else 0) + (if v1 > v3 then 1 else 0) + (if v1 > v4 then 1 else 0) +
    (if v2 > v3 then 1 else 0) + (if v2 > v4 then 1 else 0) +
    (if v3 > v4 then 1 else 0)
  (g 0 != 0) && (g 1 != 1) && (g 2 != 2) && (g 3 != 3) && (g 4 != 4) && (invs % 2 == 0)

set_option maxRecDepth 100000 in
/-- Verification that `isClass5A` matches exact `A₅`-conjugacy to `repA5_5A = finRotate 5`
and partitions `A₅` into classes of sizes `(1, 15, 20, 12, 12)`. -/
theorem a5_five_conjugacy_class_counts :
    (A5Set.filter fun g => g = 1).card = 1 ∧
    (A5Set.filter fun g => (univ.filter fun i : Fin 5 => g i = i).card = 1).card = 15 ∧
    (A5Set.filter fun g => (univ.filter fun i : Fin 5 => g i = i).card = 2).card = 20 ∧
    (A5Set.filter fun g => isClass5A g = true).card = 12 ∧
    (A5Set.filter fun g => (univ.filter fun i : Fin 5 => g i = i).card = 0 ∧ isClass5A g = false).card = 12 ∧
    (∀ g ∈ A5Set, isClass5A g = true ↔ ∃ h ∈ A5Set, h * repA5_5A * h⁻¹ = g) := by
  decide

/-- Complete 5-irrep character table of `A₅` (`1, 3₊, 3₋, 4, 5`) evaluated on the 5 conjugacy
classes `(1, [2²], [3], [5A], [5B])` over any `[CommRing R]` with golden-ratio generator `φ`
satisfying `φ² = φ + 1` (so the Galois-conjugate root is `1 - φ`). -/
def a5ClassSizes : Fin 5 → ℤ
  | 0 => 1
  | 1 => 15
  | 2 => 20
  | 3 => 12
  | 4 => 12

def a5Char1 {R : Type*} [CommRing R] : Fin 5 → R := fun _ => 1

def a5Char3Plus {R : Type*} [CommRing R] (φ : R) : Fin 5 → R
  | 0 => 3
  | 1 => -1
  | 2 => 0
  | 3 => φ
  | 4 => 1 - φ

def a5Char3Minus {R : Type*} [CommRing R] (φ : R) : Fin 5 → R
  | 0 => 3
  | 1 => -1
  | 2 => 0
  | 3 => 1 - φ
  | 4 => φ

def a5Char4 {R : Type*} [CommRing R] : Fin 5 → R
  | 0 => 4
  | 1 => 0
  | 2 => 1
  | 3 => -1
  | 4 => -1

def a5Char5 {R : Type*} [CommRing R] : Fin 5 → R
  | 0 => 5
  | 1 => 1
  | 2 => -1
  | 3 => 0
  | 4 => 0

def a5CellH1Class {R : Type*} [CommRing R] : Fin 5 → R
  | 0 => 8
  | 1 => 0
  | 2 => 2
  | 3 => -2
  | 4 => -2

/-- Cleared `|A₅| = 60` class-summed inner product `∑_{C=0}^4 |C| · χ₁(C) · χ₂(C)` over `[CommRing R]`. -/
def a5Pair60 {R : Type*} [CommRing R] (χ₁ χ₂ : Fin 5 → R) : R :=
  (a5ClassSizes 0 : R) * χ₁ 0 * χ₂ 0 +
  (a5ClassSizes 1 : R) * χ₁ 1 * χ₂ 1 +
  (a5ClassSizes 2 : R) * χ₁ 2 * χ₂ 2 +
  (a5ClassSizes 3 : R) * χ₁ 3 * χ₂ 3 +
  (a5ClassSizes 4 : R) * χ₁ 4 * χ₂ 4

/-- **Complete 5-Irrep `A₅` Orthonormality & Cellular `H¹` Multiplicity Theorem over `[CommRing R]`**:
for any `[CommRing R]` and `φ : R` with `φ² = φ + 1`, all five irreps `1, 3₊, 3₋, 4, 5` of `A₅`
(`1² + 3² + 3² + 4² + 5² = 60`) have cleared norm `60`, `3₊` and `3₋` are mutually orthogonal,
and `60 · ⟨χ_{H¹}^{cell}, χ_ρ⟩_{A₅} = (0, 0, 0, 120, 0)` — uniquely isolating `H¹ = 2 W₄` and
excluding both icosahedral 3-dimensional irreps `3₊, 3₋`, the trivial `1`, and the `5`. -/
theorem a5_five_irrep_norms_and_h1_multiplicities_over_ring {R : Type*} [CommRing R]
    (φ : R) (hφ : φ ^ 2 = φ + 1) :
    ((1 : ℤ) ^ 2 + 3 ^ 2 + 3 ^ 2 + 4 ^ 2 + 5 ^ 2 = 60) ∧
    a5Pair60 (a5Char1 (R := R)) a5Char1 = 60 ∧
    a5Pair60 (a5Char3Plus φ) (a5Char3Plus φ) = 60 ∧
    a5Pair60 (a5Char3Minus φ) (a5Char3Minus φ) = 60 ∧
    a5Pair60 (a5Char4 (R := R)) a5Char4 = 60 ∧
    a5Pair60 (a5Char5 (R := R)) a5Char5 = 60 ∧
    a5Pair60 (a5Char3Plus φ) (a5Char3Minus φ) = 0 ∧
    a5Pair60 (a5CellH1Class (R := R)) a5Char1 = 0 ∧
    a5Pair60 (a5CellH1Class (R := R)) (a5Char3Plus φ) = 0 ∧
    a5Pair60 (a5CellH1Class (R := R)) (a5Char3Minus φ) = 0 ∧
    a5Pair60 (a5CellH1Class (R := R)) a5Char4 = 120 ∧
    a5Pair60 (a5CellH1Class (R := R)) a5Char5 = 0 := by
  have hrel : φ ^ 2 - φ - 1 = 0 := by linear_combination hφ
  unfold a5Pair60 a5ClassSizes a5Char1 a5Char3Plus a5Char3Minus a5Char4 a5Char5 a5CellH1Class
  push_cast
  refine ⟨by norm_num, by ring, ?_, ?_, by ring, by ring, ?_, by ring, by ring, by ring, by ring, by ring⟩
  · linear_combination 24 * hrel
  · linear_combination 24 * hrel
  · linear_combination -24 * hrel

/-- Constructive `ℤ[φ] = ℤ[X]/(X² - X - 1)` ring witness (`0 ℝ/ℂ`) discharging `φ² = φ + 1`. -/
@[ext]
structure GoldenInt where
  a : ℤ
  b : ℤ
  deriving DecidableEq, Repr

namespace GoldenInt

instance : Zero GoldenInt := ⟨⟨0, 0⟩⟩
instance : One GoldenInt := ⟨⟨1, 0⟩⟩
instance : Add GoldenInt := ⟨fun x y => ⟨x.a + y.a, x.b + y.b⟩⟩
instance : Neg GoldenInt := ⟨fun x => ⟨-x.a, -x.b⟩⟩
instance : Sub GoldenInt := ⟨fun x y => ⟨x.a - y.a, x.b - y.b⟩⟩
instance : Mul GoldenInt :=
  ⟨fun x y => ⟨x.a * y.a + x.b * y.b, x.a * y.b + x.b * y.a + x.b * y.b⟩⟩
instance : NatCast GoldenInt := ⟨fun n => ⟨(n : ℤ), 0⟩⟩
instance : IntCast GoldenInt := ⟨fun z => ⟨z, 0⟩⟩
instance : SMul ℕ GoldenInt := ⟨fun n x => ⟨(n : ℤ) * x.a, (n : ℤ) * x.b⟩⟩
instance : SMul ℤ GoldenInt := ⟨fun z x => ⟨z * x.a, z * x.b⟩⟩

@[simp] theorem zero_a : (0 : GoldenInt).a = 0 := rfl
@[simp] theorem zero_b : (0 : GoldenInt).b = 0 := rfl
@[simp] theorem one_a : (1 : GoldenInt).a = 1 := rfl
@[simp] theorem one_b : (1 : GoldenInt).b = 0 := rfl
@[simp] theorem add_a (x y : GoldenInt) : (x + y).a = x.a + y.a := rfl
@[simp] theorem add_b (x y : GoldenInt) : (x + y).b = x.b + y.b := rfl
@[simp] theorem neg_a (x : GoldenInt) : (-x).a = -x.a := rfl
@[simp] theorem neg_b (x : GoldenInt) : (-x).b = -x.b := rfl
@[simp] theorem sub_a (x y : GoldenInt) : (x - y).a = x.a - y.a := rfl
@[simp] theorem sub_b (x y : GoldenInt) : (x - y).b = x.b - y.b := rfl
@[simp] theorem mul_a (x y : GoldenInt) : (x * y).a = x.a * y.a + x.b * y.b := rfl
@[simp] theorem mul_b (x y : GoldenInt) :
    (x * y).b = x.a * y.b + x.b * y.a + x.b * y.b := rfl
@[simp] theorem smul_nat_a (n : ℕ) (x : GoldenInt) : (n • x).a = (n : ℤ) * x.a := rfl
@[simp] theorem smul_nat_b (n : ℕ) (x : GoldenInt) : (n • x).b = (n : ℤ) * x.b := rfl
@[simp] theorem smul_int_a (z : ℤ) (x : GoldenInt) : (z • x).a = z * x.a := rfl
@[simp] theorem smul_int_b (z : ℤ) (x : GoldenInt) : (z • x).b = z * x.b := rfl
@[simp] theorem natCast_a (n : ℕ) : ((n : GoldenInt)).a = (n : ℤ) := rfl
@[simp] theorem natCast_b (n : ℕ) : ((n : GoldenInt)).b = 0 := rfl
@[simp] theorem intCast_a (z : ℤ) : ((z : GoldenInt)).a = z := rfl
@[simp] theorem intCast_b (z : ℤ) : ((z : GoldenInt)).b = 0 := rfl

private def npowRec : ℕ → GoldenInt → GoldenInt
  | 0, _ => 1
  | n + 1, x => npowRec n x * x

instance : CommRing GoldenInt where
  add := (· + ·)
  add_assoc x y z := by ext <;> simp <;> ring
  zero := 0
  zero_add x := by ext <;> simp
  add_zero x := by ext <;> simp
  nsmul n x := n • x
  nsmul_zero x := by ext <;> simp
  nsmul_succ n x := by ext <;> simp <;> ring
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg x y := by ext <;> simp <;> ring
  zsmul z x := z • x
  zsmul_zero' x := by ext <;> simp
  zsmul_succ' n x := by ext <;> simp <;> ring
  zsmul_neg' n x := by
    ext <;> simp [Int.negSucc_eq] <;> ring
  neg_add_cancel x := by ext <;> simp
  add_comm x y := by ext <;> simp <;> ring
  mul := (· * ·)
  left_distrib x y z := by ext <;> simp <;> ring
  right_distrib x y z := by ext <;> simp <;> ring
  zero_mul x := by ext <;> simp
  mul_zero x := by ext <;> simp
  mul_assoc x y z := by ext <;> simp <;> ring
  one := 1
  one_mul x := by ext <;> simp
  mul_one x := by ext <;> simp
  npow := npowRec
  npow_zero _ := rfl
  npow_succ _ _ := rfl
  natCast n := ⟨(n : ℤ), 0⟩
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp <;> ring
  intCast z := ⟨z, 0⟩
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by ext <;> simp [Int.negSucc_eq] <;> ring
  mul_comm x y := by ext <;> simp <;> ring

end GoldenInt

/-- Canonical golden generator `φ = (0, 1) ∈ GoldenInt` satisfying `φ² = φ + 1` over `ℤ[φ]`. -/
def goldenPhi : GoldenInt := ⟨0, 1⟩

theorem goldenPhi_sq : goldenPhi ^ 2 = goldenPhi + 1 := by
  ext <;> simp [sq, goldenPhi]

/-- Character `χ_{3, A₄}(g) = #Fix₄(g) - 1` of the 3-dimensional tetrahedral irrep upon
restricting `W₄` from `A₅` (`|A₅| = 60`) to `A₄ = Stab_{A₅}(4)` (`|A₄| = 12`): `W₄|_{A₄} = 1 ⊕ 3_{A₄}`. -/
def chiA4Three (g : Dart) : ℤ :=
  ((univ.filter fun i : Fin 4 => g i.castSucc = i.castSucc).card : ℤ) - 1

set_option maxRecDepth 100000 in
/-- **Irreducibility of the Dimension-3 Tetrahedral Piece `3_{A₄}`**:
on `A₄ = Stab_{A₅}(4)` (`|A₄| = 12`), `χ_{W₄}(g) = 1 + χ_{3, A₄}(g)` for every `g ∈ A₄`,
`∑_{g ∈ A₄} χ_{3, A₄}(g) = 0`, and `∑_{g ∈ A₄} χ_{3, A₄}(g)² = 12 = |A₄|`. -/
theorem a4_three_dim_piece_irreducible :
    A4Set.card = 12 ∧
    (∀ g ∈ A4Set, chiW4 g = 1 + chiA4Three g) ∧
    (∑ g ∈ A4Set, chiA4Three g) = 0 ∧
    (∑ g ∈ A4Set, chiA4Three g ^ 2) = 12 := by
  decide

/-! ## Section 5. Master Bundled Theorem for Folio One-Voice Verification -/

/-- Master bundled theorem combining Part A (`qou-pzsi` + `qou-gu23`: `{5,4}` geodesic order-6
dart geometry, Bellman-certified optimal cellular dart-walk atlas, exact closed cellular curve
realization of all 3-strand braids, `[CommRing R]` multiset-twin separation, and closed-braid
conjugacy-invariant link separation on `A4PuncturedFiber`) and Part B (`qou-w8es`: non-circular
cellular Hopf–Lefschetz / Wootton–Chevalley–Weil `H¹ = 2 W₄` theorem on `S₅` and `A₅`, complete
5-irrep `[CommRing R]` multiplicity table over `GoldenInt`, and `A₄` dimension-3 irreducibility). -/
theorem hurwitz_dart_walk_and_chevalley_weil_a5_master {R : Type*} [CommRing R] (wEdge wTurn : R) :
    (geoStep ^ 6 = 1 ∧ geoStep ^ 3 ≠ 1 ∧ flipA * geoStep * flipA = geoStep⁻¹) ∧
    (∀ cw : List CellMove, optCost (evalCellWalk cw) ≤ walkCost cw) ∧
    (∀ (d : Dart) (bw : List BraidGen3) (τ : Dart × Dart × Dart),
      evalCellWalkFrom d (fullClosedWalk bw τ) = d) ∧
    (hurwitzEnergyR wEdge wTurn wDoubleHopf tauBring -
      hurwitzEnergyR wEdge wTurn wTrefoil4 tauBring = 2 * wTurn) ∧
    (∀ γ bw : List BraidGen3,
      a4HurwitzFixedCount (invWord γ ++ bw ++ γ) = a4HurwitzFixedCount bw) ∧
    (a4HurwitzFixedCount wDoubleHopf = 24 ∧ a4HurwitzFixedCount wTrefoil4 = 9 ∧
      a4HurwitzFixedCount nuc11PosA = 4 ∧ a4HurwitzFixedCount nuc11PosB = 12 ∧
      a4HurwitzFixedCount signedCore8A = 1 ∧ a4HurwitzFixedCount signedCore8B = 9) ∧
    (∀ g : Dart, cellH1Trace g = 2 * psiS5 g) ∧
    ((∑ g ∈ A5Set, chiW4 g ^ 2) = 60 ∧
      a5Pair60 (a5CellH1Class (R := GoldenInt)) a5Char4 = 120 ∧
      a5Pair60 (a5CellH1Class (R := GoldenInt)) (a5Char3Plus goldenPhi) = 0 ∧
      a5Pair60 (a5CellH1Class (R := GoldenInt)) (a5Char3Minus goldenPhi) = 0) ∧
    ((∑ g ∈ A4Set, chiA4Three g ^ 2) = 12) := by
  rcases bring54_cellular_step_orders_and_reversal with
    ⟨_, _, _, _, _, _, _, _, hGeo6, hGeo3, _, hGeoRev, _, _⟩
  rcases hurwitzEnergyR_separates_multiset_twins wEdge wTurn with
    ⟨_, hHopfTrefoil, _, _⟩
  rcases a4HurwitzFixedCount_separates_closed_link_twins with
    ⟨_, _, hf1, hf2, hf3, hf4, hf5, hf6⟩
  rcases chiW4_irreducible_and_h1_multiplicity_two_on_A5 with
    ⟨_, _, hW4Norm, _, _⟩
  rcases a5_five_irrep_norms_and_h1_multiplicities_over_ring goldenPhi goldenPhi_sq with
    ⟨_, _, _, _, _, _, _, _, hMult3P, hMult3M, hMult4, _⟩
  rcases a4_three_dim_piece_irreducible with
    ⟨_, _, _, hA4Norm⟩
  exact ⟨⟨hGeo6, hGeo3, hGeoRev⟩,
    optCost_global_minimum,
    fullClosedWalk_closes_on_every_dart,
    hHopfTrefoil,
    a4HurwitzFixedCount_conj_invariant,
    ⟨hf1, hf2, hf3, hf4, hf5, hf6⟩,
    cellH1Trace_eq_two_psiS5,
    ⟨hW4Norm, hMult4, hMult3P, hMult3M⟩,
    hA4Norm⟩

end QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5
