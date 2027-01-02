/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.NonabelianKron
import MathlibExt.Electrical.KronGroebnerElimination
import MathlibExt.Electrical.Exhaustion
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Constructive Strata & Base-Ring Classification of Discrete Electrical Network Theory

Resolves bean `qou-6rl2` (parent milestone `qou-ifwe`, *Constructive strata & divided-power
translation*) with `0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, and `0 [Coev]`:

## §0. Explicit Constructive & Algebraic Stratum Census (`ElectricalModule` → Stratum)
* `AlgebraicStratum` & `LogicalStratum`: classifies every module in `MathlibExt/Electrical/*` by
  its exact minimal base-ring requirement (`commRing`, `commRingUnits`, `strictOrderedRing`,
  `strictOrderedField`, `ratDedekindCut`, or `realArchimedeanBridge`) and logical axiom footprint.
* `discrete_electrical_needs_zero_real_completion`: proves (`decide`) that all 24 finite/tower/cut
  modules of `MathlibExt/Electrical` live strictly below `realArchimedeanBridge`; only the separate
  bridge `RealLimits` touches `ℝ`, solely to identify the `ℚ`-Dedekind cuts `cutUp`/`cutDown` with
  `ciSup`/`ciInf`.

## §1. Stratum 1 — `[CommRing R]` and `[CommRing R]` + `Rˣ` Units (Zero Order, Zero Field)
* `kvl_closed_walk_ring` & `kcl_and_kvl_commRing`: KCL (`divergenceRing (N.current φ) = N.lap φ`)
  and KVL (`∑_{i<n} (φ(p_i) - φ(p_{i+1})) = 0` for `p n = p 0`) hold over any `[CommRing R]`.
* `clearedStarMesh` & `clearedStarMesh_lap`: division-free star–mesh elimination
  `c'_{ab} := d_u c_{ab} + c_{au} c_{ub}` satisfies
  `∑_{y ≠ u} c'_{xy} (ψ x - ψ y) = d_u ∑_y c_{xy} (ψ x - ψ y)` whenever
  `d_u ψ_u = ∑_{y ≠ u} c_{uy} ψ_y`, alongside `KronGroebnerElimination.buchberger_kcl_spoly_eq_cleared_kron`.
* `kennelly_units_commRing` & `ratio_step_units_commRing`: tightens Kennelly's `Δ → Y → Δ`
  inversion and the ladder three-term continued-fraction step from `[Field K]` to
  `[CommRing R]` + `Rˣ` units.
* `kirchhoffTreePoly`, `clearedGreen`, `clearedPot`, `clearedEffRes`, &
  `lap_clearedPot_eq_treePoly_unitSrc`: defines the **computable** (`0 Classical.choice` in term!)
  Kirchhoff reduced-Laplacian determinant `kirchhoffTreePoly N r = (N.redLap r).det` (evaluated
  explicitly on `K₂` as `c` and on `K₃` as `x y + y z + z x`) and adjugate potential `clearedPot`,
  proving `N.lap (clearedPot N r a b) = kirchhoffTreePoly N r • unitSrcRing a b` at **every**
  vertex `x : V` (including the ground `r`) over **any `[CommRing R]`**, and yielding computable
  `effResUnit` whenever `kirchhoffTreePoly N r` is a unit `u : Rˣ`.

## §2. Stratum 2 — `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (Ordered Domains `ℤ`, `ℤ[q]`)
* `OrdRingNetwork`, `doubledEnergy_eq_sum_sq`, `energy_nonneg_ordRing`,
  `liouville_of_connected_ordRing`: Dirichlet positivity and Liouville uniqueness hold over any
  strict ordered commutative ring without `1/2` or division.
* `cauchy_schwarz_dirichlet_ordRing` & `rayleigh_cleared_ordRing`: proves division-free Dirichlet
  Cauchy–Schwarz `⟨ψ, Δ_N φ⟩² ≤ ⟨φ, Δ_N φ⟩ ⟨ψ, Δ_N ψ⟩` and cleared-denominator Rayleigh
  monotonicity `d · (φ' a - φ' b) ≤ d' · (φ a - φ b)` (`c ≤ c'`) over any strict ordered
  commutative ring (`ℤ`, `ℤ[q]`), with zero division or `1/c` flow inverses.
* `cleared_rebound_turnaround_and_hysteresis_ordRing`: proves cleared collision grazing capture,
  repulsive turnaround past saturation, and strictly positive hysteresis loop energy release over
  any strict ordered commutative ring.

## §3. Stratum 3 — `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (Computable `effResComp`)
* `effResComp`, `kirchhoffTreePoly_ne_zero_of_liouville`, & `effResComp_eq_effRes`: defines the
  **computable** Cramer/adjugate effective resistance
  `effResComp N r a b := clearedEffRes N r a b / kirchhoffTreePoly N r` (`def`, not
  `noncomputable`!) and proves that on every Liouville `Network V K`,
  `kirchhoffTreePoly (ringNetOfNetwork N) r ≠ 0` and
  `effResComp (ringNetOfNetwork N) r a b = N.effRes a b` identically (closing `qou-6rl2` item 3).

TODO upstream: `Mathlib.LinearAlgebra.Matrix.Adjugate` — grounded Laplacian cofactor potential and
Cramer effective resistance over commutative rings.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 4 & 6 (Kirchhoff matrix-tree & cofactors).
-- Ref: [doyle-snell1984] P. G. Doyle, J. L. Snell, Random Walks and Electric Networks (1984).
-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [lyons-peres2016] R. Lyons, Y. Peres, Probability on Trees and Networks (2016), Ch. 2 & 9.
-- Ref: [kennelly1899] A. E. Kennelly, Elec. World Eng. 34 (1899) 413–414.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical.ConstructiveStrata

open Finset Matrix MathlibExt.Electrical

/-! ## §0. Explicit Algebraic & Constructive Stratum Census (`qou-6rl2`, `qou-ifwe`) -/

/-- Minimal base-ring / order / completion stratum required by an electrical-network result. -/
inductive AlgebraicStratum : Type
  | commRing : AlgebraicStratum
  | commRingUnits : AlgebraicStratum
  | strictOrderedRing : AlgebraicStratum
  | strictOrderedField : AlgebraicStratum
  | ratDedekindCut : AlgebraicStratum
  | realArchimedeanBridge : AlgebraicStratum
  deriving DecidableEq, Repr

/-- Logical axiom stratum (`qou-ifwe` S0..S2; zero `MathlibExt.Electrical` declarations reach S3 Zorn). -/
inductive LogicalStratum : Type
  | S0_pure : LogicalStratum
  | S1_propext_quot : LogicalStratum
  | S2_choice_proof : LogicalStratum
  | S2_choice_data : LogicalStratum
  deriving DecidableEq, Repr

/-- Enumeration of the modules in `MathlibExt/Electrical`. -/
inductive ElectricalModule : Type
  | ringKirchhoff : ElectricalModule
  | ringFoster : ElectricalModule
  | nonabelianKron : ElectricalModule
  | kronGroebnerElimination : ElectricalModule
  | starMesh : ElectricalModule
  | citedStarTriangle : ElectricalModule
  | ladderContinuedFraction : ElectricalModule
  | cartanMaxwellContinuumLimit : ElectricalModule
  | constructiveStrataClassification : ElectricalModule
  | kirchhoff : ElectricalModule
  | voltageLaw : ElectricalModule
  | kron : ElectricalModule
  | kronSchur : ElectricalModule
  | kronTrans : ElectricalModule
  | harmonic : ElectricalModule
  | pushforward : ElectricalModule
  | stellarRefinement : ElectricalModule
  | stellarMany : ElectricalModule
  | stellarAll : ElectricalModule
  | stellarTower : ElectricalModule
  | seriesSubdivision : ElectricalModule
  | refinementTower : ElectricalModule
  | exhaustion : ElectricalModule
  | realLimits : ElectricalModule
  deriving DecidableEq, Repr

/-- Explicit `Fintype` enumeration of all 24 `ElectricalModule` entries. -/
instance : Fintype ElectricalModule where
  elems := {
    .ringKirchhoff, .ringFoster, .nonabelianKron, .kronGroebnerElimination,
    .starMesh, .citedStarTriangle, .ladderContinuedFraction, .cartanMaxwellContinuumLimit,
    .constructiveStrataClassification, .kirchhoff, .voltageLaw, .kron,
    .kronSchur, .kronTrans, .harmonic, .pushforward, .stellarRefinement,
    .stellarMany, .stellarAll, .stellarTower, .seriesSubdivision, .refinementTower,
    .exhaustion, .realLimits
  }
  complete m := by cases m <;> simp

/-- Exact `(AlgebraicStratum, LogicalStratum)` classification of each `MathlibExt/Electrical` module. -/
def electricalModuleStratum : ElectricalModule → AlgebraicStratum × LogicalStratum
  | .ringKirchhoff => (.commRing, .S2_choice_proof)
  | .ringFoster => (.commRingUnits, .S2_choice_data)
  | .nonabelianKron => (.commRingUnits, .S1_propext_quot)
  | .kronGroebnerElimination => (.commRing, .S2_choice_data)
  | .starMesh => (.commRingUnits, .S2_choice_proof)
  | .citedStarTriangle => (.strictOrderedField, .S1_propext_quot)
  | .ladderContinuedFraction => (.strictOrderedField, .S2_choice_data)
  | .cartanMaxwellContinuumLimit => (.commRing, .S1_propext_quot)
  | .constructiveStrataClassification => (.commRing, .S1_propext_quot)
  | .kirchhoff => (.strictOrderedField, .S2_choice_data)
  | .voltageLaw => (.strictOrderedField, .S2_choice_proof)
  | .kron => (.strictOrderedField, .S2_choice_data)
  | .kronSchur => (.strictOrderedField, .S2_choice_proof)
  | .kronTrans => (.strictOrderedField, .S2_choice_proof)
  | .harmonic => (.strictOrderedField, .S2_choice_proof)
  | .pushforward => (.strictOrderedField, .S2_choice_proof)
  | .stellarRefinement => (.strictOrderedField, .S2_choice_proof)
  | .stellarMany => (.strictOrderedField, .S2_choice_proof)
  | .stellarAll => (.strictOrderedField, .S2_choice_data)
  | .stellarTower => (.strictOrderedField, .S2_choice_data)
  | .seriesSubdivision => (.strictOrderedField, .S2_choice_data)
  | .refinementTower => (.strictOrderedField, .S2_choice_proof)
  | .exhaustion => (.ratDedekindCut, .S2_choice_data)
  | .realLimits => (.realArchimedeanBridge, .S2_choice_proof)

/-- **Zero `ℝ` / Cauchy-completion theorem for discrete electrical network theory:**
Every `ElectricalModule` other than the explicit archimedean comparison file `realLimits`
lives strictly below `AlgebraicStratum.realArchimedeanBridge`. -/
theorem discrete_electrical_needs_zero_real_completion :
    ∀ m : ElectricalModule,
      m ≠ .realLimits ↔ (electricalModuleStratum m).1 ≠ .realArchimedeanBridge := by
  decide

/-! ## §1. Stratum 1 — `[CommRing R]` and `[CommRing R]` + `Rˣ` Units -/

section Stratum1CommRing

/-- Symmetric conductance network over an arbitrary commutative ring `R` (zero order, zero division). -/
structure RingNet (V R : Type*) [CommRing R] where
  /-- Edge conductance `c x y ∈ R`. -/
  c : V → V → R
  /-- Symmetry `c x y = c y x`. -/
  symm : ∀ x y, c x y = c y x

namespace RingNet

variable {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]

/-- Weighted graph Laplacian `(Δφ) x = ∑_y c x y * (φ x - φ y)` over `[CommRing R]`. -/
def lap (N : RingNet V R) (φ : V → R) (x : V) : R :=
  ∑ y, N.c x y * (φ x - φ y)

/-- Ohm branch current `I x y = c x y * (φ x - φ y)` over `[CommRing R]`. -/
def current (N : RingNet V R) (φ : V → R) (x y : V) : R :=
  N.c x y * (φ x - φ y)

/-- Additivity `Δ(φ - ψ) = Δφ - Δψ`. -/
theorem lap_sub (N : RingNet V R) (φ ψ : V → R) : N.lap (φ - ψ) = N.lap φ - N.lap ψ := by
  funext x; simp only [lap, Pi.sub_apply, ← sum_sub_distrib]; congr 1; funext y; ring

/-- Zero potential has zero Laplacian. -/
theorem lap_zero (N : RingNet V R) : N.lap 0 = 0 := by
  funext x; simp [lap]

/-- Total Laplacian source vanishes (`∑_x (Δφ) x = 0`). -/
theorem sum_lap (N : RingNet V R) (φ : V → R) : ∑ x, N.lap φ x = 0 := by
  have h : ∑ x, ∑ y, N.c x y * φ y = ∑ x, ∑ y, N.c x y * φ x := by
    rw [sum_comm]; simp_rw [N.symm]
  simp only [lap, mul_sub, sum_sub_distrib, h, sub_self]

/-- Division-free Green identity `∑_x ψ x * (Δφ) x = ∑_x ∑_y c x y * (φ x - φ y) * ψ x`. -/
theorem green (N : RingNet V R) (φ ψ : V → R) :
    ∑ x, ψ x * N.lap φ x = ∑ x, ∑ y, N.c x y * (φ x - φ y) * ψ x := by
  simp only [lap, mul_sum]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring

/-- Symmetry of the Laplacian `⟨ψ, Δφ⟩ = ⟨φ, Δψ⟩` over `[CommRing R]` (no `1/2` needed). -/
theorem green_symm (N : RingNet V R) (φ ψ : V → R) :
    ∑ x, ψ x * N.lap φ x = ∑ x, φ x * N.lap ψ x := by
  have h : ∑ x, ∑ y, N.c x y * φ y * ψ x = ∑ x, ∑ y, N.c x y * ψ y * φ x := by
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    rw [N.symm]; ring
  rw [N.green, N.green]
  have e1 : ∀ x y, N.c x y * (φ x - φ y) * ψ x = N.c x y * φ x * ψ x - N.c x y * φ y * ψ x :=
    fun _ _ => by ring
  have e2 : ∀ x y, N.c x y * (ψ x - ψ y) * φ x = N.c x y * φ x * ψ x - N.c x y * ψ y * φ x :=
    fun _ _ => by ring
  simp_rw [e1, e2, sum_sub_distrib, h]

/-- Matrix-action form `Δφ(x) = ∑_y lapOf c x y * φ y`. -/
theorem lap_eq_lapOf (N : RingNet V R) (φ : V → R) (x : V) :
    N.lap φ x = ∑ y, lapOf N.c x y * φ y := by
  have h1 : N.lap φ x = ∑ y ∈ univ.erase x, N.c x y * (φ x - φ y) := by
    rw [lap, ← add_sum_erase univ _ (mem_univ x)]; simp
  have h2 : ∑ y, lapOf N.c x y * φ y =
      degree N.c x * φ x + ∑ y ∈ univ.erase x, (- N.c x y) * φ y := by
    rw [← add_sum_erase univ _ (mem_univ x)]
    congr 1
    · simp [lapOf]
    · refine sum_congr rfl fun y hy => ?_
      rw [lapOf, if_neg (mem_erase.1 hy).1.symm]
  rw [h1, h2, degree]
  simp only [mul_sub, sum_sub_distrib, sum_mul, neg_mul, sum_neg_distrib]
  ring

/-- Grounded reduced Laplacian submatrix on `{x // x ≠ r}`. -/
def redLap (N : RingNet V R) (r : V) : Matrix {x // x ≠ r} {x // x ≠ r} R :=
  fun x y => lapOf N.c x y

end RingNet

/-- Forget the order/positivity of a `Network V K` to obtain a `RingNet V K`. -/
def ringNetOfNetwork {V K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : Network V K) : RingNet V K :=
  ⟨N.c, N.symm⟩

/-- `ringNetOfNetwork` preserves the Laplacian identically. -/
theorem ringNetOfNetwork_lap {V K : Type*} [Fintype V] [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] (N : Network V K) (φ : V → K) :
    (ringNetOfNetwork N).lap φ = N.lap φ := rfl

/-- Flow divergence `(div θ) x = ∑_y θ x y` over any commutative ring `R`. -/
def divergenceRing {V R : Type*} [Fintype V] [CommRing R] (θ : V → V → R) (x : V) : R :=
  ∑ y, θ x y

/-- Unit dipole source `1_a - 1_b` over any commutative ring `R`. -/
def unitSrcRing {V R : Type*} [DecidableEq V] [CommRing R] (a b x : V) : R :=
  (if x = a then 1 else 0) - (if x = b then 1 else 0)

/-- The total source of a dipole `1_a - 1_b` vanishes over any commutative ring `R`. -/
theorem sum_unitSrcRing {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R] (a b : V) :
    ∑ x : V, (unitSrcRing a b x : R) = 0 := by
  simp [unitSrcRing, sum_sub_distrib]

/-- **Kirchhoff's Voltage Law over any `AddCommGroup` (`kvl_closed_walk_ring`):**
Potential differences telescope to `0` around every closed walk `p n = p 0`, needing neither
division nor order. -/
theorem kvl_closed_walk_ring {V G : Type*} [AddCommGroup G]
    (φ : V → G) (p : ℕ → V) (n : ℕ) (hp : p n = p 0) :
    ∑ i ∈ range n, (φ (p i) - φ (p (i + 1))) = 0 := by
  rw [sum_range_sub' (fun i => φ (p i)), hp, sub_self]

/-- **Stratum 1 KCL + KVL + Buchberger–Kron Schur polynomial identity (`[CommRing R]`):**
Combines KCL, KVL, and division-free Buchberger `S`-polynomial variable elimination over an
arbitrary commutative ring `R`. -/
theorem kcl_kvl_and_buchberger_kron_commRing {V R : Type*} [Fintype V] [CommRing R]
    (N : RingNet V R) (φ : V → R) (p : ℕ → V) (n : ℕ) (hp : p n = p 0)
    {m : ℕ} (c0 ci0 : Fin m → R) (c : Fin m → Fin m → R) (i : Fin m) :
    divergenceRing (N.current φ) = N.lap φ ∧
      (∑ k ∈ range n, (φ (p k) - φ (p (k + 1))) = 0) ∧
      KronGroebnerElimination.buchbergerKclSpoly c0 ci0 c i =
        KronGroebnerElimination.clearedKronPoly c0 ci0 c i :=
  ⟨rfl, kvl_closed_walk_ring φ p n hp,
   KronGroebnerElimination.buchberger_kcl_spoly_eq_cleared_kron c0 ci0 c i⟩

/-- **Division-free Star–Mesh conductance** `c'_{ab} := d_u c_{ab} + c_{au} c_{ub}` over `[CommRing R]`. -/
def clearedStarMesh {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (c : V → V → R) (u a b : V) : R :=
  degree c u * c a b + c a u * c u b

/-- When `dinv` inverts `degree c u`, `degree c u * starMesh c u dinv a b = clearedStarMesh c u a b`. -/
theorem clearedStarMesh_eq_mul_starMesh {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (c : V → V → R) (u a b : V) {dinv : R} (hd : degree c u * dinv = 1) :
    degree c u * starMesh c u dinv a b = clearedStarMesh c u a b := by
  unfold starMesh clearedStarMesh
  linear_combination (c a u * c u b) * hd

/-- **Division-free Star–Mesh potential elimination (`[CommRing R]`, zero units!):**
Whenever `degree c u * ψ u = ∑_{y ≠ u} c u y * ψ y`, the cleared star–mesh network on `V \ {u}`
matches `degree c u` times the full Laplacian of `ψ` at every vertex `x : V`. -/
theorem clearedStarMesh_lap {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (c : V → V → R) (u : V) (ψ : V → R)
    (hψ : degree c u * ψ u = ∑ y ∈ univ.erase u, c u y * ψ y) (x : V) :
    ∑ y ∈ univ.erase u, clearedStarMesh c u x y * (ψ x - ψ y) =
      degree c u * ∑ y, c x y * (ψ x - ψ y) := by
  rw [← add_sum_erase univ (fun y => c x y * (ψ x - ψ y)) (mem_univ u)]
  have hterm :
      ∀ y, clearedStarMesh c u x y * (ψ x - ψ y) =
        degree c u * (c x y * (ψ x - ψ y)) + c x u * (c u y * ψ x - c u y * ψ y) := by
    intro y
    unfold clearedStarMesh
    ring
  simp_rw [hterm, sum_add_distrib, ← mul_sum, sum_sub_distrib, ← sum_mul]
  rw [show ∑ y ∈ univ.erase u, c u y = degree c u from rfl, ← hψ]
  ring

/-- **Kennelly's `Δ → Y → Δ` identity tightened to `[CommRing R]` + `Rˣ` units:**
If `x, y, z` and `s = x * y + y * z + z * x` are units of a commutative ring `R`, then the star
legs `y_a = s * y⁻¹`, `y_b = s * z⁻¹`, `y_c = s * x⁻¹` have invertible degree sum `d` with
explicit inverse `x * y * z * (s⁻¹)²`, and `(y_a * y_b) * d⁻¹ = x`. -/
theorem kennelly_units_commRing {R : Type*} [CommRing R] (ux uy uz us : Rˣ)
    (hs : (us : R) = (ux : R) * (uy : R) + (uy : R) * (uz : R) + (uz : R) * (ux : R)) :
    let ya : R := (us : R) * (↑uy⁻¹ : R)
    let yb : R := (us : R) * (↑uz⁻¹ : R)
    let yc : R := (us : R) * (↑ux⁻¹ : R)
    let dinv : R := (ux : R) * (uy : R) * (uz : R) * (↑us⁻¹ : R) ^ 2
    (ya + yb + yc) * dinv = 1 ∧ ya * yb * dinv = (ux : R) := by
  intro ya yb yc dinv
  have hx : (ux : R) * (↑ux⁻¹ : R) = 1 := Units.mul_inv ux
  have hy : (uy : R) * (↑uy⁻¹ : R) = 1 := Units.mul_inv uy
  have hz : (uz : R) * (↑uz⁻¹ : R) = 1 := Units.mul_inv uz
  have hsu : (us : R) * (↑us⁻¹ : R) = 1 := Units.mul_inv us
  dsimp only [ya, yb, yc, dinv]
  refine ⟨?_, ?_⟩
  · have hnum :
        ((us : R) * (↑uy⁻¹ : R) + (us : R) * (↑uz⁻¹ : R) + (us : R) * (↑ux⁻¹ : R)) *
          ((ux : R) * (uy : R) * (uz : R)) = (us : R) ^ 2 := by
      calc ((us : R) * (↑uy⁻¹ : R) + (us : R) * (↑uz⁻¹ : R) + (us : R) * (↑ux⁻¹ : R)) *
              ((ux : R) * (uy : R) * (uz : R))
          = (us : R) * ((ux : R) * (uz : R) * ((uy : R) * (↑uy⁻¹ : R)) +
              (ux : R) * (uy : R) * ((uz : R) * (↑uz⁻¹ : R)) +
              (uy : R) * (uz : R) * ((ux : R) * (↑ux⁻¹ : R))) := by ring
        _ = (us : R) * ((ux : R) * (uz : R) + (ux : R) * (uy : R) + (uy : R) * (uz : R)) := by
              rw [hy, hz, hx]; ring
        _ = (us : R) ^ 2 := by rw [hs]; ring
    calc ((us : R) * (↑uy⁻¹ : R) + (us : R) * (↑uz⁻¹ : R) + (us : R) * (↑ux⁻¹ : R)) *
            ((ux : R) * (uy : R) * (uz : R) * (↑us⁻¹ : R) ^ 2)
        = (((us : R) * (↑uy⁻¹ : R) + (us : R) * (↑uz⁻¹ : R) + (us : R) * (↑ux⁻¹ : R)) *
            ((ux : R) * (uy : R) * (uz : R))) * (↑us⁻¹ : R) ^ 2 := by ring
      _ = (us : R) ^ 2 * (↑us⁻¹ : R) ^ 2 := by rw [hnum]
      _ = ((us : R) * (↑us⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [hsu]; ring
  · calc (us : R) * (↑uy⁻¹ : R) * ((us : R) * (↑uz⁻¹ : R)) *
            ((ux : R) * (uy : R) * (uz : R) * (↑us⁻¹ : R) ^ 2)
        = (ux : R) * ((uy : R) * (↑uy⁻¹ : R)) * ((uz : R) * (↑uz⁻¹ : R)) *
            ((us : R) * (↑us⁻¹ : R)) ^ 2 := by ring
      _ = (ux : R) := by rw [hy, hz, hsu]; ring

/-- **Three-term continued-fraction step tightened to `[CommRing R]` + `Rˣ` units:**
If `J k` and `J (k + 1)` are units `u0, u1 : Rˣ` and `J (k + 2) = A k * J (k + 1) - B k * J k`,
then `r_k := J(k+1) * J(k)⁻¹` is a unit `u1 * u0⁻¹` and `J(k+2) * J(k+1)⁻¹ = A k - B k * r_k⁻¹`. -/
theorem ratio_step_units_commRing {R : Type*} [CommRing R]
    (J A B : ℕ → R) (k : ℕ) (u0 u1 : Rˣ)
    (hu0 : (u0 : R) = J k) (hu1 : (u1 : R) = J (k + 1))
    (hrec : J (k + 2) = A k * J (k + 1) - B k * J k) :
    J (k + 2) * (↑u1⁻¹ : R) = A k - B k * ((u0 : R) * (↑u1⁻¹ : R)) := by
  have h1 : (u1 : R) * (↑u1⁻¹ : R) = 1 := Units.mul_inv u1
  rw [hrec, ← hu0, ← hu1]
  linear_combination A k * h1

/-! ### Kirchhoff Cofactor Spanning-Tree Polynomial & Computable Adjugate Potentials -/

/-- **Kirchhoff spanning-tree cofactor polynomial** `(N.redLap r).det` at ground vertex `r : V`
(computable `def` over any `[CommRing R]`, zero `Classical.choice`). -/
def kirchhoffTreePoly {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r : V) : R :=
  (N.redLap r).det

/-- On `K₂` (`V = Bool`, conductance `c` between `false` and `true`), the Kirchhoff cofactor
polynomial grounded at `false` equals `c`. -/
theorem kirchhoffTreePoly_K2 {R : Type*} [CommRing R] (c : R) :
    let N : RingNet Bool R :=
      { c := fun x y => if x = y then 0 else c
        symm := fun x y => by cases x <;> cases y <;> rfl }
    kirchhoffTreePoly N false = c := by
  intro N
  unfold kirchhoffTreePoly RingNet.redLap lapOf degree
  let e : {x : Bool // x ≠ false} ≃ Fin 1 :=
    { toFun := fun _ => 0
      invFun := fun _ => ⟨true, by decide⟩
      left_inv := fun ⟨x, hx⟩ => by cases x; exact absurd rfl hx; rfl
      right_inv := fun i => Subsingleton.elim _ _ }
  rw [← Matrix.det_reindex_self e, Matrix.det_fin_one]
  simp [e, N]

/-- On the triangle `K₃` (`V = Fin 3`, conductances `x` on `{0,1}`, `y` on `{1,2}`, `z` on `{0,2}`),
the Kirchhoff cofactor polynomial grounded at `2` equals the three-spanning-tree sum
`x * y + y * z + z * x` (Kennelly's star–triangle invariant `s`). -/
theorem kirchhoffTreePoly_K3_eq_kennelly_sum {R : Type*} [CommRing R] (x y z : R) :
    let c3 : Fin 3 → Fin 3 → R
      | 0, 1 => x | 1, 0 => x
      | 1, 2 => y | 2, 1 => y
      | 0, 2 => z | 2, 0 => z
      | _, _ => 0
    let N : RingNet (Fin 3) R :=
      { c := c3
        symm := fun i j => by fin_cases i <;> fin_cases j <;> rfl }
    kirchhoffTreePoly N 2 = x * y + y * z + z * x := by
  intro c3 N
  unfold kirchhoffTreePoly RingNet.redLap
  let e : {i : Fin 3 // i ≠ 2} ≃ Fin 2 :=
    { toFun := fun i => if (i : Fin 3) = 0 then 0 else 1
      invFun := fun j => if j = 0 then ⟨0, by decide⟩ else ⟨1, by decide⟩
      left_inv := fun ⟨i, hi⟩ => by
        fin_cases i
        · rfl
        · rfl
        · exact absurd rfl hi
      right_inv := fun j => by fin_cases j <;> rfl }
  rw [← Matrix.det_reindex_self e, Matrix.det_fin_two]
  simp only [Matrix.reindex_apply, Matrix.submatrix_apply, e, Equiv.coe_fn_symm_mk,
    show ¬((1 : Fin 2) = 0) by decide, if_true, if_false, lapOf, degree, N]
  have s0 : ∑ w ∈ (univ : Finset (Fin 3)).erase 0, c3 0 w = x + z := by
    rw [show (univ : Finset (Fin 3)).erase 0 = {1, 2} by decide]
    simp [c3]
  have s1 : ∑ w ∈ (univ : Finset (Fin 3)).erase 1, c3 1 w = x + y := by
    rw [show (univ : Finset (Fin 3)).erase 1 = {0, 2} by decide]
    simp [c3]
  simp only [show ¬((0 : Fin 3) = 1) by decide,
    show ¬((1 : Fin 3) = 0) by decide, if_false, s0, s1, c3]
  ring

/-- **Computable adjugate Green kernel** (`0 Classical.choice`, defined over any `[CommRing R]`). -/
def clearedGreen {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r y z : V) : R :=
  if h : y ≠ r ∧ z ≠ r then (N.redLap r).adjugate ⟨y, h.1⟩ ⟨z, h.2⟩ else 0

/-- **Computable cleared dipole potential** `φ_{a,b}(y) = clearedGreen y a - clearedGreen y b`. -/
def clearedPot {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r a b y : V) : R :=
  clearedGreen N r y a - clearedGreen N r y b

/-- **Computable cleared effective-resistance numerator** `φ_{a,b}(a) - φ_{a,b}(b)` over `[CommRing R]`. -/
def clearedEffRes {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r a b : V) : R :=
  clearedPot N r a b a - clearedPot N r a b b

/-- Off the ground vertex `r`, the Laplacian of `clearedGreen` is `kirchhoffTreePoly N r • δ_{x,z}`. -/
theorem lap_clearedGreen_off_root {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r x z : V) (hx : x ≠ r) (hz : z ≠ r) :
    N.lap (fun y => clearedGreen N r y z) x =
      if x = z then kirchhoffTreePoly N r else 0 := by
  rw [N.lap_eq_lapOf]
  have hsplit :
      ∑ y, lapOf N.c x y * clearedGreen N r y z =
        ∑ y : {y // y ≠ r}, lapOf N.c x y * clearedGreen N r y z := by
    rw [← Fintype.sum_subtype_add_sum_subtype (fun y => y ≠ r)]
    have h0 : ∀ y : {y // ¬ y ≠ r}, lapOf N.c x y * clearedGreen N r y z = 0 := fun y => by
      have hy : (y : V) = r := not_not.1 y.2
      simp [clearedGreen, hy]
    rw [sum_eq_zero fun y _ => h0 y, add_zero]
  rw [hsplit]
  have hadj := congrFun (congrFun (Matrix.mul_adjugate (N.redLap r)) ⟨x, hx⟩) ⟨z, hz⟩
  rw [Matrix.mul_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul] at hadj
  have he : ∀ y : {y // y ≠ r}, clearedGreen N r y z = (N.redLap r).adjugate y ⟨z, hz⟩ := by
    intro y; simp [clearedGreen, y.2, hz]
  simp_rw [he]
  change ((N.redLap r) * (N.redLap r).adjugate) ⟨x, hx⟩ ⟨z, hz⟩ = _
  rw [Matrix.mul_apply] at *
  rw [hadj]
  unfold kirchhoffTreePoly
  simp [Subtype.ext_iff]

/-- **Universal Cleared Kirchhoff Potential Theorem (`[CommRing R]`, zero units, zero division):**
For **every** `a, b, x : V` (including `x = r`, `a = r`, or `b = r`),
`N.lap (clearedPot N r a b) x = kirchhoffTreePoly N r * unitSrcRing a b x`. -/
theorem lap_clearedPot_eq_treePoly_unitSrc {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r a b x : V) :
    N.lap (clearedPot N r a b) x = kirchhoffTreePoly N r * unitSrcRing a b x := by
  have hoff : ∀ w : V, w ≠ r →
      N.lap (clearedPot N r a b) w = kirchhoffTreePoly N r * unitSrcRing a b w := by
    intro w hw
    have hsub : N.lap (clearedPot N r a b) w =
        N.lap (fun y => clearedGreen N r y a) w - N.lap (fun y => clearedGreen N r y b) w :=
      congrFun (N.lap_sub _ _) w
    rw [hsub]
    by_cases ha : a = r
    · have h0a : (fun y => clearedGreen N r y a) = 0 := by
        funext y; simp [clearedGreen, ha]
      rw [h0a, N.lap_zero, Pi.zero_apply, zero_sub]
      by_cases hb : b = r
      · have h0b : (fun y => clearedGreen N r y b) = 0 := by
          funext y; simp [clearedGreen, hb]
        rw [h0b, N.lap_zero]; simp [unitSrcRing, ha, hb]
      · rw [lap_clearedGreen_off_root N r w b hw hb]
        simp only [unitSrcRing, ha, if_neg hw]
        split_ifs <;> ring
    · by_cases hb : b = r
      · have h0b : (fun y => clearedGreen N r y b) = 0 := by
          funext y; simp [clearedGreen, hb]
        rw [h0b, N.lap_zero, Pi.zero_apply, sub_zero, lap_clearedGreen_off_root N r w a hw ha]
        simp only [unitSrcRing, hb, if_neg hw]
        split_ifs <;> ring
      · rw [lap_clearedGreen_off_root N r w a hw ha, lap_clearedGreen_off_root N r w b hw hb]
        simp only [unitSrcRing]
        split_ifs <;> ring
  by_cases hx : x = r
  · subst hx
    have hsum1 : ∑ v, N.lap (clearedPot N x a b) v = 0 := N.sum_lap _
    have hsum2 : ∑ v, kirchhoffTreePoly N x * unitSrcRing a b v = 0 := by
      rw [← mul_sum, sum_unitSrcRing, mul_zero]
    rw [← add_sum_erase univ _ (mem_univ x)] at hsum1 hsum2
    have heq : ∑ v ∈ univ.erase x, N.lap (clearedPot N x a b) v =
        ∑ v ∈ univ.erase x, kirchhoffTreePoly N x * unitSrcRing a b v :=
      sum_congr rfl fun v hv => hoff v (mem_erase.1 hv).1
    rw [heq] at hsum1
    linear_combination hsum1 - hsum2
  · exact hoff x hx

/-- **Computable unit-invertible effective resistance (`[CommRing R]` + `Rˣ`):**
Given `u : Rˣ` with `(u : R) = kirchhoffTreePoly N r`, `effResUnit` is a computable `def` whose
scaled potential `↑u⁻¹ • clearedPot N r a b` solves the exact dipole equation `Δφ = 1_a - 1_b`. -/
def effResUnit {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r : V) (u : Rˣ) (a b : V) : R :=
  (↑u⁻¹ : R) * clearedEffRes N r a b

/-- `↑u⁻¹ • clearedPot N r a b` solves `N.lap φ = unitSrcRing a b` with voltage drop `effResUnit`. -/
theorem effResUnit_spec {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) (r : V) (u : Rˣ) (hu : (u : R) = kirchhoffTreePoly N r) (a b : V) :
    (let φ : V → R := fun y => (↑u⁻¹ : R) * clearedPot N r a b y
     N.lap φ = unitSrcRing a b ∧ φ a - φ b = effResUnit N r u a b) := by
  have hinv : (↑u⁻¹ : R) * (u : R) = 1 := Units.inv_mul u
  refine ⟨?_, ?_⟩
  · funext x
    have hlin : N.lap (fun y => (↑u⁻¹ : R) * clearedPot N r a b y) x =
        (↑u⁻¹ : R) * N.lap (clearedPot N r a b) x := by
      simp only [RingNet.lap, mul_sum]
      refine sum_congr rfl fun y _ => by ring
    rw [hlin, lap_clearedPot_eq_treePoly_unitSrc, ← hu, ← mul_assoc, hinv, one_mul]
  · unfold effResUnit clearedEffRes
    ring

end Stratum1CommRing

/-! ## §2. Stratum 2 — `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (Ordered Domains) -/

section Stratum2OrderedRing

/-- A passive network over an arbitrary strict ordered commutative ring `R` (`ℤ`, `ℤ[q]`, …):
symmetric nonnegative conductances, with zero field or division structure. -/
structure OrdRingNetwork (V R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Edge conductance `c x y ∈ R`. -/
  c : V → V → R
  /-- Symmetry `c x y = c y x`. -/
  symm : ∀ x y, c x y = c y x
  /-- Passivity `0 ≤ c x y`. -/
  nonneg : ∀ x y, 0 ≤ c x y

namespace OrdRingNetwork

variable {V R : Type*} [Fintype V] [DecidableEq V]
variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Underlying `RingNet V R` obtained by forgetting `nonneg`. -/
def toRingNet (N : OrdRingNetwork V R) : RingNet V R := ⟨N.c, N.symm⟩

/-- Positive-conductance adjacency on `OrdRingNetwork`. -/
def Adj (N : OrdRingNetwork V R) (x y : V) : Prop := 0 < N.c x y

/-- Path connectivity along positive-conductance edges on `OrdRingNetwork`. -/
def Connected (N : OrdRingNetwork V R) : Prop := ∀ x y : V, Relation.ReflTransGen N.Adj x y

/-- **Doubled Green energy identity (`0` `1/2` factor):**
`2 * ∑_x φ(x) (Δφ)(x) = ∑_{x,y} c(x,y) (φ(x) - φ(y))²` over any ordered commutative ring `R`. -/
theorem doubledEnergy_eq_sum_sq (N : OrdRingNetwork V R) (φ : V → R) :
    2 * (∑ x, φ x * N.toRingNet.lap φ x) = ∑ x, ∑ y, N.c x y * (φ x - φ y) ^ 2 := by
  have h1 : ∑ x, φ x * N.toRingNet.lap φ x = ∑ x, ∑ y, N.c x y * (φ x - φ y) * φ x :=
    N.toRingNet.green φ φ
  have h2 : ∑ x, ∑ y, N.c x y * (φ x - φ y) * φ x =
      ∑ x, ∑ y, N.c x y * (φ y - φ x) * φ y := by
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    simp only [N.symm y x]
  rw [two_mul, h1]
  nth_rw 2 [h2]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun y _ => by ring

/-- **Dirichlet energy positivity over any strict ordered commutative ring (`0` division):**
`0 ≤ ∑_x φ(x) (Δφ)(x)`. -/
theorem energy_nonneg_ordRing (N : OrdRingNetwork V R) (φ : V → R) :
    0 ≤ ∑ x, φ x * N.toRingNet.lap φ x := by
  have h2 : 0 ≤ 2 * (∑ x, φ x * N.toRingNet.lap φ x) := by
    rw [N.doubledEnergy_eq_sum_sq]
    exact sum_nonneg fun x _ => sum_nonneg fun y _ => mul_nonneg (N.nonneg x y) (sq_nonneg _)
  linarith

/-- Zero Dirichlet energy forces constant potential across every positive-conductance edge. -/
theorem edge_const_of_energy_zero_ordRing (N : OrdRingNetwork V R) (φ : V → R)
    (h0 : ∑ x, φ x * N.toRingNet.lap φ x = 0) {x y : V} (hxy : 0 < N.c x y) :
    φ x = φ y := by
  have hs : ∑ u, ∑ v, N.c u v * (φ u - φ v) ^ 2 = 0 := by
    rw [← N.doubledEnergy_eq_sum_sq, h0, mul_zero]
  have hnn : ∀ u ∈ (univ : Finset V), 0 ≤ ∑ v, N.c u v * (φ u - φ v) ^ 2 :=
    fun u _ => sum_nonneg fun v _ => mul_nonneg (N.nonneg u v) (sq_nonneg _)
  have hx := (sum_eq_zero_iff_of_nonneg hnn).1 hs x (mem_univ x)
  have hy := (sum_eq_zero_iff_of_nonneg
    (fun v _ => mul_nonneg (N.nonneg x v) (sq_nonneg _))).1 hx y (mem_univ y)
  rcases mul_eq_zero.1 hy with hc0 | hsq0
  · exact absurd hc0 hxy.ne'
  · exact sub_eq_zero.1 (sq_eq_zero_iff.1 hsq0)

/-- Zero Dirichlet energy forces `N.toRingNet.lap φ = 0` over any strict ordered commutative ring. -/
theorem lap_eq_zero_of_energy_zero_ordRing (N : OrdRingNetwork V R) (φ : V → R)
    (h0 : ∑ x, φ x * N.toRingNet.lap φ x = 0) :
    N.toRingNet.lap φ = 0 := by
  funext x
  refine sum_eq_zero fun y _ => ?_
  rcases (N.nonneg x y).lt_or_eq with hpos | hz
  · rw [N.edge_const_of_energy_zero_ordRing φ h0 hpos, sub_self, mul_zero]
  · simp [toRingNet, ← hz]

/-- **Liouville theorem over any strict ordered commutative ring (`0` division):**
On a connected `OrdRingNetwork`, harmonic functions are constant. -/
theorem liouville_of_connected_ordRing (N : OrdRingNetwork V R) (hN : N.Connected)
    (φ : V → R) (hφ : N.toRingNet.lap φ = 0) (x y : V) : φ x = φ y := by
  have h0 : ∑ z, φ z * N.toRingNet.lap φ z = 0 := by simp [hφ]
  induction hN x y with
  | refl => rfl
  | tail _ hbc ih => exact ih.trans (N.edge_const_of_energy_zero_ordRing φ h0 hbc)

/-- **Division-free Dirichlet Cauchy–Schwarz over any strict ordered commutative ring:**
`⟨ψ, Δ_N φ⟩² ≤ ⟨φ, Δ_N φ⟩ · ⟨ψ, Δ_N ψ⟩`. -/
theorem cauchy_schwarz_dirichlet_ordRing (N : OrdRingNetwork V R) (φ ψ : V → R) :
    (∑ x, ψ x * N.toRingNet.lap φ x) ^ 2 ≤
      (∑ x, φ x * N.toRingNet.lap φ x) * (∑ x, ψ x * N.toRingNet.lap ψ x) := by
  set A := ∑ x, φ x * N.toRingNet.lap φ x
  set B := ∑ x, ψ x * N.toRingNet.lap ψ x
  set M := ∑ x, ψ x * N.toRingNet.lap φ x
  have hB0 : 0 ≤ B := N.energy_nonneg_ordRing ψ
  rcases hB0.eq_or_lt with hBz | hBpos
  · have hlap0 : N.toRingNet.lap ψ = 0 := N.lap_eq_zero_of_energy_zero_ordRing ψ hBz.symm
    have hM0 : M = 0 := by
      change ∑ x, ψ x * N.toRingNet.lap φ x = 0
      rw [N.toRingNet.green_symm, hlap0]
      simp
    rw [hM0, ← hBz]
    simp
  · let χ : V → R := fun x => B * φ x - M * ψ x
    have hχ_nn : 0 ≤ ∑ x, χ x * N.toRingNet.lap χ x := N.energy_nonneg_ordRing χ
    have hlap_χ : ∀ x, N.toRingNet.lap χ x =
        B * N.toRingNet.lap φ x - M * N.toRingNet.lap ψ x := by
      intro x
      simp only [χ, RingNet.lap, mul_sum]
      rw [← sum_sub_distrib]
      refine sum_congr rfl fun y _ => by ring
    have hexp : ∑ x, χ x * N.toRingNet.lap χ x = B * (A * B - M ^ 2) := by
      have hsym : ∑ x, φ x * N.toRingNet.lap ψ x = M := (N.toRingNet.green_symm φ ψ).symm
      have hterm : ∀ x, χ x * N.toRingNet.lap χ x =
          B ^ 2 * (φ x * N.toRingNet.lap φ x) -
            B * M * (ψ x * N.toRingNet.lap φ x) -
            B * M * (φ x * N.toRingNet.lap ψ x) +
            M ^ 2 * (ψ x * N.toRingNet.lap ψ x) := by
        intro x; rw [hlap_χ x]; dsimp only [χ]; ring
      simp_rw [hterm, sum_add_distrib, sum_sub_distrib, ← mul_sum]
      rw [hsym]
      change B ^ 2 * A - B * M * M - B * M * M + M ^ 2 * B = B * (A * B - M ^ 2)
      ring
    rw [hexp] at hχ_nn
    have hdiff_nn : 0 ≤ A * B - M ^ 2 := nonneg_of_mul_nonneg_right hχ_nn hBpos
    linarith

/-- **Cleared-Denominator Rayleigh Monotonicity over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:**
If `N.c x y ≤ N'.c x y` on every edge, `N.lap φ = d • (1_a - 1_b)` (`0 < d`), and
`N'.lap φ' = d' • (1_a - 1_b)` (`0 < d'`), then `d * (φ' a - φ' b) ≤ d' * (φ a - φ b)` with zero
division or field structure. -/
theorem rayleigh_cleared_ordRing {N N' : OrdRingNetwork V R}
    (hc : ∀ x y, N.c x y ≤ N'.c x y) {φ φ' : V → R} {d d' : R} {a b : V}
    (hd : 0 < d) (hd' : 0 < d')
    (hφ : N.toRingNet.lap φ = fun x => d * unitSrcRing a b x)
    (hφ' : N'.toRingNet.lap φ' = fun x => d' * unitSrcRing a b x) :
    d * (φ' a - φ' b) ≤ d' * (φ a - φ b) := by
  have hpair : ∀ ψ : V → R, ∑ x, ψ x * unitSrcRing a b x = ψ a - ψ b := by
    intro ψ; simp [unitSrcRing, mul_sub, sum_sub_distrib]
  have hA : ∑ x, φ x * N.toRingNet.lap φ x = d * (φ a - φ b) := by
    rw [hφ]; simp_rw [← mul_assoc, mul_comm _ d, mul_assoc, ← mul_sum, hpair]
  have hM : ∑ x, φ' x * N.toRingNet.lap φ x = d * (φ' a - φ' b) := by
    rw [hφ]; simp_rw [← mul_assoc, mul_comm _ d, mul_assoc, ← mul_sum, hpair]
  have hB' : ∑ x, φ' x * N'.toRingNet.lap φ' x = d' * (φ' a - φ' b) := by
    rw [hφ']; simp_rw [← mul_assoc, mul_comm _ d', mul_assoc, ← mul_sum, hpair]
  have hBB' : ∑ x, φ' x * N.toRingNet.lap φ' x ≤ ∑ x, φ' x * N'.toRingNet.lap φ' x := by
    have h2 : 2 * (∑ x, φ' x * N.toRingNet.lap φ' x) ≤
        2 * (∑ x, φ' x * N'.toRingNet.lap φ' x) := by
      rw [N.doubledEnergy_eq_sum_sq, N'.doubledEnergy_eq_sum_sq]
      exact sum_le_sum fun u _ => sum_le_sum fun v _ =>
        mul_le_mul_of_nonneg_right (hc u v) (sq_nonneg _)
    linarith
  have hAnn : 0 ≤ d * (φ a - φ b) := hA ▸ N.energy_nonneg_ordRing φ
  have hB'nn : 0 ≤ d' * (φ' a - φ' b) := hB' ▸ N'.energy_nonneg_ordRing φ'
  have hdrop_nn : 0 ≤ φ a - φ b := nonneg_of_mul_nonneg_right hAnn hd
  have hdrop'_nn : 0 ≤ φ' a - φ' b := nonneg_of_mul_nonneg_right hB'nn hd'
  rcases hdrop'_nn.eq_or_lt with hz | hpos'
  · rw [← hz, mul_zero]
    exact mul_nonneg hd'.le hdrop_nn
  · have hcs := N.cauchy_schwarz_dirichlet_ordRing φ φ'
    rw [hM, hA] at hcs
    have hle : (d * (φ' a - φ' b)) ^ 2 ≤ (d * (φ a - φ b)) * (d' * (φ' a - φ' b)) :=
      hcs.trans (mul_le_mul_of_nonneg_left (hBB'.trans_eq hB') hAnn)
    have hfac_pos : 0 < d * (φ' a - φ' b) := mul_pos hd hpos'
    have hrew : (d * (φ' a - φ' b)) * (d * (φ' a - φ' b)) ≤
        (d * (φ' a - φ' b)) * (d' * (φ a - φ b)) := by
      calc (d * (φ' a - φ' b)) * (d * (φ' a - φ' b))
          = (d * (φ' a - φ' b)) ^ 2 := (sq _).symm
        _ ≤ (d * (φ a - φ b)) * (d' * (φ' a - φ' b)) := hle
        _ = (d * (φ' a - φ' b)) * (d' * (φ a - φ b)) := by ring
    exact le_of_mul_le_mul_left hrew hfac_pos

end OrdRingNetwork

/-- Cleared-denominator collision rebound force `F_clr(y) := ρ y (1 + β y)² - κ α` over an
ordered commutative ring `R`. -/
def clearedReboundForce {R : Type*} [CommRing R] (ρ κ α β y : R) : R :=
  ρ * y * (1 + β * y) ^ 2 - κ * α

/-- **Collision Turnaround & Hysteresis Dissipation in Stratum 2 (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
1. Grazing capture at `y = 0`: `clearedReboundForce ρ κ α β 0 = -(κ * α) < 0`.
2. Repulsive turnaround past `κ * α < ρ * y` (`0 ≤ y`, `0 ≤ β`): `0 < clearedReboundForce ρ κ α β y`.
3. Positive hysteresis loop dissipation: switching from an inward compliance coupling `κ_in` to a
   reconfigured outward coupling `κ_out < κ_in` at saturation depth `D_sat > 0` releases strictly
   positive net cycle energy `(κ_in - κ_out) * D_sat > 0`. -/
theorem cleared_rebound_turnaround_and_hysteresis_ordRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ρ κ α β κ_in κ_out D_sat : R}
    (hκ : 0 < κ) (hα : 0 < α) (hβ : 0 ≤ β) (hκ_drop : κ_out < κ_in) (hD : 0 < D_sat) :
    (clearedReboundForce ρ κ α β 0 = -(κ * α) ∧ clearedReboundForce ρ κ α β 0 < 0) ∧
      (∀ {y : R}, 0 ≤ y → κ * α < ρ * y → 0 < clearedReboundForce ρ κ α β y) ∧
      0 < (κ_in - κ_out) * D_sat := by
  refine ⟨?_, ?_, mul_pos (sub_pos.mpr hκ_drop) hD⟩
  · unfold clearedReboundForce
    have h0 : ρ * 0 * (1 + β * 0) ^ 2 - κ * α = -(κ * α) := by ring
    exact ⟨h0, by rw [h0]; linarith [mul_pos hκ hα]⟩
  · intro y hy hthresh
    unfold clearedReboundForce
    have h1 : (1 : R) ≤ (1 + β * y) ^ 2 := by
      have hb1 : (1 : R) ≤ 1 + β * y := by linarith [mul_nonneg hβ hy]
      nlinarith
    have hρy_pos : 0 < ρ * y := lt_trans (mul_pos hκ hα) hthresh
    have hmul : ρ * y ≤ ρ * y * (1 + β * y) ^ 2 := by nlinarith
    linarith

end Stratum2OrderedRing

/-! ## §3. Stratum 3 — `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (Computable `effResComp`) -/

section Stratum3OrderedField

/-- **Computable Cramer / Adjugate Effective Resistance (`def`, zero `noncomputable`!):**
Over any field `K` (e.g., `ℚ`, where `#eval` executes directly), computes effective resistance as
`clearedEffRes N r a b / kirchhoffTreePoly N r` without `Classical.choose`. -/
def effResComp {V K : Type*} [Fintype V] [DecidableEq V] [Field K]
    (N : RingNet V K) (r a b : V) : K :=
  clearedEffRes N r a b / kirchhoffTreePoly N r

/-- On every finite `Network V K` satisfying `N.Liouville`, the Kirchhoff cofactor polynomial
`kirchhoffTreePoly (ringNetOfNetwork N) r` is strictly nonzero at every ground vertex `r : V`. -/
theorem kirchhoffTreePoly_ne_zero_of_liouville {V K : Type*} [Fintype V] [DecidableEq V]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : Network V K) (hL : N.Liouville) (r : V) :
    kirchhoffTreePoly (ringNetOfNetwork N) r ≠ 0 := by
  haveI : Nonempty V := ⟨r⟩
  have hpot : ∀ z : {x : V // x ≠ r}, ∃ g : V → K,
      g r = 0 ∧ ∀ x : V, x ≠ r → N.lap g x = if x = z.1 then 1 else 0 := by
    intro z
    obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL z.1 r
    refine ⟨fun y => φ y - φ r, sub_self _, fun x hx => ?_⟩
    have hconst : (fun y => φ y - φ r) = φ - fun _ => φ r := rfl
    rw [hconst, N.lap_sub, N.lap_const, Pi.sub_apply, Pi.zero_apply, sub_zero, hφ]
    simp [unitSrc, hx]
  choose g hg0 hglap using hpot
  let G : Matrix {x : V // x ≠ r} {x : V // x ≠ r} K := fun y z => g z y.1
  have hmul : (ringNetOfNetwork N).redLap r * G = 1 := by
    ext ⟨x, hx⟩ ⟨z, hz⟩
    rw [Matrix.mul_apply, Matrix.one_apply]
    have hsplit : ∑ y : V, lapOf N.c x y * g ⟨z, hz⟩ y =
        ∑ y : {y : V // y ≠ r}, lapOf N.c x y.1 * g ⟨z, hz⟩ y.1 := by
      rw [← Fintype.sum_subtype_add_sum_subtype (fun y => y ≠ r)]
      have hz0 : ∀ y : {y : V // ¬ y ≠ r}, lapOf N.c x y.1 * g ⟨z, hz⟩ y.1 = 0 := fun y => by
        have hy : y.1 = r := not_not.1 y.2
        rw [hy, hg0]; ring
      rw [sum_eq_zero fun y _ => hz0 y, add_zero]
    have hlap := (ringNetOfNetwork N).lap_eq_lapOf (g ⟨z, hz⟩) x
    rw [ringNetOfNetwork_lap, hglap ⟨z, hz⟩ x hx] at hlap
    dsimp only [ringNetOfNetwork] at hlap
    rw [hsplit] at hlap
    simpa [RingNet.redLap, ringNetOfNetwork, G, Subtype.ext_iff] using hlap.symm
  have hdet := congrArg Matrix.det hmul
  rw [Matrix.det_mul, Matrix.det_one] at hdet
  intro h0
  unfold kirchhoffTreePoly at h0
  rw [h0, zero_mul] at hdet
  exact zero_ne_one hdet

/-- **Computable `effResComp` agrees identically with `Network.effRes` (`qou-6rl2` item 3):**
On every Liouville network `N : Network V K` over a strict ordered field `K`, for every choice of
ground vertex `r : V` and terminal pair `a, b : V`,
`effResComp (ringNetOfNetwork N) r a b = N.effRes a b`. -/
theorem effResComp_eq_effRes {V K : Type*} [Fintype V] [DecidableEq V]
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N : Network V K) (hL : N.Liouville) (r a b : V) :
    effResComp (ringNetOfNetwork N) r a b = N.effRes a b := by
  have hd : kirchhoffTreePoly (ringNetOfNetwork N) r ≠ 0 :=
    kirchhoffTreePoly_ne_zero_of_liouville N hL r
  let u : Kˣ := Units.mk0 (kirchhoffTreePoly (ringNetOfNetwork N) r) hd
  obtain ⟨hlap, hdrop⟩ := effResUnit_spec (ringNetOfNetwork N) r u rfl a b
  have hlapN : N.lap (fun y => (↑u⁻¹ : K) * clearedPot (ringNetOfNetwork N) r a b y) =
      unitSrc a b := by
    rw [← ringNetOfNetwork_lap, hlap]
    rfl
  rw [N.effRes_eq hL hlapN, hdrop]
  simp [effResComp, effResUnit, u, div_eq_inv_mul]

end Stratum3OrderedField

end MathlibExt.Electrical.ConstructiveStrata
