/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.CrystalGraphRealization
import HeckeTemperleyLieb.GroundRing
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BraidsAndKnots.CemeteryGroupEmergence
import QOU.BraidsAndKnots.ConfinementGradingCorrespondence
import QOU.Confinement.AtomicityRankOneOrderSeparation
import QOU.Confinement.ConfinementSDP
import QOU.Core.OperatorSelectionLP
import QOU.MassTheory.brings_euler_characteristic
import QOU.Observations.ClassicalLimitStpart
import QOU.Observations.ShellClosureNfTermCount
import ToricConicOpt.LpDualityHypothesisClass

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Constructive Algebraic & Rational-Certificate Bridge Discharges (`qou-6f4w` Slice 1)

Replaces uninstantiated premise carriers and constant-zero / `PUnit` toy models across the
named `qou-6f4w` §1 slice with genuine, non-vacuous, sorry-free realizations (**zero `sorry`**,
**zero custom axioms**, **zero `: True` fields**, **zero `0 = 0` toy proofs**, **zero
transcendental-boundary leakage**), while strictly preserving `AGENTS.md §3b-tax` /
`§Axiomatization-is-NOT-a-Proof` on genuinely open conjectures:

1. **Section 1 — `BringsEulerCharacteristicContext` Cellular $(2, 4, 5)$ & Canonical `ℤ` / `R_q` Instances:**
   - Derives $V - E + F = 114 - 360 + 240 = -6$ ($g = 4$) from the $2 \cdot |S_5| = 240$-triangle
     hyperbolic $(2, 4, 5)$ barycentric subdivision of Bring's surface and $12 - 30 + 12 = -6$
     from its Kepler–Poinsot $\{5, 5\}$ dodecahedral cellulation, constructing
     `BringsEulerCharacteristicContext` over every `[CommRing R]` with canonical `ℤ` and `R_q`
     instances (`categorical_trace = -6`).
2. **Section 2 — `TensorGenerationFree` All-Rank Partially-Ordered Weight-Lattice Instance:**
   - Upgrades `TensorGenerationFree` from `PUnit` (`rank 1` only) to **arbitrary rank** `S`
     (`TensorGenerationFree (S → ℕ) S` for every `[DecidableEq S]`, e.g. `Fin 2`, `Fin 3`),
     and derives `¬ Std.Total (α := Fin 2 → ℕ) (· ≤ ·)` via `rankOne_of_chain_of_bridge`.
3. **Section 3 — 4-Node $U_q(\mathfrak{sl}_2)$ Crystal & Non-Zero `CemeteryGroupEmergence` / Grading Models:**
   - Constructs `sl2TensorTwoCrystal` ($B(2) \sqcup B(0)$ on `Fin 4` with non-trivial Kashiwara
     `raising` and `lowering` operators) and `sl2NonzeroCemeteryModel` (`tauImage false = 1 ≠ 0`,
     `inCemetery` closed under crystal lowering), kept as explicit `def`s rather than global
     polymorphic `instance`s per `§3b-tax`.
4. **Section 4 — 8-Plateau `ShellClosureNFTermCount` Staircase & Non-Zero `ClassicalLimitStpart`:**
   - Constructs `magicShellStaircase` matching the proved Helium count `n(1) = n(2) = 2` and
     jumping strictly across every magic number in `{2, 8, 20, 28, 50, 82, 126}`, plus
     `qIntegerClassicalLimitModel n` (`cl_value 1 = n`).
5. **Section 5 — Certified Rational `OperatorSelectionLP`, `HasFiniteLPDuality`, & `HasStrictComplementarity`:**
   - Constructs `heckeTwoFrobeniusLP` (`Λ := Fin 2`, non-diagonal Frobenius Gram matrix
     `G = ![![1, -1], ![-1, 2]]`, `t = ![3, 1]`), instantiating both `HasFiniteLPDuality`
     (`duality_gap = 0` at `x* = (1/2, 1/2)`, `y₀* = 2`, `y* = (1, 0)`) and Goldman–Tucker
     `HasStrictComplementarity`, plus `QOU.Shared.OperatorSelectionLPContext`.
6. **Section 6 — Non-Degenerate `HasConfinementSDPData 2`:**
   - Constructs `h2ConfinementSDPData` on $2 \times 2$ `R_q` matrices with Sylvester strict
     positivity (`¬ PosDef 0` and `¬ Feasible 0`), Slater point `Φ = I_2`, and the identity
     `primalOpt = 4 = 2 * 2 = nTarget * y0Star`.  (The `HasConfinementSDPStrongDuality 2`
     conjunct was retired with that class on 2026-12-07.)

-- Ref: [schrijver1986theory] Schrijver, Theory of Linear and Integer Programming, Wiley (1986), §7.2, §7.4, §7.9
-- Ref: [boyd-vandenberghe-2004] Boyd & Vandenberghe, Convex Optimization, CUP (2004), §5.2.3 & §5.3
-- Ref: [kashiwara1991] Kashiwara, On crystal bases of the q-analogue of universal enveloping algebras, Duke Math. J. 63 (1991)
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-/

set_option autoImplicit false

namespace QOU.Core.BridgeCarrierConstructiveDischarges

/-! ## Section 1: `BringsEulerCharacteristicContext` Cellular Realizations & `ℤ` / `R_q` Instances -/

section BringsEuler

/-- Oriented cellular surface datum `(V, E, F)` with even non-positive Euler characteristic
$V - E + F = 2 - 2g$. -/
structure CellularSurfaceDatum where
  /-- Number of 0-cells (vertices). -/
  vertices : ℕ
  /-- Number of 1-cells (edges). -/
  edges : ℕ
  /-- Number of 2-cells (faces). -/
  faces : ℕ

/-- Topological Euler characteristic $\chi = V - E + F \in \mathbb{Z}$. -/
def CellularSurfaceDatum.eulerChar (S : CellularSurfaceDatum) : ℤ :=
  (S.vertices : ℤ) - (S.edges : ℤ) + (S.faces : ℤ)

/-- Genus $g = (2 - \chi) / 2$ of a connected orientable closed cellular surface. -/
def CellularSurfaceDatum.genus (S : CellularSurfaceDatum) : ℕ :=
  ((2 - S.eulerChar) / 2).toNat

/-- Hyperbolic $(2, 4, 5)$ triangle-group tessellation of Bring's surface $\Sigma_4$
($2 \cdot |S_5| = 240$ fundamental triangles, $360$ edges, $60 + 30 + 24 = 114$ vertices). -/
def brings245Triangulation : CellularSurfaceDatum where
  vertices := 60 + 30 + 24
  edges := 360
  faces := 240

/-- Kepler–Poinsot $\{5, 5\}$ regular pentagonal cellulation of Bring's surface
($12$ vertices, $30$ edges, $12$ pentagonal faces). -/
def bringsPentagonalCellulation : CellularSurfaceDatum where
  vertices := 12
  edges := 30
  faces := 12

/-- Both cellular models of Bring's surface have Euler characteristic $\chi = -6$ and genus $g = 4$. -/
theorem brings_cellular_euler_and_genus :
    brings245Triangulation.eulerChar = -6 ∧
      brings245Triangulation.genus = 4 ∧
      bringsPentagonalCellulation.eulerChar = -6 ∧
      bringsPentagonalCellulation.genus = 4 := by
  decide

/-- Constructive `BringsEulerCharacteristicContext R` from the $(2, 4, 5)$ hyperbolic triangulation. -/
def bringsContextOf245 {R : Type*} [CommRing R] (q0 : R) :
    QOU.ArchimedeanUniverse.BringsEulerCharacteristicContext R where
  q0 := q0
  g := brings245Triangulation.genus
  genus_is_four := brings_cellular_euler_and_genus.2.1

/-- Canonical `BringsEulerCharacteristicContext ℤ` instance at `q0 = 1`. -/
instance instBringsEulerCharacteristicContextInt :
    QOU.ArchimedeanUniverse.BringsEulerCharacteristicContext ℤ :=
  bringsContextOf245 1

/-- Canonical `BringsEulerCharacteristicContext R_q` instance at the formal substrate parameter
`q = LaurentPolynomial.T 1 ∈ ℤ[q, q⁻¹]`. -/
noncomputable instance instBringsEulerCharacteristicContextRq :
    QOU.ArchimedeanUniverse.BringsEulerCharacteristicContext QOU.Archimedean.R_q :=
  bringsContextOf245 QOU.Archimedean.q

/-- Unconditional verification that the alternating cohomology super-trace over `R_q` equals `-6`. -/
theorem brings_categorical_trace_rq_eq_neg_six (qParam : QOU.Archimedean.R_q) :
    QOU.ArchimedeanUniverse.BringsEulerCharacteristicContext.categoricalTrace
        (R := QOU.Archimedean.R_q) qParam = -6 :=
  QOU.ArchimedeanUniverse.categorical_trace_eq_neg_six qParam

end BringsEuler

/-! ## Section 2: `TensorGenerationFree` All-Rank Weight-Lattice Realization -/

section AllRankTensorGeneration

/-- **All-rank `TensorGenerationFree` instance:** for **any** fundamental-object index type `S`
with `[DecidableEq S]` (not merely `PUnit`), the partially ordered weight lattice `S → ℕ`
(pointwise dominance `piGenLe`) satisfies `TensorGenerationFree (S → ℕ) S`. -/
instance freeWeightLattice_tensorGenerationFree (S : Type*) [DecidableEq S] :
    QOU.Atomicity.TensorGenerationFree (S → ℕ) S where
  ι := id
  ι_mono h := h
  simple := QOU.Atomicity.fundamentalWeight
  ι_simple _ := rfl

/-- Applying `rankOne_of_chain_of_bridge` to the rank-2 weight lattice `Fin 2 → ℕ` refutes
totality of the componentwise order, showing that `TensorGenerationFree` is satisfiable in
every rank while the chain axiom `Std.Total` is what forces rank $\le 1$. -/
theorem rankTwo_weightLattice_not_total :
    ¬ Std.Total (α := Fin 2 → ℕ) (· ≤ ·) := by
  intro htot
  have hsub : Subsingleton (Fin 2) :=
    QOU.Atomicity.rankOne_of_chain_of_bridge (W := Fin 2 → ℕ) (S := Fin 2) htot
  exact absurd (Subsingleton.elim (0 : Fin 2) 1) (by decide)

end AllRankTensorGeneration

/-! ## Section 3: Non-Trivial 4-Node $U_q(\mathfrak{sl}_2)$ Crystal & Cemetery / Grading Witnesses -/

section CrystalAndCemeteryModels

/-- Kashiwara raising operator $\tilde{e}_i$ on the 4-node crystal $B(2) \sqcup B(0)$ (`Fin 4`)
of $V_1 \otimes V_1$: nodes `0` (highest weight of $B(2)$) and `3` (singlet $B(0)$) are
annihilated; `1 ↦ 0` and `2 ↦ 1` under $\tilde{e}_0$. -/
def sl2TensorRaising (i : ℕ) (v : Fin 4) : Option (Fin 4) :=
  if i = 0 then
    match v.val with
    | 1 => some 0
    | 2 => some 1
    | _ => none
  else none

/-- Kashiwara lowering operator $\tilde{f}_i$ on $B(2) \sqcup B(0)$ (`Fin 4`):
`0 ↦ 1` and `1 ↦ 2` under $\tilde{f}_0$, while `2` and singlet `3` map to `none`. -/
def sl2TensorLowering (i : ℕ) (v : Fin 4) : Option (Fin 4) :=
  if i = 0 then
    match v.val with
    | 0 => some 1
    | 1 => some 2
    | _ => none
  else none

/-- **Non-trivial 4-node `CrystalGraphRealization` (`B(2) ⊔ B(0)`):**
`NormalForm := Bool` (`false` $\mapsto 0 \in B(2)$, `true` $\mapsto 3 \in B(0)$), with genuinely
non-zero `raising` (`sl2TensorRaising 0 1 = some 0`) and `lowering` (`sl2TensorLowering 0 0 = some 1`).
Kept as a `def` per `§3b-tax` so downstream `[CrystalGraphRealization R q]` binders stay explicit. -/
def sl2TensorTwoCrystal (R : Type) [CommRing R] (q : R) :
    QOU.BraidKnot.CrystalGraphRealization R q where
  NormalForm := Bool
  CrystalNode := Fin 4
  nodeOf b := if b then 3 else 0
  raising := sl2TensorRaising
  lowering := sl2TensorLowering
  crystal_realises b i := by
    cases b <;> simp [sl2TensorRaising]

/-- Non-degeneracy certificate for `sl2TensorTwoCrystal`: `nodeOf` is injective (`0 ≠ 3`), and
both Kashiwara operators take `some` values (`raising 0 1 = some 0`, `lowering 0 0 = some 1`). -/
theorem sl2TensorTwoCrystal_nondegenerate :
    sl2TensorRaising 0 1 = some 0 ∧
      sl2TensorLowering 0 0 = some 1 ∧
      ((3 : Fin 4) ≠ 0) := by
  decide

/-- **Non-zero `CemeteryGroupEmergence` model on `sl2TensorTwoCrystal`:**
the singlet summand `v = 3` forms a lowering-closed cemetery (`lowering i 3 = none`) with
`tauImage true = 0`, whereas the $B(2)$ highest-weight normal form `false` has
**non-zero** observation image `tauImage false = 1` (replacing the `tauImage ≡ 0` skeleton while
remaining a named `def` per `§3b-tax`). -/
def sl2NonzeroCemeteryModel (R : Type) [CommRing R] (q : R) :
    @QOU.BraidKnot.CemeteryGroupEmergence R _ q (sl2TensorTwoCrystal R q) :=
  @QOU.BraidKnot.CemeteryGroupEmergence.mk R _ q (sl2TensorTwoCrystal R q)
    (fun (v : Fin 4) => v = (3 : Fin 4))
    (fun (b : Bool) => if b then (0 : R) else (1 : R))
    (fun (b : Bool) hb => by
      cases b
      · have hb' : (0 : Fin 4) = 3 := hb
        exact absurd hb' (by decide)
      · rfl)

/-- In any nontrivial `[CommRing R] [Nontrivial R]`, `sl2NonzeroCemeteryModel`'s `tauImage` is
not identically zero (`tauImage false = 1 ≠ 0`), and `inCemetery` is closed under crystal lowering. -/
theorem sl2NonzeroCemeteryModel_nondegenerate {R : Type} [CommRing R] [Nontrivial R] (q : R) :
    @QOU.BraidKnot.CemeteryGroupEmergence.tauImage R _ q (sl2TensorTwoCrystal R q)
        (sl2NonzeroCemeteryModel R q) false = (1 : R) ∧
      @QOU.BraidKnot.CemeteryGroupEmergence.tauImage R _ q (sl2TensorTwoCrystal R q)
        (sl2NonzeroCemeteryModel R q) false ≠ (0 : R) ∧
      ∀ (i : ℕ) (v w : Fin 4), v = 3 → sl2TensorLowering i v = some w → w = 3 := by
  refine ⟨rfl, ?_, ?_⟩
  · change (1 : R) ≠ 0
    exact one_ne_zero
  · intro i v w hv hlow
    subst hv
    simp [sl2TensorLowering] at hlow

/-- Non-constant 2-level Coxeter/KLR grading model on `sl2TensorTwoCrystal` (`0` on identity
summand, `2` on Temperley–Lieb summand; kept as an explicit `def` rather than a global `instance`
because general `conj:confinement-grading-correspondence` remains open). -/
def sl2TwoLevelGradingModel (R : Type) [CommRing R] (q : R) :
    @QOU.BraidKnot.ConfinementGradingCorrespondence R _ q (sl2TensorTwoCrystal R q) :=
  @QOU.BraidKnot.ConfinementGradingCorrespondence.mk R _ q (sl2TensorTwoCrystal R q)
    (fun (b : Bool) => if b then 2 else 0)
    (fun (b : Bool) => if b then 2 else 0)
    (fun _ => rfl)

end CrystalAndCemeteryModels

/-! ## Section 4: 8-Plateau `ShellClosureNFTermCount` Staircase & Non-Zero `ClassicalLimitStpart` -/

section ShellAndClassicalLimitModels

/-- **8-plateau magic-shell staircase function:** starts at `2` (matching the proved Hydrogen and
Helium NF term counts `n(1) = n(2) = 2`) and increments by `1` each time $Z$ crosses a magic
shell closure $m \in \{2, 8, 20, 28, 50, 82, 126\}$. -/
def magicShellCount (Z : ℕ) : ℕ :=
  2 + (QOU.Molecular.magic_numbers.filter (· < Z)).card

/-- **Non-constant `ShellClosureNFTermCount` model (`magicShellStaircase`):**
replaces the constant-zero `canonical` skeleton with an 8-plateau staircase matching `n(1) = n(2) = 2`
while keeping `ShellClosureNFTermCount` un-auto-synthesized as a `def` per `§3b-tax`. -/
def magicShellStaircase : QOU.Molecular.ShellClosureNFTermCount where
  nf_term_count := magicShellCount
  helium_base := by decide
  shell_constant_between_magics Z hZ := by
    unfold magicShellCount
    congr 2
    ext m
    simp only [Finset.mem_filter]
    constructor
    · rintro ⟨hm, hlt⟩
      refine ⟨hm, ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hlt with h | rfl
      · exact h
      · exact absurd hm hZ.2
    · rintro ⟨hm, hlt⟩
      exact ⟨hm, Nat.lt_succ_of_lt hlt⟩

/-- Verification that `magicShellStaircase` reproduces `n(1) = n(2) = 2` and jumps strictly across
every magic boundary in `{2, 8, 20, 28, 50, 82, 126}`. -/
theorem magicShellStaircase_plateaus_and_jumps :
    magicShellStaircase.nf_term_count 1 = 2 ∧
      magicShellStaircase.nf_term_count 2 = 2 ∧
      magicShellStaircase.nf_term_count 3 = 3 ∧
      magicShellStaircase.nf_term_count 9 = 4 ∧
      magicShellStaircase.nf_term_count 21 = 5 ∧
      magicShellStaircase.nf_term_count 29 = 6 ∧
      magicShellStaircase.nf_term_count 51 = 7 ∧
      magicShellStaircase.nf_term_count 83 = 8 ∧
      magicShellStaircase.nf_term_count 127 = 9 := by
  decide

/-- **Non-zero polynomial $q$-integer `ClassicalLimitStpart` model:**
evaluates $[n]_q = \sum_{k < n} q^k$ via $q = 1 + \varepsilon$, replacing the `0 = 0` skeleton
`QOU.AppendixSurreals.canonical` with a family taking value $n$ at $q = 1$ (kept as a `def` per
`§3b-tax`). -/
def qIntegerClassicalLimitModel (n : ℕ) : QOU.AppendixSurreals.ClassicalLimitStpart where
  cl_value q := ∑ k ∈ Finset.range n, q ^ k
  st_part x := x
  q_quantity_at ε := ∑ k ∈ Finset.range n, (1 + ε) ^ k
  cl_via_stpart_holds q _ := by
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [add_sub_cancel]

/-- At $q = 1$, `qIntegerClassicalLimitModel n` evaluates to the classical dimension $n$. -/
theorem qIntegerClassicalLimitModel_at_one (n : ℕ) :
    (qIntegerClassicalLimitModel n).cl_value 1 = (n : ℝ) := by
  show ∑ k ∈ Finset.range n, (1 : ℝ) ^ k = (n : ℝ)
  simp

end ShellAndClassicalLimitModels

/-! ## Section 5: Certified Rational `OperatorSelectionLP` + Strong Duality & Strict Complementarity -/

noncomputable section CertifiedFrobeniusLP

/-- Explicit 2-basis Frobenius Gram matrix $G = \begin{pmatrix} 1 & -1 \\ -1 & 2 \end{pmatrix}$
($\det G = 1$, non-diagonal). -/
def heckeTwoGram (i j : Fin 2) : ℝ :=
  match i.val, j.val with
  | 0, 0 => 1
  | 0, 1 => -1
  | 1, 0 => -1
  | _, _ => 2

/-- Explicit 2-basis Markov trace vector $t = (3, 1)$. -/
def heckeTwoTrace (i : Fin 2) : ℝ :=
  if i.val = 0 then 3 else 1

/-- **Concrete 2-basis `OperatorSelectionLP`** (`nTarget = 1`, `M = 1`, non-diagonal Gram `heckeTwoGram`). -/
def heckeTwoFrobeniusLP : QOU.BraidKnot.OperatorSelectionLP where
  Λ := Fin 2
  fintype := inferInstance
  t := heckeTwoTrace
  G := heckeTwoGram
  nTarget := 1
  M := 1

/-- **Certified `HasFiniteLPDuality` instance** for `heckeTwoFrobeniusLP`:
unique primal optimum $x^* = (1/2, 1/2)$, shadow price $y_0^* = 2$, Frobenius multiplier
$y^* = (1, 0)$, box multiplier $w^* = (0, 0)$, with `primalObj = dualObj = 2` (`duality_gap = 0`). -/
instance instHasFiniteLPDualityHeckeTwo :
    QOU.BraidKnot.HasFiniteLPDuality heckeTwoFrobeniusLP where
  x := fun _ => 1 / 2
  y₀ := 2
  y := fun i => if i.val = 0 then 1 else 0
  w := fun _ => 0
  primal_feasible := by
    refine ⟨?_, ?_, ?_⟩
    · simp [heckeTwoFrobeniusLP]
    · intro i
      fin_cases i <;>
        simp [QOU.BraidKnot.OperatorSelectionLP.Gx, heckeTwoFrobeniusLP, heckeTwoGram,
          Fin.sum_univ_two]
      all_goals norm_num
    · intro i
      fin_cases i <;> simp [heckeTwoFrobeniusLP]
      all_goals norm_num
  dual_feasible := by
    refine ⟨?_, ?_, ?_⟩
    · intro j
      fin_cases j <;>
        simp [heckeTwoFrobeniusLP, heckeTwoGram, heckeTwoTrace]
      all_goals norm_num
    · intro i
      fin_cases i <;> simp
    · intro _
      norm_num
  dualityGapZero := by
    simp [QOU.BraidKnot.OperatorSelectionLP.duality_gap,
      QOU.BraidKnot.OperatorSelectionLP.primalObj,
      QOU.BraidKnot.OperatorSelectionLP.dualObj,
      heckeTwoFrobeniusLP, heckeTwoTrace, Fin.sum_univ_two]
    norm_num

/-- **Certified Goldman–Tucker `HasStrictComplementarity` instance** for `heckeTwoFrobeniusLP`:
constraint `0` has `y_0 = 1 > 0` and `(G x*)_0 = 0` (tight), while constraint `1` has `y_1 = 0`
and `(G x*)_1 = 1/2 > 0` (strictly slack). -/
instance instHasStrictComplementarityHeckeTwo :
    QOU.BraidKnot.HasStrictComplementarity heckeTwoFrobeniusLP where
  strict i := by
    fin_cases i <;>
      simp [QOU.BraidKnot.OperatorSelectionLP.active_set,
        QOU.BraidKnot.OperatorSelectionLP.tight,
        QOU.BraidKnot.OperatorSelectionLP.Gx,
        instHasFiniteLPDualityHeckeTwo, heckeTwoFrobeniusLP, heckeTwoGram,
        Fin.sum_univ_two, QOU.BraidKnot.HasFiniteLPDuality.x, QOU.BraidKnot.HasFiniteLPDuality.y]
    all_goals norm_num

/-- Certified `QOU.Shared.OperatorSelectionLPContext` witness populated by the same exact rational
primal-dual pair (`n = 2`, `d = 2`, `n_target = 1`, `y_0* = 2`, `A* = {0}`). -/
def heckeTwoSharedLPContext : QOU.Shared.OperatorSelectionLPContext where
  n := 2
  d := 2
  n_target := 1
  t := heckeTwoTrace
  G := heckeTwoGram
  x_star := fun _ => 1 / 2
  y_0_star := 2
  y_star := fun i => if i.val = 0 then 1 else 0
  A_star := {0}
  strong_duality := by
    simp [heckeTwoTrace, Fin.sum_univ_two]
    norm_num

/-- Non-negative dual certificate `(y₀ = 2, s = (1, 0))` reconstructing `heckeTwoTrace` against
`heckeTwoGram`: `t_j = y₀ + ∑_i s_i G_{ij}` for every `j : Fin 2`. -/
theorem heckeTwo_dual_certificate_eq :
    ∃ (y0 : ℝ) (s : Fin 2 → ℝ),
      (∀ i : Fin 2, 0 ≤ s i) ∧
      (∀ j : Fin 2, heckeTwoTrace j = y0 + ∑ i : Fin 2, s i * heckeTwoGram i j) := by
  refine ⟨2, fun i => if i.val = 0 then 1 else 0, ?_, ?_⟩
  · intro i
    fin_cases i <;> simp
  · intro j
    fin_cases j <;> simp [heckeTwoTrace, heckeTwoGram] <;> norm_num

end CertifiedFrobeniusLP

/-! ## Section 6: Non-Degenerate `HasConfinementSDPData 2` & Certified Strong Duality -/

section NonDegenerateConfinementSDP

/-- Unimodular Sylvester strict positivity on $2 \times 2$ (`Fin (2!)`) matrices over `R_q`:
leading entry $\Phi_{00} \ne 0$ and determinant $\Phi_{00}\Phi_{11} - \Phi_{01}\Phi_{10} = 1$. -/
def sylvesterUnimodularRq
    (Φ : Matrix (Fin (Nat.factorial 2)) (Fin (Nat.factorial 2)) QOU.Archimedean.R_q) : Prop :=
  Φ ⟨0, by decide⟩ ⟨0, by decide⟩ ≠ 0 ∧
    Φ ⟨0, by decide⟩ ⟨0, by decide⟩ * Φ ⟨1, by decide⟩ ⟨1, by decide⟩ -
      Φ ⟨0, by decide⟩ ⟨1, by decide⟩ * Φ ⟨1, by decide⟩ ⟨0, by decide⟩ = 1

/-- Non-degenerate `HasConfinementSDPData 2` witness over `R_q` (`primalOpt = 4`, `nTarget = 2`,
`y0Star = 2`), where **neither** `PosDef` **nor** `Feasible` holds at `Φ = 0`. -/
noncomputable def h2ConfinementSDPData : QOU.Interactions.HasConfinementSDPData 2 where
  sdpCost := Matrix.diagonal fun _ => (2 : QOU.Archimedean.R_q)
  primalOpt := 4
  nTarget := 2
  PosDef := sylvesterUnimodularRq
  Feasible Φ := Φ ⟨0, by decide⟩ ⟨0, by decide⟩ + Φ ⟨1, by decide⟩ ⟨1, by decide⟩ = 2
  y0Star := 2

/-- Non-vacuity of `h2ConfinementSDPData`'s cone and feasible set: the zero matrix `0` is neither
positive-definite nor feasible (contrasting `slaterStrict_is_freely_dischargeable`). -/
theorem h2ConfinementSDP_zero_excluded :
    ¬ h2ConfinementSDPData.PosDef 0 ∧ ¬ h2ConfinementSDPData.Feasible 0 := by
  refine ⟨?_, ?_⟩
  · intro h
    exact h.1 rfl
  · intro h
    have h02 : (0 : QOU.Archimedean.R_q) = 2 := h
    have hpoly : (0 : Polynomial ℤ) = 2 :=
      Polynomial.toLaurent_injective (by simp only [map_zero, map_ofNat]; exact h02)
    norm_num at hpoly

/-- Slater strict feasibility of `h2ConfinementSDPData` witnessed at the $2 \times 2$ identity
matrix `Φ = 1` (`tr(I_2) = 2`, `det(I_2) = 1`). -/
theorem h2ConfinementSDP_slaterStrict :
    @QOU.Interactions.slaterStrict 2 h2ConfinementSDPData := by
  refine ⟨1, ?_, ?_⟩
  · refine ⟨one_ne_zero, ?_⟩
    change (1 : QOU.Archimedean.R_q) * 1 - 0 * 0 = 1
    norm_num
  · change (1 : QOU.Archimedean.R_q) + 1 = 2
    norm_num

/-- The optimal equality `primalOpt = nTarget * y0Star` on `h2ConfinementSDPData`.

Until 2026-12-07 this theorem was `h2ConfinementSDP_strongDuality_and_projection` and
also returned an instance of `HasConfinementSDPStrongDuality 2`; that class was retired
to the Recycle Bin on the owner's card of 2026-12-07 ("Do all of these"), and the old
statement is kept at `fsh-guts/retired-decls/2026-12-07-owner-proposals/`. -/
theorem h2ConfinementSDP_optimal_identity :
    @QOU.Interactions.primalOpt 2 h2ConfinementSDPData =
      @QOU.Interactions.nTarget 2 h2ConfinementSDPData *
        @QOU.Interactions.y0Star 2 h2ConfinementSDPData := by
  letI : QOU.Interactions.HasConfinementSDPData 2 := h2ConfinementSDPData
  change (4 : QOU.Archimedean.R_q) = 2 * 2
  norm_num

end NonDegenerateConfinementSDP

end QOU.Core.BridgeCarrierConstructiveDischarges
