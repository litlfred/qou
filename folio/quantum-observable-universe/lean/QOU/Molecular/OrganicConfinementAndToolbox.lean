/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU Organic Chemistry Toolbox & Gröbner–Shirshov Confinement Hierarchy (`OC-1`..`OC-5`)

Formalizes at pure Stage `T2` over `ℕ`, `ℤ`, arbitrary commutative rings `[CommRing R]`,
and strict linearly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`LinearMap`/`ModuleCat`, `0` `[Field]`,
`0` `field_simp`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Float`, `0` `⅟n`, `0` `classical`) the five algebraic
modules of the Organic Chemistry Gröbner–Shirshov Confinement Toolbox:

1. **Module `OC-1` — Carbon `4`-Strand Valence Algebra (`TL₄`), Cleared Jones–Wenzl Symmetrizers
   `F₂, F₃`, Hybridization (`sp³ / sp² / sp`), and Bond-Multiplicity Concavity:**
   - Division-free `QCarrier R` (`q * q_inv = 1`, `hbar_q = 1 - q_inv`, `step_h = q - q_inv`,
     `dLoop = q + q_inv`, `qInt3 = dLoop ^ 2 - 1 = q ^ 2 + 1 + q_inv ^ 2`).
   - Exact `14`-state planar non-crossing diagram basis `LinkState4` (`C₄ = 14`, verified in
     bijection with the `14` Lee Gröbner–Shirshov standard monomials of `TL₄`, `OC-BUG-02`),
     pure-function endomorphism ring `TL4Op R := (LinkState4 → R) → (LinkState4 → R)` with
     definitional associativity `tl4_mul_assoc` (`< 5,000` heartbeats, `OC-BUG-12`), and all
     Temperley–Lieb relations (`e_i² = d e_i`, `e₁ e₃ = e₃ e₁`, `e_i e_{i±1} e_i = e_i`).
   - Cleared Jones–Wenzl idempotents `cleared_jones_wenzl_f2_idem` and
     `cleared_jones_wenzl_f3_idem` over any `[Ring A] [Algebra R A]` (and instantiated on `TL4Op R`).
   - Universal Gram-vector balance `carbon_hybridization_partition`:
     `(k : R) * (L + (k - 1) * c) = 0` for `k ∈ {2, 3, 4}`, reducing under `[NoZeroDivisors R]`
     with `(6 : R) ≠ 0` to `L + 3 * c = 0` (`sp³`), `L + 2 * c = 0` (`sp²`), and `L + c = 0` (`sp`).
   - Strict bond-order monotonicity, concavity, and alkene addition polymerization exothermicity
     `bond_multiplicity_energy_concavity` (`E(1) < E(2) < E(3)`, `2 * E(1) - E(2) > 0`,
     `E(3) - E(2) < E(2) - E(1)`).

2. **Module `OC-2` — Ribbon-Graph Gröbner–Shirshov Absorption Confluence, `O(1)` Markov Alkyl
   Subtree Folding (`GB-L1`), and Jet-Stratified `(ħ_q)^r` Cutoff (`GB-L4`):**
   - Subtraction-free descending Lee segment absorption `lee_tl_gs_absorption_confluence`
     (Cases `k = j`, `k = j + 1`, and offset `k = j + m + 2 ≤ i`).
   - Single-port `O(1)` alkyl tree boundary reduction and Markov trace factorization
     `markov_alkyl_subtree_folding` over arbitrary `R`-linear trace functionals `(A → R)`.
   - Inductive `σ`-chain attenuation `jet_inductive_attenuation_bound`:
     `|δ_r| ≤ ħ_q ^ r * |δ_0|` and `10 ^ r * |δ_r| ≤ |δ_0|` whenever `10 * ħ_q ≤ 1`.

3. **Module `OC-3` — Pre-Archimedean Isodesmic Core Cancellation, Homologous `CH₂` Linearity,
   Geminal vs. Edge-Gauche Branching Stability, and `ℤ³` Chair Cyclohexane vs. `C₃/C₄` Strain:**
   - `pre_archimedean_isodesmic_core_cancellation` (`REQ-OC-GLOBAL-03`).
   - `alkane_methylene_asymptotic_linearity` (second-difference cancellation and `ħ_q^N` bound).
   - `alkane_branching_geminal_stabilization` with exact bond-edge staggered gauche theorem
     `gMinEdge ku kv = (ku - 1) * (kv - 1) - min (ku - 1) (kv - 1)` (`isobutane > n-butane` and
     `neopentane > isopentane > n-pentane`, `OC-BUG-09`).
   - `cycloalkane_baeyer_puckering_relief`: exact `ℤ³` chair cyclohexane `(±1, ±1, ±1)` witness
     with zero tetrahedral angle defect (`3 + 3 * (-1) = 0`) and pure staggered `±60°` dihedral
     torsion (`4 * ⟨u_i × u_{i+1}, u_{i+1} × u_{i+2}⟩² = 8 * 8`) versus strictly positive `C₃` and
     `C₄` angle-strain defects.

4. **Module `OC-4` — Linear Polyene Peierls Gap & Algebraic Hückel `4m + 2` vs. `4m` Dichotomy:**
   - `polyene_peierls_gap_pos_of_q_gt_one`: uniform positive transfer-gap floor `(step_h)² * E_π0 > 0`.
   - `huckel_4m_plus_2_vs_4m_cyclic_parity`: Jordan–Wigner cyclic `N`-fermion translation parity
     `(-1)^{N - 1}` (`+1` for `2N = 4m + 2`, `-1` for `2N = 4(m + 1)`) and exact `[CommRing R]`
     polynomial divisibility separating `X ^ (4(m + 1)) - 1 = (X ^ 2 + 1) * Q` (zero-gap frontier
     degeneracy lifted by Peierls/`D_{2d}` tub distortion `(t₁ - t₂)² > 0`) from
     `X ^ (4m + 2) - 1 = (X ^ 2 + 1) * Q' - 2` (non-zero gap whenever `(2 : R) ≠ 0`).

5. **Module `OC-5` — Heteroatom Jucys–Murphy Polarization (`>C=O`), Amide Planarity Barrier, and
   Woodward–Hoffmann Pericyclic Mirror-Skein Parity:**
   - `carbonyl_polarization_and_n_pi_star`: Oxygen Jucys–Murphy shift `δ_O = 2 * step_h` widens
     `disc(δ_O) - disc(0) = 4 * δ_O² > 0` while placing the lone-pair level strictly inside the
     `(π, π*)` gap.
   - `amide_peptide_planarity_barrier`: cleared 3-center 4-electron `O=C–N` resonance barrier
     `0 < τ_twist² * t_CN² * g_CO` locking planar peptide geometry (`τ_twist = 1`) over `90°` twist
     (`τ_twist = 0`).
   - `woodward_hoffmann_cycloaddition_parity`: exact bisecting-mirror orbital conservation
     `(p + 1) / 2 + (q + 1) / 2 = 1 + p / 2 + q / 2 ↔ (p + q) % 2 = 1` (`[4+2]` allowed `Tier C0`,
     `[2+2]` forbidden `Tier C2`).

-- Ref: [baeyer1885] Baeyer, Ueber Polyacetylenverbindungen, Ber. Dtsch. Chem. Ges. 18 (1885) 2269-2281
-- Ref: [pauling1931] Pauling, The Nature of the Chemical Bond, J. Am. Chem. Soc. 53 (1931) 1367-1400
-- Ref: [bent1961] Bent, An Appraisal of Valence-Bond Structures and Hybridization, Chem. Rev. 61 (1961) 275-311
-- Ref: [huckel1931] Hückel, Quantentheoretische Beiträge zum Benzolproblem, Z. Phys. 70 (1931) 204-286
-- Ref: [woodward-hoffmann1969] Woodward and Hoffmann, The Conservation of Orbital Symmetry, Angew. Chem. Int. Ed. 8 (1969) 781-853
-- Ref: [temperley-lieb1971] Temperley and Lieb, Relations between the 'percolation' and 'colouring' problem, Proc. R. Soc. Lond. A 322 (1971) 251-280
-- Ref: [wenzl1987] Wenzl, On sequences of projections, C. R. Math. Acad. Sci. Soc. R. Can. 9 (1987) 5-9
-/

set_option autoImplicit false

namespace QOU.Molecular.OrganicConfinementAndToolbox

/-! ## §1. Division-Free Quantum Carrier `QCarrier` (`[CommRing R]`) -/

/-- Division-free unit carrier `(q, q_inv)` satisfying `q * q_inv = 1` over `[CommRing R]`. -/
structure QCarrier (R : Type*) [CommRing R] where
  q : R
  q_inv : R
  h_inv : q * q_inv = 1

namespace QCarrier

section CommRing

variable {R : Type*} [CommRing R] (c : QCarrier R)

/-- Backward Reeb step `ħ_q = 1 - q⁻¹`. -/
def hbar_q : R := 1 - c.q_inv

/-- Balanced two-sided skein step `h_q = q - q⁻¹`. -/
def step_h : R := c.q - c.q_inv

/-- Temperley–Lieb closed-loop weight `d = [2]_q = q + q⁻¹`. -/
def dLoop : R := c.q + c.q_inv

/-- Quantum integer `[3]_q = d² - 1 = q² + 1 + q⁻²`. -/
def qInt3 : R := c.dLoop ^ 2 - 1

/-- Exact Laurent polynomial expansion `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
theorem qInt3_eq : c.qInt3 = c.q ^ 2 + 1 + c.q_inv ^ 2 := by
  dsimp [qInt3, dLoop]
  linear_combination 2 * c.h_inv

/-- Factorization `step_h = hbar_q * (q + 1)` and discriminant identity `dLoop² - 4 = step_h²`. -/
theorem step_h_and_dLoop_disc :
    c.step_h = c.hbar_q * (c.q + 1) ∧ c.dLoop ^ 2 - 4 = c.step_h ^ 2 := by
  dsimp [step_h, hbar_q, dLoop]
  refine ⟨?_, ?_⟩
  · linear_combination c.h_inv
  · linear_combination 4 * c.h_inv

end CommRing

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (c : QCarrier R)

/-- Whenever `1 < q` and `0 < q_inv`, both `0 < hbar_q` (`q_inv < 1`) and `0 < step_h`,
and `[2]_q > 2`, `[3]_q > 3`. -/
theorem hbar_q_and_step_h_pos (hq1 : 1 < c.q) (hqi : 0 < c.q_inv) :
    0 < c.hbar_q ∧ 0 < c.step_h ∧ 2 < c.dLoop := by
  have hprod : 0 < (c.q - 1) * c.q_inv := mul_pos (sub_pos.mpr hq1) hqi
  have hbar_eq : (c.q - 1) * c.q_inv = c.hbar_q := by
    dsimp [hbar_q]
    linear_combination c.h_inv
  have hbar_pos : 0 < c.hbar_q := by linarith
  have hq_pos : 0 < c.q := by linarith
  have hstep_eq := (c.step_h_and_dLoop_disc).1
  have hstep_pos : 0 < c.step_h := by
    rw [hstep_eq]
    exact mul_pos hbar_pos (by linarith)
  have hd_sub : c.dLoop - 2 = (c.q - 1) * c.hbar_q := by
    dsimp [dLoop, hbar_q]
    linear_combination c.h_inv
  have hd_gt2 : 2 < c.dLoop := by
    have hp : 0 < (c.q - 1) * c.hbar_q := mul_pos (sub_pos.mpr hq1) hbar_pos
    linarith
  exact ⟨hbar_pos, hstep_pos, hd_gt2⟩

end Ordered

end QCarrier

/-! ## §2. Module `OC-1`: `14`-State Planar `TL₄` Link-State Algebra, Jones–Wenzl `F₂, F₃`,
Hybridization (`sp³ / sp² / sp`), & Bond-Order Concavity -/

/-- The `14` planar non-crossing `4`-strand Temperley–Lieb basis states (`C₄ = 1 + 6 + 6 + 1 = 14`),
named by Lee's `14` Gröbner–Shirshov normal-form words (`OC-1.1`, `OC-BUG-02`). -/
inductive LinkState4 : Type
  | w1        -- 1
  | we1       -- e₁
  | we2       -- e₂
  | we21      -- e₂ e₁
  | we3       -- e₃
  | we32      -- e₃ e₂
  | we321     -- e₃ e₂ e₁
  | we1_2     -- e₁ e₂
  | we1_3     -- e₁ e₃
  | we1_32    -- e₁ e₃ e₂
  | we21_3    -- e₂ e₁ e₃
  | we21_32   -- e₂ e₁ e₃ e₂
  | we2_3     -- e₂ e₃
  | we1_2_3   -- e₁ e₂ e₃
  deriving DecidableEq, Repr

/-- Explicit list of all `14` `LinkState4` states (`C₄ = 14`). -/
def allLinkState4 : List LinkState4 :=
  [.w1, .we1, .we2, .we21, .we3, .we32, .we321,
   .we1_2, .we1_3, .we1_32, .we21_3, .we21_32, .we2_3, .we1_2_3]

/-- Lee's `14` Gröbner–Shirshov generator words in `{0, 1, 2}` (`{e₁, e₂, e₃}`). -/
def leeWord4 : LinkState4 → List (Fin 3)
  | .w1      => []
  | .we1     => [0]
  | .we2     => [1]
  | .we21    => [1, 0]
  | .we3     => [2]
  | .we32    => [2, 1]
  | .we321   => [2, 1, 0]
  | .we1_2   => [0, 1]
  | .we1_3   => [0, 2]
  | .we1_32  => [0, 2, 1]
  | .we21_3  => [1, 0, 2]
  | .we21_32 => [1, 0, 2, 1]
  | .we2_3   => [1, 2]
  | .we1_2_3 => [0, 1, 2]

/-- Identity planar matching on `8` ports (`0..3` top paired vertically with `4..7` bottom). -/
def idMatch8 (x : Fin 8) : Fin 8 :=
  if h : x.val < 4 then ⟨x.val + 4, by omega⟩ else ⟨x.val - 4, by omega⟩

/-- Bottom-port Temperley–Lieb composition `m · e_{i+1}` on an `8`-port matching `m : Fin 8 → Fin 8`
(gluing at bottom ports `4 + i` and `5 + i`). Returns `(closedLoop, m')`. -/
def glueBottom8 (i : Fin 3) (m : Fin 8 → Fin 8) : Bool × (Fin 8 → Fin 8) :=
  let b1 : Fin 8 := ⟨4 + i.val, by omega⟩
  let b2 : Fin 8 := ⟨5 + i.val, by omega⟩
  let p := m b1
  let q := m b2
  if p = b2 then
    (true, m)
  else
    (false, fun x =>
      if x = b1 then b2
      else if x = b2 then b1
      else if x = p then q
      else if x = q then p
      else m x)

/-- Planar `8`-port matching induced by a generator word `w : List (Fin 3)`. -/
def wordMatch8 : List (Fin 3) → (Fin 8 → Fin 8)
  | []      => idMatch8
  | i :: is => (glueBottom8 i (wordMatch8 is)).2

/--Wait: fold left-to-right for `w1 * i1 * i2 * ...`: left-to-right right-multiplication! -/
def wordMatch8Left : List (Fin 3) → (Fin 8 → Fin 8) :=
  List.foldl (fun m i => (glueBottom8 i m).2) idMatch8

/-- Planar `8`-port matching corresponding to each of the `14` Lee GS normal-form states. -/
def stateMatch8 (s : LinkState4) : Fin 8 → Fin 8 :=
  wordMatch8Left (leeWord4 s)

/-- Lookup of an `8`-port matching among the `14` Catalan states of `LinkState4`. -/
def findState4 (m : Fin 8 → Fin 8) : Option LinkState4 :=
  allLinkState4.find? (fun s => Decidable.decide (∀ x : Fin 8, stateMatch8 s x = m x))

/-- Exact `14`-state right generator transition `s · e_{i+1} ↦ (closedLoop, s')` on `LinkState4`. -/
def actGen4 (s : LinkState4) (i : Fin 3) : Bool × LinkState4 :=
  let (loop, m') := glueBottom8 i (stateMatch8 s)
  match findState4 m' with
  | some s' => (loop, s')
  | none    => (loop, s)

/-- **Kernel Verification of the `14`-State Catalan Basis (`OC-1.1`, `OC-BUG-02`):**
All `14` Lee GS standard monomials yield `14` pairwise distinct fixed-point-free involutions on
`Fin 8`, and `glueBottom8` closes on `allLinkState4` across all `14 × 3 = 42` transitions. -/
theorem linkState4_catalan14_bijection_and_closure :
    allLinkState4.length = 14 ∧
    allLinkState4.Nodup ∧
    (∀ s ∈ allLinkState4, ∀ x : Fin 8,
      stateMatch8 s (stateMatch8 s x) = x ∧ stateMatch8 s x ≠ x) ∧
    (∀ s ∈ allLinkState4, ∀ t ∈ allLinkState4,
      (∀ x : Fin 8, stateMatch8 s x = stateMatch8 t x) → s = t) ∧
    (∀ s ∈ allLinkState4, ∀ i : Fin 3,
      (findState4 (glueBottom8 i (stateMatch8 s)).2).isSome = true) := by
  decide

/-- Flat `O(1)` transition table for `s · e_{i+1} ↦ (closedLoop, s')` on `LinkState4`,
proved equal to `actGen4` across all `14 × 3 = 42` pairs `by decide` so `dsimp` elaborates
`tl4_temperley_lieb_relations` in `< 3,000` heartbeats (`OC-BUG-12`). -/
def actGen4Fast : LinkState4 → Fin 3 → Bool × LinkState4
  | .w1,      ⟨0, _⟩ => (false, .we1)     | .w1,      ⟨1, _⟩ => (false, .we2)      | .w1,      _ => (false, .we3)
  | .we1,     ⟨0, _⟩ => (true,  .we1)     | .we1,     ⟨1, _⟩ => (false, .we1_2)    | .we1,     _ => (false, .we1_3)
  | .we2,     ⟨0, _⟩ => (false, .we21)    | .we2,     ⟨1, _⟩ => (true,  .we2)      | .we2,     _ => (false, .we2_3)
  | .we21,    ⟨0, _⟩ => (true,  .we21)    | .we21,    ⟨1, _⟩ => (false, .we2)      | .we21,    _ => (false, .we21_3)
  | .we3,     ⟨0, _⟩ => (false, .we1_3)   | .we3,     ⟨1, _⟩ => (false, .we32)     | .we3,     _ => (true,  .we3)
  | .we32,    ⟨0, _⟩ => (false, .we321)   | .we32,    ⟨1, _⟩ => (true,  .we32)     | .we32,    _ => (false, .we3)
  | .we321,   ⟨0, _⟩ => (true,  .we321)   | .we321,   ⟨1, _⟩ => (false, .we32)     | .we321,   _ => (false, .we1_3)
  | .we1_2,   ⟨0, _⟩ => (false, .we1)     | .we1_2,   ⟨1, _⟩ => (true,  .we1_2)    | .we1_2,   _ => (false, .we1_2_3)
  | .we1_3,   ⟨0, _⟩ => (true,  .we1_3)   | .we1_3,   ⟨1, _⟩ => (false, .we1_32)   | .we1_3,   _ => (true,  .we1_3)
  | .we1_32,  ⟨0, _⟩ => (false, .we1_3)   | .we1_32,  ⟨1, _⟩ => (true,  .we1_32)   | .we1_32,  _ => (false, .we1_3)
  | .we21_3,  ⟨0, _⟩ => (true,  .we21_3)  | .we21_3,  ⟨1, _⟩ => (false, .we21_32)  | .we21_3,  _ => (true,  .we21_3)
  | .we21_32, ⟨0, _⟩ => (false, .we21_3)  | .we21_32, ⟨1, _⟩ => (true,  .we21_32)  | .we21_32, _ => (false, .we21_3)
  | .we2_3,   ⟨0, _⟩ => (false, .we21_3)  | .we2_3,   ⟨1, _⟩ => (false, .we2)      | .we2_3,   _ => (true,  .we2_3)
  | .we1_2_3, ⟨0, _⟩ => (false, .we1_3)   | .we1_2_3, ⟨1, _⟩ => (false, .we1_2)    | .we1_2_3, _ => (true,  .we1_2_3)

/-! Lean 4.35 port: the table of `actGen4Fast` on `Fin 3` literals, as `rfl` simp lemmas, so
`simp` evaluates the generators without reducing the `Fin`-pattern match. -/

@[simp] theorem actGen4Fast_w1_0 : actGen4Fast .w1 0 = (false, .we1) := rfl
@[simp] theorem actGen4Fast_w1_1 : actGen4Fast .w1 1 = (false, .we2) := rfl
@[simp] theorem actGen4Fast_w1_2 : actGen4Fast .w1 2 = (false, .we3) := rfl
@[simp] theorem actGen4Fast_we1_0 : actGen4Fast .we1 0 = (true, .we1) := rfl
@[simp] theorem actGen4Fast_we1_1 : actGen4Fast .we1 1 = (false, .we1_2) := rfl
@[simp] theorem actGen4Fast_we1_2 : actGen4Fast .we1 2 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we2_0 : actGen4Fast .we2 0 = (false, .we21) := rfl
@[simp] theorem actGen4Fast_we2_1 : actGen4Fast .we2 1 = (true, .we2) := rfl
@[simp] theorem actGen4Fast_we2_2 : actGen4Fast .we2 2 = (false, .we2_3) := rfl
@[simp] theorem actGen4Fast_we21_0 : actGen4Fast .we21 0 = (true, .we21) := rfl
@[simp] theorem actGen4Fast_we21_1 : actGen4Fast .we21 1 = (false, .we2) := rfl
@[simp] theorem actGen4Fast_we21_2 : actGen4Fast .we21 2 = (false, .we21_3) := rfl
@[simp] theorem actGen4Fast_we3_0 : actGen4Fast .we3 0 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we3_1 : actGen4Fast .we3 1 = (false, .we32) := rfl
@[simp] theorem actGen4Fast_we3_2 : actGen4Fast .we3 2 = (true, .we3) := rfl
@[simp] theorem actGen4Fast_we32_0 : actGen4Fast .we32 0 = (false, .we321) := rfl
@[simp] theorem actGen4Fast_we32_1 : actGen4Fast .we32 1 = (true, .we32) := rfl
@[simp] theorem actGen4Fast_we32_2 : actGen4Fast .we32 2 = (false, .we3) := rfl
@[simp] theorem actGen4Fast_we321_0 : actGen4Fast .we321 0 = (true, .we321) := rfl
@[simp] theorem actGen4Fast_we321_1 : actGen4Fast .we321 1 = (false, .we32) := rfl
@[simp] theorem actGen4Fast_we321_2 : actGen4Fast .we321 2 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we1_2_0 : actGen4Fast .we1_2 0 = (false, .we1) := rfl
@[simp] theorem actGen4Fast_we1_2_1 : actGen4Fast .we1_2 1 = (true, .we1_2) := rfl
@[simp] theorem actGen4Fast_we1_2_2 : actGen4Fast .we1_2 2 = (false, .we1_2_3) := rfl
@[simp] theorem actGen4Fast_we1_3_0 : actGen4Fast .we1_3 0 = (true, .we1_3) := rfl
@[simp] theorem actGen4Fast_we1_3_1 : actGen4Fast .we1_3 1 = (false, .we1_32) := rfl
@[simp] theorem actGen4Fast_we1_3_2 : actGen4Fast .we1_3 2 = (true, .we1_3) := rfl
@[simp] theorem actGen4Fast_we1_32_0 : actGen4Fast .we1_32 0 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we1_32_1 : actGen4Fast .we1_32 1 = (true, .we1_32) := rfl
@[simp] theorem actGen4Fast_we1_32_2 : actGen4Fast .we1_32 2 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we21_3_0 : actGen4Fast .we21_3 0 = (true, .we21_3) := rfl
@[simp] theorem actGen4Fast_we21_3_1 : actGen4Fast .we21_3 1 = (false, .we21_32) := rfl
@[simp] theorem actGen4Fast_we21_3_2 : actGen4Fast .we21_3 2 = (true, .we21_3) := rfl
@[simp] theorem actGen4Fast_we21_32_0 : actGen4Fast .we21_32 0 = (false, .we21_3) := rfl
@[simp] theorem actGen4Fast_we21_32_1 : actGen4Fast .we21_32 1 = (true, .we21_32) := rfl
@[simp] theorem actGen4Fast_we21_32_2 : actGen4Fast .we21_32 2 = (false, .we21_3) := rfl
@[simp] theorem actGen4Fast_we2_3_0 : actGen4Fast .we2_3 0 = (false, .we21_3) := rfl
@[simp] theorem actGen4Fast_we2_3_1 : actGen4Fast .we2_3 1 = (false, .we2) := rfl
@[simp] theorem actGen4Fast_we2_3_2 : actGen4Fast .we2_3 2 = (true, .we2_3) := rfl
@[simp] theorem actGen4Fast_we1_2_3_0 : actGen4Fast .we1_2_3 0 = (false, .we1_3) := rfl
@[simp] theorem actGen4Fast_we1_2_3_1 : actGen4Fast .we1_2_3 1 = (false, .we1_2) := rfl
@[simp] theorem actGen4Fast_we1_2_3_2 : actGen4Fast .we1_2_3 2 = (true, .we1_2_3) := rfl

theorem actGen4Fast_eq_actGen4 :
    ∀ s ∈ allLinkState4, ∀ i : Fin 3, actGen4Fast s i = actGen4 s i := by
  decide

/-- Pure-function endomorphism carrier `(LinkState4 → R) → (LinkState4 → R)` for `TL₄(R, d)`
(`0` `Matrix`, `0` `Module`/`LinearMap`, pure Stage `T2`). -/
abbrev TL4Op (R : Type*) := (LinkState4 → R) → (LinkState4 → R)

section TL4Algebra

variable {R : Type*} [CommRing R]

/-- Multiplicative identity `1` in `TL4Op R`. -/
def tl4One : TL4Op R := fun f => f

/-- Zero operator `0` in `TL4Op R`. -/
def tl4Zero : TL4Op R := fun _ _ => 0

/-- Operator addition `A + B` in `TL4Op R`. -/
def tl4Add (A B : TL4Op R) : TL4Op R := fun f s => A f s + B f s

/-- Operator subtraction `A - B` in `TL4Op R`. -/
def tl4Sub (A B : TL4Op R) : TL4Op R := fun f s => A f s - B f s

/-- Scalar multiplication `r • A` in `TL4Op R`. -/
def tl4Smul (r : R) (A : TL4Op R) : TL4Op R := fun f s => r * A f s

/-- Operator product `A * B = A ∘ B` in `TL4Op R`. -/
def tl4Mul (A B : TL4Op R) : TL4Op R := fun f => A (B f)

/-- Temperley–Lieb generator `E_i` (`i ∈ Fin 3`, representing `e₁, e₂, e₃`) on `TL4Op R`. -/
def tl4Gen (d : R) (i : Fin 3) : TL4Op R :=
  fun f s =>
    let res := actGen4Fast s i
    (if res.1 then d else 1) * f res.2

omit [CommRing R] in
/-- **Associativity & Unitality of `TL4Op R` (`OC-1.2 #1`, `OC-BUG-12`):**
Inherited definitionally from function composition in `< 1,000` heartbeats (`0` `Matrix`). -/
theorem tl4_mul_assoc (A B C : TL4Op R) :
    tl4Mul (tl4Mul A B) C = tl4Mul A (tl4Mul B C) ∧
    tl4Mul tl4One A = A ∧
    tl4Mul A tl4One = A :=
  ⟨rfl, rfl, rfl⟩

/-- **Exact `14`-State Temperley–Lieb Generator Relations on `TL4Op R` (`OC-1.2 #1`):**
Over every `[CommRing R]` and loop weight `d : R`:
1. Quadratic idempotence: `E_i * E_i = d • E_i` for `i ∈ {0, 1, 2}`;
2. Far commutativity: `E₁ * E₃ = E₃ * E₁`;
3. Adjacent skein absorption: `E₁ E₂ E₁ = E₁`, `E₂ E₁ E₂ = E₂`, `E₂ E₃ E₂ = E₂`, `E₃ E₂ E₃ = E₃`. -/
theorem tl4_temperley_lieb_relations (d : R) :
    (∀ i : Fin 3, tl4Mul (tl4Gen d i) (tl4Gen d i) = tl4Smul d (tl4Gen d i)) ∧
    tl4Mul (tl4Gen d 0) (tl4Gen d 2) = tl4Mul (tl4Gen d 2) (tl4Gen d 0) ∧
    tl4Mul (tl4Gen d 0) (tl4Mul (tl4Gen d 1) (tl4Gen d 0)) = tl4Gen d 0 ∧
    tl4Mul (tl4Gen d 1) (tl4Mul (tl4Gen d 0) (tl4Gen d 1)) = tl4Gen d 1 ∧
    tl4Mul (tl4Gen d 1) (tl4Mul (tl4Gen d 2) (tl4Gen d 1)) = tl4Gen d 1 ∧
    tl4Mul (tl4Gen d 2) (tl4Mul (tl4Gen d 1) (tl4Gen d 2)) = tl4Gen d 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    fin_cases i <;>
      (funext f s; cases s <;> (try simp [tl4Mul, tl4Smul, tl4Gen]) <;> ring)
  · funext f s; cases s <;> (try simp [tl4Mul, tl4Gen]) <;> ring
  · funext f s; cases s <;> (try simp [tl4Mul, tl4Gen]) <;> ring
  · funext f s; cases s <;> (try simp [tl4Mul, tl4Gen]) <;> ring
  · funext f s; cases s <;> (try simp [tl4Mul, tl4Gen]) <;> ring
  · funext f s; cases s <;> (try simp [tl4Mul, tl4Gen]) <;> ring

end TL4Algebra

section ClearedJonesWenzl

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Cleared `2`-strand Jones–Wenzl symmetrizer `F₂(e) = d • 1 - e` (`0` division). -/
def clearedJW2 (d : R) (e : A) : A :=
  algebraMap R A d - e

/-- Cleared `3`-strand Jones–Wenzl symmetrizer
`F₃(e₁, e₂) = (d² - 1) • 1 - d • (e₁ + e₂) + (e₁ * e₂ + e₂ * e₁)` (`0` division). -/
def clearedJW3 (d : R) (e1 e2 : A) : A :=
  algebraMap R A (d ^ 2 - 1) - algebraMap R A d * (e1 + e2) + (e1 * e2 + e2 * e1)

/-- **Cleared `2`-Strand Jones–Wenzl Idempotent & Annihilation (`OC-1.2 #2`):**
Whenever `e * e = d • e`, `F₂ := d • 1 - e` satisfies `e * F₂ = 0`, `F₂ * e = 0`, and
`F₂ * F₂ = d • F₂`. -/
theorem cleared_jones_wenzl_f2_idem (d : R) (e : A)
    (he : e * e = algebraMap R A d * e) :
    e * clearedJW2 d e = 0 ∧
    clearedJW2 d e * e = 0 ∧
    clearedJW2 d e * clearedJW2 d e = algebraMap R A d * clearedJW2 d e := by
  have hcomm : e * algebraMap R A d = algebraMap R A d * e :=
    (Algebra.commutes d e).symm
  have hannL : e * clearedJW2 d e = 0 := by
    dsimp [clearedJW2]
    rw [mul_sub, hcomm, he, sub_self]
  have hannR : clearedJW2 d e * e = 0 := by
    dsimp [clearedJW2]
    rw [sub_mul, he, sub_self]
  refine ⟨hannL, hannR, ?_⟩
  calc
    clearedJW2 d e * clearedJW2 d e
        = algebraMap R A d * clearedJW2 d e - e * clearedJW2 d e := by
            dsimp [clearedJW2]; rw [sub_mul]
    _ = algebraMap R A d * clearedJW2 d e := by rw [hannL, sub_zero]

/-- **Cleared `3`-Strand Jones–Wenzl Idempotent & Annihilation (`OC-1.2 #2`):**
Whenever `e₁² = d • e₁`, `e₂² = d • e₂`, `e₁ e₂ e₁ = e₁`, and `e₂ e₁ e₂ = e₂`,
`F₃ := (d² - 1) • 1 - d • (e₁ + e₂) + (e₁ e₂ + e₂ e₁)` satisfies `e₁ * F₃ = 0`, `e₂ * F₃ = 0`,
`F₃ * e₁ = 0`, `F₃ * e₂ = 0`, and `F₃ * F₃ = (d² - 1) • F₃`. -/
theorem cleared_jones_wenzl_f3_idem (d : R) (e1 e2 : A)
    (he1 : e1 * e1 = algebraMap R A d * e1)
    (he2 : e2 * e2 = algebraMap R A d * e2)
    (h121 : e1 * e2 * e1 = e1)
    (h212 : e2 * e1 * e2 = e2) :
    e1 * clearedJW3 d e1 e2 = 0 ∧
    e2 * clearedJW3 d e1 e2 = 0 ∧
    clearedJW3 d e1 e2 * e1 = 0 ∧
    clearedJW3 d e1 e2 * e2 = 0 ∧
    clearedJW3 d e1 e2 * clearedJW3 d e1 e2 =
      algebraMap R A (d ^ 2 - 1) * clearedJW3 d e1 e2 := by
  let dA := algebraMap R A d
  have hc1 : e1 * dA = dA * e1 := (Algebra.commutes d e1).symm
  have hc2 : e2 * dA = dA * e2 := (Algebra.commutes d e2).symm
  have hd2 : algebraMap R A (d ^ 2 - 1) = dA * dA - 1 := by
    simp [dA, map_sub, sq]
  have hann1L : e1 * clearedJW3 d e1 e2 = 0 := by
    dsimp [clearedJW3]
    rw [hd2]
    have hexp :
        e1 * (dA * dA - 1 - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) =
          e1 * (dA * dA) - e1 - e1 * (dA * e1) - e1 * (dA * e2) +
            ((e1 * e1) * e2 + (e1 * e2 * e1)) := by
      simp only [mul_add, mul_sub, mul_one, mul_assoc]
      abel
    have h1 : e1 * (dA * dA) = dA * (dA * e1) := by
      rw [← mul_assoc, hc1, mul_assoc, hc1]
    have h2 : e1 * (dA * e1) = dA * (e1 * e1) := by
      rw [← mul_assoc, hc1, mul_assoc]
    have h3 : e1 * (dA * e2) = dA * (e1 * e2) := by
      rw [← mul_assoc, hc1, mul_assoc]
    rw [hexp, h1, h2, h3, he1, h121, mul_assoc]
    abel
  have hann2L : e2 * clearedJW3 d e1 e2 = 0 := by
    dsimp [clearedJW3]
    rw [hd2]
    have hexp :
        e2 * (dA * dA - 1 - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) =
          e2 * (dA * dA) - e2 - e2 * (dA * e1) - e2 * (dA * e2) +
            ((e2 * e1 * e2) + (e2 * e2) * e1) := by
      simp only [mul_add, mul_sub, mul_one, mul_assoc]
      abel
    have h1 : e2 * (dA * dA) = dA * (dA * e2) := by
      rw [← mul_assoc, hc2, mul_assoc, hc2]
    have h2 : e2 * (dA * e1) = dA * (e2 * e1) := by
      rw [← mul_assoc, hc2, mul_assoc]
    have h3 : e2 * (dA * e2) = dA * (e2 * e2) := by
      rw [← mul_assoc, hc2, mul_assoc]
    rw [hexp, h1, h2, h3, he2, h212, mul_assoc]
    abel
  have hann1R : clearedJW3 d e1 e2 * e1 = 0 := by
    dsimp [clearedJW3]
    rw [hd2]
    have hexp :
        (dA * dA - 1 - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) * e1 =
          dA * (dA * e1) - e1 - dA * (e1 * e1) - dA * (e2 * e1) +
            ((e1 * e2 * e1) + e2 * (e1 * e1)) := by
      simp only [add_mul, sub_mul, one_mul, mul_add, mul_assoc]
      abel
    have h1 : e2 * (dA * e1) = dA * (e2 * e1) := by
      rw [← mul_assoc, hc2, mul_assoc]
    rw [hexp, he1, h121, h1]
    abel
  have hann2R : clearedJW3 d e1 e2 * e2 = 0 := by
    dsimp [clearedJW3]
    rw [hd2]
    have hexp :
        (dA * dA - 1 - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) * e2 =
          dA * (dA * e2) - e2 - dA * (e1 * e2) - dA * (e2 * e2) +
            (e1 * (e2 * e2) + (e2 * e1 * e2)) := by
      simp only [add_mul, sub_mul, one_mul, mul_add, mul_assoc]
      abel
    have h1 : e1 * (dA * e2) = dA * (e1 * e2) := by
      rw [← mul_assoc, hc1, mul_assoc]
    rw [hexp, he2, h212, h1]
    abel
  have hidem :
      clearedJW3 d e1 e2 * clearedJW3 d e1 e2 =
        algebraMap R A (d ^ 2 - 1) * clearedJW3 d e1 e2 := by
    let F := clearedJW3 d e1 e2
    change (algebraMap R A (d ^ 2 - 1) - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) * F =
      algebraMap R A (d ^ 2 - 1) * F
    have hexp :
        (algebraMap R A (d ^ 2 - 1) - dA * (e1 + e2) + (e1 * e2 + e2 * e1)) * F =
          algebraMap R A (d ^ 2 - 1) * F - dA * (e1 * F) - dA * (e2 * F) +
            (e1 * (e2 * F) + e2 * (e1 * F)) := by
      simp only [add_mul, sub_mul, mul_add, mul_assoc]
      abel
    rw [hexp, show e1 * F = 0 from hann1L, show e2 * F = 0 from hann2L]
    simp only [mul_zero, sub_zero, add_zero]
  exact ⟨hann1L, hann2L, hann1R, hann2R, hidem⟩

end ClearedJonesWenzl

/-- **Carbon Hybridization Gram-Vector Balance (`sp³`, `sp²`, `sp` — `OC-1.2 #3`, `OC-BUG-03`):**
1. Over any `[CommRing R]`, `k * L + k * (k - 1) * c = k * (L + (k - 1) * c)` for `k ∈ {4, 3, 2}`;
2. Over `[CommRing R] [NoZeroDivisors R]` with `(6 : R) ≠ 0`, `(2 : R) ≠ 0`, `(3 : R) ≠ 0`, and
   `(4 : R) ≠ 0` all hold, reducing symmetric Gram balance to:
   - `sp³` (`k = 4`, tetrahedral `cos θ = -1/3`): `4 * L + 12 * c = 0 ↔ L + 3 * c = 0`;
   - `sp²` (`k = 3`, trigonal planar `cos θ = -1/2`): `3 * L + 6 * c = 0 ↔ L + 2 * c = 0`;
   - `sp` (`k = 2`, collinear `cos θ = -1`): `2 * L + 2 * c = 0 ↔ L + c = 0`. -/
theorem carbon_hybridization_partition
    {R : Type*} [CommRing R] [NoZeroDivisors R] (h6 : (6 : R) ≠ 0) (L c : R) :
    (4 * L + 12 * c = 4 * (L + 3 * c) ∧
      3 * L + 6 * c = 3 * (L + 2 * c) ∧
      2 * L + 2 * c = 2 * (L + c)) ∧
    ((4 * L + 12 * c = 0 ↔ L + 3 * c = 0) ∧
     (3 * L + 6 * c = 0 ↔ L + 2 * c = 0) ∧
     (2 * L + 2 * c = 0 ↔ L + c = 0)) := by
  have h23 : (2 : R) * 3 ≠ 0 := by norm_num; exact h6
  have h2 : (2 : R) ≠ 0 := left_ne_zero_of_mul h23
  have h3 : (3 : R) ≠ 0 := right_ne_zero_of_mul h23
  have h4 : (4 : R) ≠ 0 := by
    have h22 : (2 : R) * 2 ≠ 0 := mul_ne_zero h2 h2
    norm_num at h22
    exact h22
  refine ⟨⟨by ring, by ring, by ring⟩, ⟨?_, ?_, ?_⟩⟩
  · rw [show 4 * L + 12 * c = (4 : R) * (L + 3 * c) by ring]
    exact mul_eq_zero_iff_left h4
  · rw [show 3 * L + 6 * c = (3 : R) * (L + 2 * c) by ring]
    exact mul_eq_zero_iff_left h3
  · rw [show 2 * L + 2 * c = (2 : R) * (L + c) by ring]
    exact mul_eq_zero_iff_left h2

section BondMultiplicityConcavity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Single, double, and triple C–C bond dissociation weights (`E(1), E(2), E(3)`). -/
def bondEnergyOrder1 (eSigma : R) : R := eSigma
def bondEnergyOrder2 (eSigma ePi : R) : R := eSigma + ePi
def bondEnergyOrder3 (eSigma ePi dPiPi : R) : R := eSigma + 2 * ePi - dPiPi

/-- **Bond-Multiplicity Monotonicity, Strict Concavity, & Alkene Polymerization Exothermicity
(`OC-1.2 #4`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `c : QCarrier R`, `1 < c.q`,
`0 < c.q_inv`, axial single-bond energy `0 < E_σ`, `2`-ribbon Pauli crowding penalty
`δ_ππ = c.hbar_q ^ 2 * E_σ`, and transverse `π`-bond energy `δ_ππ < E_π < E_σ`:
1. `0 < δ_ππ`;
2. `E(1) < E(2)` and `E(2) < E(3)` (higher bond order strictly strengthens the bond);
3. `E(2) < 2 * E(1)` (`0 < 2 * E(1) - E(2)`, proving exothermicity of alkene `1 π → 2 σ` addition
   polymerization `n CH₂=CH₂ → -(CH₂-CH₂)_n-`);
4. `E(3) - E(2) < E(2) - E(1)` (strict bond-order concavity). -/
theorem bond_multiplicity_energy_concavity
    (c : QCarrier R) (hq1 : 1 < c.q) (hqi : 0 < c.q_inv)
    (eSigma ePi : R) (hSig : 0 < eSigma)
    (hPi_lo : c.hbar_q ^ 2 * eSigma < ePi) (hPi_hi : ePi < eSigma) :
    let dPiPi := c.hbar_q ^ 2 * eSigma
    0 < dPiPi ∧
    bondEnergyOrder1 eSigma < bondEnergyOrder2 eSigma ePi ∧
    bondEnergyOrder2 eSigma ePi < bondEnergyOrder3 eSigma ePi dPiPi ∧
    0 < 2 * bondEnergyOrder1 eSigma - bondEnergyOrder2 eSigma ePi ∧
    bondEnergyOrder3 eSigma ePi dPiPi - bondEnergyOrder2 eSigma ePi <
      bondEnergyOrder2 eSigma ePi - bondEnergyOrder1 eSigma := by
  have hbar_pos := (c.hbar_q_and_step_h_pos hq1 hqi).1
  have hd_pos : 0 < c.hbar_q ^ 2 * eSigma := mul_pos (pow_pos hbar_pos 2) hSig
  dsimp [bondEnergyOrder1, bondEnergyOrder2, bondEnergyOrder3]
  refine ⟨hd_pos, by linarith, by linarith, by linarith, by linarith⟩

end BondMultiplicityConcavity

/-! ## §3. Module `OC-2`: Lee Gröbner–Shirshov Absorption Confluence, `O(1)` Markov Alkyl
Subtree Folding (`GB-L1`), & `(ħ_q)^r` Jet Attenuation (`GB-L4`) -/

section LeeAbsorptionConfluence

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Subtraction-free descending Lee Temperley–Lieb segment of excess length `n`:
`eSegLen e j 0 = e_j`, `eSegLen e j (n + 1) = e_{j + n + 1} * eSegLen e j n`
(representing `e_{j + n} e_{j + n - 1} … e_j`, `OC-2.1 #1`, `OC-BUG-12`). -/
def eSegLen (e : ℕ → A) (j : ℕ) : ℕ → A
  | 0     => e j
  | n + 1 => e (j + n + 1) * eSegLen e j n

/-- Descending Lee segment `eSeg e i j = e_i e_{i-1} … e_j` for `j ≤ i`. -/
def eSeg (e : ℕ → A) (i j : ℕ) : A :=
  eSegLen e j (i - j)

theorem eSeg_add (e : ℕ → A) (j n : ℕ) :
    eSeg e (j + n) j = eSegLen e j n := by
  dsimp [eSeg]
  rw [Nat.add_sub_cancel_left]

/-- Far commutativity between a high generator `e k` (`j + n + 2 ≤ k`) and `eSegLen e j n`. -/
theorem e_comm_eSegLen (e : ℕ → A)
    (h_far : ∀ a b : ℕ, b + 2 ≤ a → e a * e b = e b * e a)
    (j n k : ℕ) (hk : j + n + 2 ≤ k) :
    e k * eSegLen e j n = eSegLen e j n * e k := by
  induction n with
  | zero =>
    dsimp [eSegLen]
    exact h_far k j (by omega)
  | succ m ih =>
    dsimp [eSegLen]
    have htop : e k * e (j + m + 1) = e (j + m + 1) * e k := h_far k (j + m + 1) (by omega)
    rw [← mul_assoc, htop, mul_assoc, ih (by omega), ← mul_assoc]

/-- **Subtraction-Free Lee Temperley–Lieb Gröbner–Shirshov Absorption Confluence
(`OC-2.1 #1`, `OC-BUG-12`):**
For any `[Ring A] [Algebra R A]` and Temperley–Lieb generator sequence `e : ℕ → A`:
1. **Case 1 (`k = j ≤ i`):** `eSeg e i j * e j = d • eSeg e i j`;
2. **Case 2 (`k = j + 1 ≤ i`):** `eSeg e i j * e (j + 1) = eSeg e i (j + 1)`;
3. **Case 3 (offset `m : ℕ`, `k = j + m + 2 ≤ i`):**
   `eSeg e i j * e (j + m + 2) = eSeg e (j + m) j * eSeg e i (j + m + 2)`. -/
theorem lee_tl_gs_absorption_confluence (d : R) (e : ℕ → A)
    (h_idem : ∀ a : ℕ, e a * e a = algebraMap R A d * e a)
    (h_far : ∀ a b : ℕ, b + 2 ≤ a → e a * e b = e b * e a)
    (h_adj_down : ∀ a : ℕ, e (a + 1) * e a * e (a + 1) = e (a + 1)) :
    (∀ i j : ℕ, j ≤ i → eSeg e i j * e j = algebraMap R A d * eSeg e i j) ∧
    (∀ i j : ℕ, j + 1 ≤ i → eSeg e i j * e (j + 1) = eSeg e i (j + 1)) ∧
    (∀ i j m : ℕ, j + m + 2 ≤ i →
      eSeg e i j * e (j + m + 2) = eSeg e (j + m) j * eSeg e i (j + m + 2)) := by
  have hcase1_len : ∀ j n : ℕ, eSegLen e j n * e j = algebraMap R A d * eSegLen e j n := by
    intro j n
    induction n with
    | zero => exact h_idem j
    | succ n ih =>
      dsimp [eSegLen]
      rw [mul_assoc, ih, ← mul_assoc, (Algebra.commutes d (e (j + n + 1))).symm, mul_assoc]
  have hcase2_len : ∀ j n : ℕ, eSegLen e j (n + 1) * e (j + 1) = eSegLen e (j + 1) n := by
    intro j n
    induction n with
    | zero =>
      dsimp [eSegLen]
      exact h_adj_down j
    | succ n ih =>
      have hidx : j + (n + 1) + 1 = (j + 1) + n + 1 := by omega
      change (e (j + (n + 1) + 1) * eSegLen e j (n + 1)) * e (j + 1) =
        e ((j + 1) + n + 1) * eSegLen e (j + 1) n
      rw [mul_assoc, ih, hidx]
  have hsplit : ∀ j m n : ℕ,
      eSegLen e j (m + 2 + n) = eSegLen e (j + m + 1) (n + 1) * eSegLen e j m := by
    intro j m n
    induction n with
    | zero =>
      have h1 : j + (m + 1) + 1 = (j + m + 1) + 0 + 1 := by omega
      have h2 : j + m + 1 = j + m + 1 := rfl
      dsimp [eSegLen]
      rw [h1, ← mul_assoc]
    | succ n ih =>
      have hidx : j + (m + 2 + n) + 1 = (j + m + 1) + (n + 1) + 1 := by omega
      change e (j + (m + 2 + n) + 1) * eSegLen e j (m + 2 + n) =
        (e ((j + m + 1) + (n + 1) + 1) * eSegLen e (j + m + 1) (n + 1)) * eSegLen e j m
      rw [ih, hidx, mul_assoc]
  have hcase3_len : ∀ j m n : ℕ,
      eSegLen e j (m + 2 + n) * e (j + m + 2) =
        eSegLen e j m * eSegLen e (j + m + 2) n := by
    intro j m n
    rw [hsplit j m n, mul_assoc]
    have hcomm1 : eSegLen e j m * e (j + m + 2) = e (j + m + 2) * eSegLen e j m :=
      (e_comm_eSegLen e h_far j m (j + m + 2) (by omega)).symm
    rw [hcomm1, ← mul_assoc, hcase2_len (j + m + 1) n]
    have hidx : j + m + 1 + 1 = j + m + 2 := by omega
    rw [hidx]
    induction n with
    | zero =>
      dsimp [eSegLen]
      exact e_comm_eSegLen e h_far j m (j + m + 2) (by omega)
    | succ n ihn =>
      dsimp [eSegLen]
      rw [mul_assoc, ihn, ← mul_assoc,
        e_comm_eSegLen e h_far j m (j + m + 2 + n + 1) (by omega), mul_assoc]
  refine ⟨?_, ?_, ?_⟩
  · intro i j hij
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hij
    rw [eSeg_add]
    exact hcase1_len j n
  · intro i j hij
    obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hij
    have hi1 : i = j + (n + 1) := by omega
    have hi2 : i = (j + 1) + n := by omega
    calc
      eSeg e i j * e (j + 1) = eSeg e (j + (n + 1)) j * e (j + 1) := by rw [← hi1]
      _ = eSegLen e j (n + 1) * e (j + 1) := by rw [eSeg_add]
      _ = eSegLen e (j + 1) n := hcase2_len j n
      _ = eSeg e ((j + 1) + n) (j + 1) := (eSeg_add e (j + 1) n).symm
      _ = eSeg e i (j + 1) := by rw [← hi2]
  · intro i j m hij
    obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hij
    have hi1 : i = j + (m + 2 + n) := by omega
    have hi2 : i = (j + m + 2) + n := by omega
    calc
      eSeg e i j * e (j + m + 2) = eSeg e (j + (m + 2 + n)) j * e (j + m + 2) := by rw [← hi1]
      _ = eSegLen e j (m + 2 + n) * e (j + m + 2) := by rw [eSeg_add]
      _ = eSegLen e j m * eSegLen e (j + m + 2) n := hcase3_len j m n
      _ = eSeg e (j + m) j * eSeg e ((j + m + 2) + n) (j + m + 2) := by
          rw [← eSeg_add e j m, ← eSeg_add e (j + m + 2) n]
      _ = eSeg e (j + m) j * eSeg e i (j + m + 2) := by rw [← hi2]

end LeeAbsorptionConfluence

section MarkovAlkylFolding

variable {R : Type*} [CommRing R]

/-- Two-coefficient `TL₂ = span_R{1, e_port}` boundary residue `(μ, ν) ∈ R × R` of a single-port
saturated alkyl substituent `T_alkyl` (`GB-L1`, `OC-2.1 #2`, `OC-BUG-06`). -/
structure AlkylResidue (R : Type*) where
  mu : R
  nu : R

/-- `O(1)` methylene `-(CH₂)-` chain-extension operator on `AlkylResidue R` parameterized by
bridge scalar weights `(α_id, α_loop, β_id, β_bridge) : R × R × R × R`. -/
def extendMethylene (aId aLoop bId bBridge : R) (res : AlkylResidue R) : AlkylResidue R :=
  { mu := aId * res.mu + aLoop * res.nu
    nu := bId * res.mu + bBridge * res.nu }

/-- Iterated `k`-carbon linear alkyl tail `-(CH₂)_k-R₀` folded in `O(k)` ring operations
(`O(1)` when cached!). -/
def foldLinearAlkyl (aId aLoop bId bBridge : R) : ℕ → AlkylResidue R → AlkylResidue R
  | 0,     r0 => r0
  | k + 1, r0 => extendMethylene aId aLoop bId bBridge (foldLinearAlkyl aId aLoop bId bBridge k r0)

/-- Boundary element `μ • 1 + ν • e_port ∈ A` representing a folded alkyl subtree at its
single-bond bridge generator `e_port`. -/
def alkylBoundaryElem {A : Type*} [Ring A] [Algebra R A]
    (res : AlkylResidue R) (ePort : A) : A :=
  algebraMap R A res.mu + algebraMap R A res.nu * ePort

/-- **Exact `O(1)` Markov Alkyl Subtree Folding Theorem (`GB-L1`, `OC-2.1 #2`):**
For any `[Ring A] [Algebra R A]`, any `R`-linear trace functional `tr : A → R`
(`tr (x + y) = tr x + tr y` and `tr ((algebraMap R A r) * x) = r * tr x`), any core organic
scaffold `wCore : A`, any bridge generator `ePort : A`, and any alkyl boundary residue
`res : AlkylResidue R` (including `foldLinearAlkyl … k r0` for arbitrary alkyl chain length `k`),
the grafted trace factors identically as
`tr (wCore * alkylBoundaryElem res ePort) = res.mu * tr wCore + res.nu * tr (wCore * ePort)`
with `(res.mu, res.nu)` independent of `wCore` (`0` `LinearMap` imports, pure Stage `T2`). -/
theorem markov_alkyl_subtree_folding
    {A : Type*} [Ring A] [Algebra R A]
    (tr : A → R)
    (htr_add : ∀ x y : A, tr (x + y) = tr x + tr y)
    (htr_smul : ∀ (r : R) (x : A), tr (algebraMap R A r * x) = r * tr x)
    (wCore ePort : A) (res : AlkylResidue R) :
    tr (wCore * alkylBoundaryElem res ePort) =
      res.mu * tr wCore + res.nu * tr (wCore * ePort) := by
  dsimp [alkylBoundaryElem]
  rw [mul_add, htr_add]
  have h1 : wCore * algebraMap R A res.mu = algebraMap R A res.mu * wCore :=
    (Algebra.commutes res.mu wCore).symm
  have h2 : wCore * (algebraMap R A res.nu * ePort) =
      algebraMap R A res.nu * (wCore * ePort) := by
    rw [← mul_assoc, (Algebra.commutes res.nu wCore).symm, mul_assoc]
  rw [h1, h2, htr_smul, htr_smul]

end MarkovAlkylFolding

section JetAttenuation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **`GB-L4` Jet-Stratified `(ħ_q)^r` Inductive Attenuation Bound (`OC-2.1 #3`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 ≤ ħ_q` and `0 ≤ κ ≤ 1`,
if a substituent perturbation propagates across `r` saturated `σ` links via
`δ (m + 1) = ħ_q * κ * δ m`, then:
1. `|δ r| ≤ ħ_q ^ r * |δ 0|` for every `r : ℕ`;
2. Whenever `10 * ħ_q ≤ 1` (verified at `q₀`: `10 * ħ_{q₀} ≈ 0.990817 < 1`),
   `(10 : R) ^ r * |δ r| ≤ |δ 0|` (at least one decimal order of attenuation per saturated bond). -/
theorem jet_inductive_attenuation_bound
    (hbar kappa : R) (hhbar : 0 ≤ hbar) (hkap0 : 0 ≤ kappa) (hkap1 : kappa ≤ 1)
    (delta : ℕ → R) (hrec : ∀ m : ℕ, delta (m + 1) = hbar * kappa * delta m) (r : ℕ) :
    |delta r| ≤ hbar ^ r * |delta 0| ∧
    (10 * hbar ≤ 1 → (10 : R) ^ r * |delta r| ≤ |delta 0|) := by
  have hbound : ∀ n : ℕ, |delta n| ≤ hbar ^ n * |delta 0| := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
      rw [hrec m, mul_assoc, abs_mul, abs_mul, abs_of_nonneg hhbar, abs_of_nonneg hkap0]
      have h1 : kappa * |delta m| ≤ 1 * (hbar ^ m * |delta 0|) :=
        mul_le_mul hkap1 ih (abs_nonneg _) zero_le_one
      have h2 : hbar * (kappa * |delta m|) ≤ hbar * (hbar ^ m * |delta 0|) :=
        mul_le_mul_of_nonneg_left (by simpa using h1) hhbar
      simpa [pow_succ', mul_assoc] using h2
  refine ⟨hbound r, ?_⟩
  intro h10
  have h10_nonneg : (0 : R) ≤ (10 : R) ^ r := pow_nonneg (by norm_num) r
  have hstep1 : (10 : R) ^ r * |delta r| ≤ (10 : R) ^ r * (hbar ^ r * |delta 0|) :=
    mul_le_mul_of_nonneg_left (hbound r) h10_nonneg
  have hpow : (10 : R) ^ r * hbar ^ r = (10 * hbar) ^ r := (mul_pow (10 : R) hbar r).symm
  have hpow_le_one : (10 * hbar) ^ r ≤ 1 := by
    have h0 : 0 ≤ 10 * hbar := mul_nonneg (by norm_num) hhbar
    simpa using pow_le_pow_left₀ h0 h10 r
  have hstep2 : (10 * hbar) ^ r * |delta 0| ≤ 1 * |delta 0| :=
    mul_le_mul_of_nonneg_right hpow_le_one (abs_nonneg _)
  calc
    (10 : R) ^ r * |delta r| ≤ ((10 : R) ^ r * hbar ^ r) * |delta 0| := by
      simpa [mul_assoc] using hstep1
    _ = (10 * hbar) ^ r * |delta 0| := by rw [hpow]
    _ ≤ |delta 0| := by simpa using hstep2

end JetAttenuation

/-! ## §4. Module `OC-3`: Pre-Archimedean Isodesmic Core Cancellation, Homologous `CH₂`
Linearity, Geminal vs. Edge-Gauche Branching, & `ℤ³` Chair Cyclohexane vs. `C₃/C₄` Strain -/

section IsodesmicAndAlkanes

variable {R : Type*} [CommRing R]

/-- Pre-Archimedean molecular bond-count and topological residual carrier (`OC-3.1 #1`). -/
structure OrganicMolEnergy (R : Type*) where
  nC : ℤ
  nCH : ℤ
  nCC : ℤ
  eTop : R

/-- Stage-`T2` total molecular energy `n_C E_{1s²} + n_{CH} E_{CH} + n_{CC} E_{CC} + E_top`. -/
def molTotalEnergy (eCore1s eCH eCC : R) (g : OrganicMolEnergy R) : R :=
  (g.nC : R) * eCore1s + (g.nCH : R) * eCH + (g.nCC : R) * eCC + g.eTop

/-- **Pre-Archimedean Isodesmic Core & Bond-Count Cancellation (`REQ-OC-GLOBAL-03`, `OC-3.1 #1`,
`OC-BUG-01`):**
Across any finite stoichiometric reaction `s : Finset ι` with integer coefficients `ν : ι → ℤ`
that conserves carbon count (`∑ ν_a n_C = 0`), C–H bond count (`∑ ν_a n_{CH} = 0`), and C–C bond
count (`∑ ν_a n_{CC} = 0`), the reaction energy cancels `E_{1s²}`, `E_{CH}`, and `E_{CC}`
identically in `[CommRing R]`. -/
theorem pre_archimedean_isodesmic_core_cancellation
    {ι : Type*} (s : Finset ι) (nu : ι → ℤ) (G : ι → OrganicMolEnergy R)
    (eCore1s eCH eCC : R)
    (hC : (s.sum fun a => nu a * (G a).nC) = 0)
    (hCH : (s.sum fun a => nu a * (G a).nCH) = 0)
    (hCC : (s.sum fun a => nu a * (G a).nCC) = 0) :
    (s.sum fun a => (nu a : R) * molTotalEnergy eCore1s eCH eCC (G a)) =
      s.sum fun a => (nu a : R) * (G a).eTop := by
  have hcastC : (s.sum fun a => (nu a : R) * ((G a).nC : R)) = 0 := by
    have h0 := congrArg (Int.cast : ℤ → R) hC
    push_cast at h0
    exact h0
  have hcastCH : (s.sum fun a => (nu a : R) * ((G a).nCH : R)) = 0 := by
    have h0 := congrArg (Int.cast : ℤ → R) hCH
    push_cast at h0
    exact h0
  have hcastCC : (s.sum fun a => (nu a : R) * ((G a).nCC : R)) = 0 := by
    have h0 := congrArg (Int.cast : ℤ → R) hCC
    push_cast at h0
    exact h0
  calc
    (s.sum fun a => (nu a : R) * molTotalEnergy eCore1s eCH eCC (G a))
        = (s.sum fun a => (nu a : R) * ((G a).nC : R)) * eCore1s +
          (s.sum fun a => (nu a : R) * ((G a).nCH : R)) * eCH +
          (s.sum fun a => (nu a : R) * ((G a).nCC : R)) * eCC +
          (s.sum fun a => (nu a : R) * (G a).eTop) := by
        simp only [molTotalEnergy, Finset.sum_mul]
        rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun a _ => ?_
        ring
    _ = s.sum fun a => (nu a : R) * (G a).eTop := by
        rw [hcastC, hcastCH, hcastCC]
        ring

end IsodesmicAndAlkanes

section AlkaneHomologousAndBranching

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Homologous `n`-Alkane `CH₂` Asymptotic Linearity (`OC-3.1 #2`):**
For linear `n`-alkanes with energy `E(N) = E_end + N • ΔH_{CH₂} + tail(N)` whose inductive end-effect
tail obeys `tail(N + 1) = ħ_q * κ * tail(N)` (`0 ≤ ħ_q`, `0 ≤ κ ≤ 1`):
1. The finite second difference cancels `E_end` and `ΔH_{CH₂}` identically:
   `E(N + 2) - 2 * E(N + 1) + E(N) = (ħ_q * κ - 1) ^ 2 * tail(N)`;
2. Whenever `ħ_q * κ ≤ 1`, `|E(N + 2) - 2 * E(N + 1) + E(N)| ≤ ħ_q ^ N * |tail 0|`. -/
theorem alkane_methylene_asymptotic_linearity
    (eEnd dH_CH2 hbar kappa : R)
    (hhbar : 0 ≤ hbar) (hkap0 : 0 ≤ kappa) (hkap1 : kappa ≤ 1) (hprod1 : hbar * kappa ≤ 1)
    (tail : ℕ → R) (hrec : ∀ m : ℕ, tail (m + 1) = hbar * kappa * tail m) (N : ℕ) :
    let E := fun n : ℕ => eEnd + (n : R) * dH_CH2 + tail n
    E (N + 2) - 2 * E (N + 1) + E N = (hbar * kappa - 1) ^ 2 * tail N ∧
    |E (N + 2) - 2 * E (N + 1) + E N| ≤ hbar ^ N * |tail 0| := by
  intro E
  have hE : E (N + 2) - 2 * E (N + 1) + E N = (hbar * kappa - 1) ^ 2 * tail N := by
    dsimp [E]
    have h1 := hrec N
    have h2 := hrec (N + 1)
    push_cast
    rw [h2, h1]
    ring
  refine ⟨hE, ?_⟩
  rw [hE, abs_mul]
  have hhk_nonneg : 0 ≤ hbar * kappa := mul_nonneg hhbar hkap0
  have h1_sub_nonneg : 0 ≤ 1 - hbar * kappa := sub_nonneg.mpr hprod1
  have h1_sub_le1 : 1 - hbar * kappa ≤ 1 := by linarith
  have hsq_le1 : |(hbar * kappa - 1) ^ 2| ≤ 1 := by
    have hrew : (hbar * kappa - 1) ^ 2 = (1 - hbar * kappa) ^ 2 := by ring
    rw [hrew, abs_of_nonneg (sq_nonneg _)]
    have := mul_le_mul h1_sub_le1 h1_sub_le1 h1_sub_nonneg zero_le_one
    simpa [sq] using this
  have htailN := (jet_inductive_attenuation_bound hbar kappa hhbar hkap0 hkap1 tail hrec N).1
  have hmul := mul_le_mul hsq_le1 htailN (abs_nonneg _) zero_le_one
  simpa using hmul

/-- Geminal C–C–C pair count `k(k - 1)/2` on a carbon vertex of C–C degree `k`. -/
def geminalVertexPairs (k : ℕ) : ℕ :=
  k * (k - 1) / 2

/-- Total geminal C–C–C pair count `P_gem(T)` across vertex C–C degrees `degs : List ℕ`. -/
def totalGeminalPairs (degs : List ℕ) : ℕ :=
  (degs.map geminalVertexPairs).sum

/-- Exact minimum forced staggered `1,4`-gauche clash count on an internal C–C edge `(u, v)`
with carbon degrees `(ku, kv)` (`OC-3.1 #3`, `OC-BUG-09`):
`g_min(k_u, k_v) = (k_u - 1)(k_v - 1) - min(k_u - 1, k_v - 1)`. -/
def gMinEdge (ku kv : ℕ) : ℕ :=
  (ku - 1) * (kv - 1) - min (ku - 1) (kv - 1)

/-- Total minimum forced `1,4`-gauche clashes across C–C bond edges `edges : List (ℕ × ℕ)`. -/
def totalGaucheClashes (edges : List (ℕ × ℕ)) : ℕ :=
  (edges.map fun e => gMinEdge e.1 e.2).sum

/-- Net branched-alkane topological stabilization `P_gem • w_gem - G_gauche • w_gauche` in `R`. -/
def alkaneBranchStab (degs : List ℕ) (edges : List (ℕ × ℕ)) (wGem wGauche : R) : R :=
  (totalGeminalPairs degs : R) * wGem - (totalGaucheClashes edges : R) * wGauche

/-- **Alkane Branching Geminal Stabilization & Edge-Gauche Theorem (`OC-3.1 #3`, `OC-BUG-09`):**
1. Exact combinatorial counts on the butane (`C₄H₁₀`) and pentane (`C₅H₁₂`) isomer series:
   - `n`-butane: `P_gem = 2, G_gauche = 0`; isobutane: `P_gem = 3, G_gauche = 0`;
   - `n`-pentane: `P_gem = 3, G_gauche = 0`; isopentane: `P_gem = 4, G_gauche = 1`
     (`gMinEdge 3 2 = 1`); neopentane: `P_gem = 6, G_gauche = 0` (`gMinEdge 4 1 = 0`);
   - `2,3`-dimethylbutane central `(3, 3)` edge: `gMinEdge 3 3 = 2`;
2. Whenever `0 < w_gauche < w_gem` in `R`, isodesmic stability strictly obeys NIST gas-phase order:
   `stab(n-butane) < stab(isobutane)` and
   `stab(n-pentane) < stab(isopentane) < stab(neopentane)`. -/
theorem alkane_branching_geminal_stabilization
    (wGem wGauche : R) (hGauche : 0 < wGauche) (hLt : wGauche < wGem) :
    let nButDeg := [1, 2, 2, 1];       let nButEdg := [(1, 2), (2, 2), (2, 1)]
    let iButDeg := [3, 1, 1, 1];       let iButEdg := [(3, 1), (3, 1), (3, 1)]
    let nPenDeg := [1, 2, 2, 2, 1];    let nPenEdg := [(1, 2), (2, 2), (2, 2), (2, 1)]
    let iPenDeg := [1, 1, 3, 2, 1];    let iPenEdg := [(3, 1), (3, 1), (3, 2), (2, 1)]
    let neoPDeg := [4, 1, 1, 1, 1];    let neoPEdg := [(4, 1), (4, 1), (4, 1), (4, 1)]
    (totalGeminalPairs nButDeg = 2 ∧ totalGaucheClashes nButEdg = 0 ∧
     totalGeminalPairs iButDeg = 3 ∧ totalGaucheClashes iButEdg = 0 ∧
     totalGeminalPairs nPenDeg = 3 ∧ totalGaucheClashes nPenEdg = 0 ∧
     totalGeminalPairs iPenDeg = 4 ∧ totalGaucheClashes iPenEdg = 1 ∧
     totalGeminalPairs neoPDeg = 6 ∧ totalGaucheClashes neoPEdg = 0 ∧
     gMinEdge 3 3 = 2) ∧
    alkaneBranchStab nButDeg nButEdg wGem wGauche <
      alkaneBranchStab iButDeg iButEdg wGem wGauche ∧
    alkaneBranchStab nPenDeg nPenEdg wGem wGauche <
      alkaneBranchStab iPenDeg iPenEdg wGem wGauche ∧
    alkaneBranchStab iPenDeg iPenEdg wGem wGauche <
      alkaneBranchStab neoPDeg neoPEdg wGem wGauche := by
  have hcounts :
      totalGeminalPairs [1, 2, 2, 1] = 2 ∧ totalGaucheClashes [(1, 2), (2, 2), (2, 1)] = 0 ∧
      totalGeminalPairs [3, 1, 1, 1] = 3 ∧ totalGaucheClashes [(3, 1), (3, 1), (3, 1)] = 0 ∧
      totalGeminalPairs [1, 2, 2, 2, 1] = 3 ∧ totalGaucheClashes [(1, 2), (2, 2), (2, 2), (2, 1)] = 0 ∧
      totalGeminalPairs [1, 1, 3, 2, 1] = 4 ∧ totalGaucheClashes [(3, 1), (3, 1), (3, 2), (2, 1)] = 1 ∧
      totalGeminalPairs [4, 1, 1, 1, 1] = 6 ∧ totalGaucheClashes [(4, 1), (4, 1), (4, 1), (4, 1)] = 0 ∧
      gMinEdge 3 3 = 2 := by
    decide
  dsimp only [alkaneBranchStab]
  rcases hcounts with ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩
  refine ⟨⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩, ?_, ?_, ?_⟩
  · rw [h1, h2, h3, h4]; push_cast; linarith
  · rw [h5, h6, h7, h8]; push_cast; linarith
  · rw [h7, h8, h9, h10]; push_cast; linarith

end AlkaneHomologousAndBranching

section CycloalkaneChairAndStrain

/-- Integer 3-vector `ℤ³` for exact trigonometry-free `D_{3d}` chair cyclohexane geometry
(`OC-3.1 #4`, `OC-BUG-03`). -/
abbrev Vec3Z := ℤ × ℤ × ℤ

def add3Z (u v : Vec3Z) : Vec3Z := (u.1 + v.1, u.2.1 + v.2.1, u.2.2 + v.2.2)
def neg3Z (u : Vec3Z) : Vec3Z := (-u.1, -u.2.1, -u.2.2)
def dot3Z (u v : Vec3Z) : ℤ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2
def cross3Z (u v : Vec3Z) : Vec3Z :=
  (u.2.1 * v.2.2 - u.2.2 * v.2.1,
   u.2.2 * v.1 - u.1 * v.2.2,
   u.1 * v.2.1 - u.2.1 * v.1)

/-- The `6` exact `ℤ³` bond vectors around `D_{3d}` chair cyclohexane (`C₆H₁₂`):
`u₀ = (1,1,1), u₁ = (1,-1,1), u₂ = (1,-1,-1), u₃ = (-1,-1,-1), u₄ = (-1,1,-1), u₅ = (-1,1,1)`. -/
def chairBondVec (i : Fin 6) : Vec3Z :=
  match i.val with
  | 0 => ( 1,  1,  1)
  | 1 => ( 1, -1,  1)
  | 2 => ( 1, -1, -1)
  | 3 => (-1, -1, -1)
  | 4 => (-1,  1, -1)
  | _ => (-1,  1,  1)

/-- Cyclic successor `(i + 1) mod 6` on `Fin 6`. -/
def nextFin6 (i : Fin 6) : Fin 6 :=
  ⟨(i.val + 1) % 6, Nat.mod_lt _ (by decide)⟩

/-- **Cycloalkane Baeyer Angle-Strain & `D_{3d}` Chair Puckering Relief (`OC-3.1 #4`, `OC-BUG-03`):**
1. **Chair Cyclohexane (`N = 6`, `Tier C0`, Zero Angle Defect & Pure `±60°` Staggered Torsion):**
   In `ℤ³`, the `6` bond vectors `chairBondVec` close the ring (`∑_{i=0}^5 u_i = (0, 0, 0)`),
   have uniform squared norm `‖u_i‖² = 3` (`L = 3`), zero tetrahedral Gram angle defect
   `3 + 3 * ⟨-u_i, u_{i+1}⟩ = 0` (`c_i = -1`, `cos θ = -1/3`) at every vertex `i ∈ Fin 6`,
   and exact `±60°` staggered dihedral torsion `4 * ⟨u_i × u_{i+1}, u_{i+1} × u_{i+2}⟩² =
   ‖u_i × u_{i+1}‖² * ‖u_{i+1} × u_{i+2}‖²` (`cos² φ = 1/4`, `‖u_i × u_{i+1}‖² = 8`);
2. **Cyclopropane (`N = 3`) & Cyclobutane (`N = 4`) Positive Angle Defect (`Tier C1`):**
   Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with squared bond length
   `0 < L`, equilateral `C₃` (`2 * c₃ = L`, `60°` interior angle) has strictly positive cleared
   tetrahedral defect `(2 * L + 3 * (2 * c₃)) ^ 2 = 25 * L ^ 2 > 0`, and planar `C₄` (`c₄ = 0`,
   `90°` interior angle) has strictly positive defect `(L + 3 * c₄) ^ 2 = L ^ 2 > 0`. -/
theorem cycloalkane_baeyer_puckering_relief
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (L c3 : R) (hL : 0 < L) (hC3 : 2 * c3 = L) :
    (add3Z (chairBondVec 0) (add3Z (chairBondVec 1) (add3Z (chairBondVec 2)
      (add3Z (chairBondVec 3) (add3Z (chairBondVec 4) (chairBondVec 5))))) = (0, 0, 0) ∧
     (∀ i : Fin 6, dot3Z (chairBondVec i) (chairBondVec i) = 3) ∧
     (∀ i : Fin 6, 3 + 3 * dot3Z (neg3Z (chairBondVec i)) (chairBondVec (nextFin6 i)) = 0) ∧
     (∀ i : Fin 6,
       let n1 := cross3Z (chairBondVec i) (chairBondVec (nextFin6 i))
       let n2 := cross3Z (chairBondVec (nextFin6 i)) (chairBondVec (nextFin6 (nextFin6 i)))
       dot3Z n1 n1 = 8 ∧ 4 * (dot3Z n1 n2) ^ 2 = dot3Z n1 n1 * dot3Z n2 n2)) ∧
    ((2 * L + 3 * (2 * c3)) ^ 2 = 25 * L ^ 2 ∧ 0 < (2 * L + 3 * (2 * c3)) ^ 2) ∧
    0 < (L + 3 * (0 : R)) ^ 2 := by
  have hchair :
      add3Z (chairBondVec 0) (add3Z (chairBondVec 1) (add3Z (chairBondVec 2)
        (add3Z (chairBondVec 3) (add3Z (chairBondVec 4) (chairBondVec 5))))) = (0, 0, 0) ∧
      (∀ i : Fin 6, dot3Z (chairBondVec i) (chairBondVec i) = 3) ∧
      (∀ i : Fin 6, 3 + 3 * dot3Z (neg3Z (chairBondVec i)) (chairBondVec (nextFin6 i)) = 0) ∧
      (∀ i : Fin 6,
        let n1 := cross3Z (chairBondVec i) (chairBondVec (nextFin6 i))
        let n2 := cross3Z (chairBondVec (nextFin6 i)) (chairBondVec (nextFin6 (nextFin6 i)))
        dot3Z n1 n1 = 8 ∧ 4 * (dot3Z n1 n2) ^ 2 = dot3Z n1 n1 * dot3Z n2 n2) := by
    decide
  have hL2 : 0 < L ^ 2 := pow_pos hL 2
  have hc3_eq : (2 * L + 3 * (2 * c3)) ^ 2 = 25 * L ^ 2 := by
    rw [hC3]; ring
  refine ⟨hchair, ⟨hc3_eq, ?_⟩, ?_⟩
  · rw [hc3_eq]
    exact mul_pos (by norm_num) hL2
  · simpa using hL2

end CycloalkaneChairAndStrain

/-! ## §5. Module `OC-4`: Linear Polyene Peierls Gap & Algebraic Hückel `4m + 2` vs. `4m`
Cyclic Singlet Dichotomy -/

/-- **Uniform Polyene Peierls Transfer Gap (`OC-4.1 #1`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `c : QCarrier R`, `1 < c.q`,
`0 < c.q_inv`, and `0 < E_π0`, the asymptotic 2-strand Hecke singlet floor `c.step_h ^ 2 * E_π0`
is strictly positive and bounds `gap(N) = c.step_h ^ 2 * E_π0 + δ_N` (`0 ≤ δ_N`) uniformly below
for every chain length `N : ℕ` (forbidding metallic gap closure as `N → ∞`). -/
theorem polyene_peierls_gap_pos_of_q_gt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : QCarrier R) (hq1 : 1 < c.q) (hqi : 0 < c.q_inv)
    (ePi0 : R) (hePi : 0 < ePi0)
    (deltaN : ℕ → R) (hdelta : ∀ N : ℕ, 0 ≤ deltaN N) :
    0 < c.step_h ^ 2 * ePi0 ∧
    ∀ N : ℕ, c.step_h ^ 2 * ePi0 ≤ c.step_h ^ 2 * ePi0 + deltaN N := by
  have hstep_pos := (c.hbar_q_and_step_h_pos hq1 hqi).2.1
  have hfloor : 0 < c.step_h ^ 2 * ePi0 := mul_pos (pow_pos hstep_pos 2) hePi
  exact ⟨hfloor, fun N => le_add_of_nonneg_right (hdelta N)⟩

/-- Jordan–Wigner per-spin cyclic `N`-fermion translation parity `(-1)^{N - 1} ∈ ℤ`
(`OC-4.1 #2`, `OC-BUG-10`). -/
def jwCyclicParity (N : ℕ) : ℤ :=
  (-1 : ℤ) ^ (N - 1)

/-- Quotient polynomial `Q_{4m}(X)` witnessing `X ^ (4(m + 1)) - 1 = (X ^ 2 + 1) * Q_{4m}(X)`. -/
def huckel4mQuot {R : Type*} [CommRing R] (X : R) : ℕ → R
  | 0     => X ^ 2 - 1
  | m + 1 => X ^ 4 * huckel4mQuot X m + (X ^ 2 - 1)

/-- Quotient polynomial `Q_{4m+2}(X)` witnessing `X ^ (4m + 2) + 1 = (X ^ 2 + 1) * Q_{4m+2}(X)`. -/
def huckel4m2Quot {R : Type*} [CommRing R] (X : R) : ℕ → R
  | 0     => 1
  | m + 1 => X ^ 4 * huckel4m2Quot X m + (1 - X ^ 2)

/-- **Algebraic Hückel `4m + 2` vs. `4m` Cyclic Parity & Frontier-Locus Theorem
(`OC-4.1 #2`, `OC-BUG-05`, `OC-BUG-10`):**
1. **Jordan–Wigner Boundary Sign:**
   - For odd `N = 2m + 1` (`2N = 4m + 2` `π`-electrons, Hückel aromatic `Tier C0`),
     `jwCyclicParity (2 * m + 1) = +1`;
   - For even `N = 2(m + 1)` (`2N = 4(m + 1)` `π`-electrons, antiaromatic `Tier C2`),
     `jwCyclicParity (2 * (m + 1)) = -1`;
2. **Exact `[CommRing R]` Frontier-Locus Dichotomy (`X² + 1 = 0` Non-Bonding Shell):**
   - On every `4(m + 1)`-ring, `X ^ (4 * (m + 1)) - 1 = (X ^ 2 + 1) * huckel4mQuot X m`, so any
     frontier mode with `X ^ 2 + 1 = 0` annihilates `X ^ (4 * (m + 1)) - 1` (`ΔE_gap = 0`,
     half-filled doublet `Tier C2`);
   - On every `(4m + 2)`-ring, `X ^ (4 * m + 2) - 1 = (X ^ 2 + 1) * huckel4m2Quot X m - 2`, so at
     `X ^ 2 + 1 = 0` it evaluates to `-2` (strictly non-zero whenever `(2 : R) ≠ 0`, `Tier C0`);
3. **Peierls (`D_{2h}`) & Non-Planar `D_{2d}` Tub Symmetry-Breaking Relief (`Tier C2 → Tier C1`):**
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, alternating bond couplings
   `t₁ ≠ t₂` open a strictly positive squared frontier gap `(2 * t₁ - 2 * t₂) ^ 2 = 4 * (t₁ - t₂) ^ 2 > 0`. -/
theorem huckel_4m_plus_2_vs_4m_cyclic_parity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m : ℕ) (X t1 t2 : R) (ht : t1 ≠ t2) :
    (jwCyclicParity (2 * m + 1) = 1 ∧ jwCyclicParity (2 * (m + 1)) = -1) ∧
    (X ^ (4 * (m + 1)) - 1 = (X ^ 2 + 1) * huckel4mQuot X m ∧
     X ^ (4 * m + 2) - 1 = (X ^ 2 + 1) * huckel4m2Quot X m - 2 ∧
     (X ^ 2 + 1 = 0 → X ^ (4 * (m + 1)) - 1 = 0 ∧ X ^ (4 * m + 2) - 1 = -2)) ∧
    0 < (2 * t1 - 2 * t2) ^ 2 := by
  have hjw1 : jwCyclicParity (2 * m + 1) = 1 := by
    dsimp [jwCyclicParity]
    rw [pow_mul]
    norm_num
  have hjw2 : jwCyclicParity (2 * (m + 1)) = -1 := by
    dsimp [jwCyclicParity]
    have hsub : 2 * (m + 1) - 1 = 2 * m + 1 := by omega
    rw [hsub, pow_succ, pow_mul]
    norm_num
  have hdiv4m : ∀ k : ℕ, X ^ (4 * (k + 1)) - 1 = (X ^ 2 + 1) * huckel4mQuot X k := by
    intro k
    induction k with
    | zero =>
      dsimp [huckel4mQuot]; ring
    | succ k ih =>
      dsimp [huckel4mQuot]
      have hexp : 4 * (k + 1 + 1) = 4 * (k + 1) + 4 := by omega
      rw [hexp, pow_add]
      linear_combination (X ^ 4) * ih
  have hdiv4m2 : ∀ k : ℕ, X ^ (4 * k + 2) - 1 = (X ^ 2 + 1) * huckel4m2Quot X k - 2 := by
    intro k
    induction k with
    | zero =>
      dsimp [huckel4m2Quot]; ring
    | succ k ih =>
      dsimp [huckel4m2Quot]
      have hexp : 4 * (k + 1) + 2 = (4 * k + 2) + 4 := by omega
      rw [hexp, pow_add]
      linear_combination (X ^ 4) * ih
  have h1 := hdiv4m m
  have h2 := hdiv4m2 m
  have hgap : 0 < (2 * t1 - 2 * t2) ^ 2 := by
    have hne : 2 * t1 - 2 * t2 ≠ 0 := by
      intro h0
      apply ht
      linarith
    exact sq_pos_of_ne_zero hne
  refine ⟨⟨hjw1, hjw2⟩, ⟨h1, h2, ?_⟩, hgap⟩
  intro hX
  rw [h1, h2, hX, zero_mul]
  exact ⟨rfl, by ring⟩

/-! ## §6. Module `OC-5`: Heteroatom Jucys–Murphy Polarization (`>C=O`), Amide Planarity Barrier,
& Woodward–Hoffmann Pericyclic Mirror-Skein Parity -/

section FunctionalGroupsAndAmide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Second-row heteroatom Jucys–Murphy shift `δ_Z(c) = (Z - 6) • step_h` (`Z = 7` N, `Z = 8` O,
`Z = 9` F; `OC-5.1`). -/
def heteroatomJMShift (c : QCarrier R) (Z : ℤ) : R :=
  (Z - 6 : ℤ) * c.step_h

/-- Cleared `2`-site polarized `π` discriminant `disc(δ, t_π) = 4 t_π² + 4 δ²` of
`X² - 2 δ X - t_π² = 0` (`ΔE_{π→π*}² = disc(δ, t_π)`). -/
def carbonylPiDisc (delta tPi : R) : R :=
  4 * tPi ^ 2 + 4 * delta ^ 2

/-- **Carbonyl `>C=O` Polarization & Sub-Gap `n → π*` Band (`OC-5.2 #1`, `OC-BUG-07`):**
For Oxygen (`Z = 8`, `δ_O = heteroatomJMShift c 8 = 2 * c.step_h`) with `1 < c.q`, `0 < c.q_inv`,
and `t_π ≠ 0`:
1. `δ_O = 2 * c.step_h > 0` and `carbonylPiDisc δ_O t_π - carbonylPiDisc 0 t_π = 4 * δ_O ^ 2 > 0`
   (polarizing `>C=O` strictly widens the `π → π*` gap above unpolarized `>C=C<`);
2. Centered at `δ_O`, the non-bonding Oxygen lone-pair level `E_n = δ_O` satisfies
   `4 * (E_n - δ_O) ^ 2 < carbonylPiDisc δ_O t_π` (sitting strictly between `E_π` and `E_{π*}`,
   producing a strictly smaller sub-gap `n → π*` transition than `π → π*`). -/
theorem carbonyl_polarization_and_n_pi_star
    (c : QCarrier R) (hq1 : 1 < c.q) (hqi : 0 < c.q_inv)
    (tPi : R) (htPi : tPi ≠ 0) :
    let dO := heteroatomJMShift c 8
    dO = 2 * c.step_h ∧
    0 < dO ∧
    carbonylPiDisc dO tPi - carbonylPiDisc 0 tPi = 4 * dO ^ 2 ∧
    carbonylPiDisc 0 tPi < carbonylPiDisc dO tPi ∧
    4 * (dO - dO) ^ 2 < carbonylPiDisc dO tPi := by
  intro dO
  have hstep_pos := (c.hbar_q_and_step_h_pos hq1 hqi).2.1
  have hdO_eq : dO = 2 * c.step_h := by
    dsimp [dO, heteroatomJMShift]; norm_num
  have hdO_pos : 0 < dO := by rw [hdO_eq]; linarith
  have hdiff : carbonylPiDisc dO tPi - carbonylPiDisc 0 tPi = 4 * dO ^ 2 := by
    dsimp [carbonylPiDisc]; ring
  have hdO2_pos : 0 < 4 * dO ^ 2 := mul_pos (by norm_num) (pow_pos hdO_pos 2)
  have htPi2_pos : 0 < 4 * tPi ^ 2 := mul_pos (by norm_num) (sq_pos_of_ne_zero htPi)
  refine ⟨hdO_eq, hdO_pos, hdiff, by linarith, ?_⟩
  dsimp [carbonylPiDisc]
  linarith

/-- Cleared 3-center 4-electron amide (`O=C–N`) resonance stabilization functional modulated by
dihedral twist factor `τ_twist ∈ R` (`τ_twist = 1` planar `sp²`, `τ_twist = 0` orthogonal `90°`). -/
def amideResonanceGain (tauTwist tCN gCO : R) : R :=
  tauTwist ^ 2 * tCN ^ 2 * gCO

/-- **Amide / Peptide `O=C–NH` Planarity Barrier (`OC-5.2 #2`):**
Whenever `t_CN ≠ 0` and `0 < g_CO`:
1. At orthogonal `90°` twist (`τ_twist = 0`), `amideResonanceGain 0 t_CN g_CO = 0`;
2. At planar geometry (`τ_twist = 1`), the rotation barrier
   `Δ_amide := amideResonanceGain 1 t_CN g_CO = t_CN ^ 2 * g_CO` is strictly positive (`0 < Δ_amide`);
3. For every partially twisted conformation with `τ_twist ^ 2 < 1`,
   `amideResonanceGain τ_twist t_CN g_CO < amideResonanceGain 1 t_CN g_CO`. -/
theorem amide_peptide_planarity_barrier
    (tauTwist tCN gCO : R) (htCN : tCN ≠ 0) (hgCO : 0 < gCO) (htau : tauTwist ^ 2 < 1) :
    amideResonanceGain 0 tCN gCO = 0 ∧
    0 < amideResonanceGain 1 tCN gCO ∧
    amideResonanceGain tauTwist tCN gCO < amideResonanceGain 1 tCN gCO := by
  have htCN2 : 0 < tCN ^ 2 := sq_pos_of_ne_zero htCN
  have hbar_pos : 0 < tCN ^ 2 * gCO := mul_pos htCN2 hgCO
  dsimp [amideResonanceGain]
  refine ⟨by ring, by simpa using hbar_pos, ?_⟩
  have hdiff : 1 * tCN ^ 2 * gCO - tauTwist ^ 2 * tCN ^ 2 * gCO =
      (1 - tauTwist ^ 2) * (tCN ^ 2 * gCO) := by ring
  have hpos : 0 < (1 - tauTwist ^ 2) * (tCN ^ 2 * gCO) :=
    mul_pos (sub_pos.mpr htau) hbar_pos
  linarith

end FunctionalGroupsAndAmide

/-- **Woodward–Hoffmann Suprafacial Cycloaddition Mirror-Skein Parity Theorem
(`OC-5.2 #3`, `OC-BUG-11`):**
Under the bond-bisecting vertical mirror plane `P_bisect`, reactant polyenes of `p` and `q`
conjugated double bonds carry `(p + 1) / 2 + (q + 1) / 2` filled symmetric orbitals while the
cycloadduct carries `1 + p / 2 + q / 2` symmetric orbitals (`1` symmetric `σ_+` from the newly
formed σ-bond pair plus `p / 2 + q / 2` from the residual `(p - 1)` and `(q - 1)` π-systems):
1. Universal equivalence: `(p + 1) / 2 + (q + 1) / 2 = 1 + p / 2 + q / 2 ↔ (p + q) % 2 = 1`
   (`2(p + q) ≡ 2 (mod 4)`, the `4m + 2` thermal suprafacial rule);
2. Concrete selection rules: `[4 + 2]` Diels–Alder (`p = 2, q = 1`) and `[6 + 4]` (`p = 3, q = 2`)
   conserve mirror symmetry (`Tier C0`), whereas thermal `[2 + 2]` (`p = 1, q = 1`) and `[4 + 4]`
   (`p = 2, q = 2`) violate mirror symmetry (`Tier C2`). -/
theorem woodward_hoffmann_cycloaddition_parity :
    (∀ p q : ℕ, (p + 1) / 2 + (q + 1) / 2 = 1 + p / 2 + q / 2 ↔ (p + q) % 2 = 1) ∧
    ((2 + 1) / 2 + (1 + 1) / 2 = 1 + 2 / 2 + 1 / 2) ∧
    ((3 + 1) / 2 + (2 + 1) / 2 = 1 + 3 / 2 + 2 / 2) ∧
    ((1 + 1) / 2 + (1 + 1) / 2 ≠ 1 + 1 / 2 + 1 / 2) ∧
    ((2 + 1) / 2 + (2 + 1) / 2 ≠ 1 + 2 / 2 + 2 / 2) := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro p q
  omega

/-! ## §7. Zero-Instance `[Conditional]` Hypothesis Class, `ℤ` Witness, & Master Package -/

/-- Explicit zero-instance `[Conditional]` hypothesis carrier for the QOU Organic Chemistry
Toolbox (`0` global instances, preserving honest `[Conditional]` scorecard tracking). -/
class OrganicConfinementToolboxClass (R : Type*) [CommRing R] where
  carrier : QCarrier R
  eHeartree : R
  eSigmaCC : R
  ePiCC : R
  wGem : R
  wGauche : R

/-- Constructive `ℤ` consistency witness certifying non-vacuity of
`OrganicConfinementToolboxClass` without declaring a global `instance`. -/
def trivialModelOrganicConfinementToolbox : OrganicConfinementToolboxClass ℤ where
  carrier := { q := 1, q_inv := 1, h_inv := by norm_num }
  eHeartree := 2625
  eSigmaCC := 377
  ePiCC := 351
  wGem := 8
  wGauche := 3

/-- **Master Stage-`T2` Verification Package (`organic_confinement_and_toolbox_package`):**
Bundles the headline laws across Modules `OC-1` through `OC-5`:
1. `OC-1`: `14`-state Catalan `LinkState4` bijection & Temperley–Lieb generator relations,
   `[3]_q = q² + 1 + q⁻²`, carbon hybridization Gram factorization, and bond-multiplicity
   concavity + alkene polymerization exothermicity;
2. `OC-2`: `O(1)` Markov alkyl subtree trace factorization and `GB-L4` `(ħ_q)^r` / `10^r` jet
   attenuation bound;
3. `OC-3`: edge-gauche branched-alkane stability ordering (`neopentane > isopentane > n-pentane`)
   and exact `ℤ³` chair cyclohexane zero tetrahedral angle defect (`3 + 3 * (-1) = 0`);
4. `OC-4`: uniform polyene Peierls transfer gap `(step_h)² * E_π0 > 0` and Hückel `4m + 2` vs.
   `4m` cyclic Jordan–Wigner + `[CommRing R]` polynomial dichotomy;
5. `OC-5`: carbonyl `>C=O` polarization discriminant widening and Woodward–Hoffmann
   `(p + 1)/2 + (q + 1)/2 = 1 + p/2 + q/2 ↔ (p + q) % 2 = 1` cycloaddition parity rule. -/
theorem organic_confinement_and_toolbox_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : QCarrier R) (hq1 : 1 < c.q) (hqi : 0 < c.q_inv) (h10 : 10 * c.hbar_q ≤ 1)
    (eSigma ePi wGem wGauche tPi : R)
    (hSig : 0 < eSigma) (hPi_lo : c.hbar_q ^ 2 * eSigma < ePi) (hPi_hi : ePi < eSigma)
    (hGauche : 0 < wGauche) (hGem : wGauche < wGem) (htPi : tPi ≠ 0)
    (delta : ℕ → R) (hrec : ∀ m : ℕ, delta (m + 1) = c.hbar_q * 1 * delta m) (r m : ℕ) (X : R) :
    (allLinkState4.length = 14 ∧
     c.qInt3 = c.q ^ 2 + 1 + c.q_inv ^ 2 ∧
     (∀ i : Fin 3, tl4Mul (tl4Gen c.dLoop i) (tl4Gen c.dLoop i) =
        tl4Smul c.dLoop (tl4Gen c.dLoop i)) ∧
     0 < 2 * bondEnergyOrder1 eSigma - bondEnergyOrder2 eSigma ePi ∧
     bondEnergyOrder3 eSigma ePi (c.hbar_q ^ 2 * eSigma) - bondEnergyOrder2 eSigma ePi <
       bondEnergyOrder2 eSigma ePi - bondEnergyOrder1 eSigma) ∧
    (|delta r| ≤ c.hbar_q ^ r * |delta 0| ∧ (10 : R) ^ r * |delta r| ≤ |delta 0|) ∧
    (alkaneBranchStab [1, 2, 2, 2, 1] [(1, 2), (2, 2), (2, 2), (2, 1)] wGem wGauche <
       alkaneBranchStab [1, 1, 3, 2, 1] [(3, 1), (3, 1), (3, 2), (2, 1)] wGem wGauche ∧
     alkaneBranchStab [1, 1, 3, 2, 1] [(3, 1), (3, 1), (3, 2), (2, 1)] wGem wGauche <
       alkaneBranchStab [4, 1, 1, 1, 1] [(4, 1), (4, 1), (4, 1), (4, 1)] wGem wGauche ∧
     (∀ i : Fin 6, 3 + 3 * dot3Z (neg3Z (chairBondVec i)) (chairBondVec (nextFin6 i)) = 0)) ∧
    (0 < c.step_h ^ 2 * eSigma ∧
     jwCyclicParity (2 * m + 1) = 1 ∧ jwCyclicParity (2 * (m + 1)) = -1 ∧
     X ^ (4 * (m + 1)) - 1 = (X ^ 2 + 1) * huckel4mQuot X m ∧
     X ^ (4 * m + 2) - 1 = (X ^ 2 + 1) * huckel4m2Quot X m - 2) ∧
    (carbonylPiDisc 0 tPi < carbonylPiDisc (heteroatomJMShift c 8) tPi ∧
     (∀ p q : ℕ, (p + 1) / 2 + (q + 1) / 2 = 1 + p / 2 + q / 2 ↔ (p + q) % 2 = 1)) := by
  have hcat := linkState4_catalan14_bijection_and_closure
  have htl := tl4_temperley_lieb_relations c.dLoop
  have hconc := bond_multiplicity_energy_concavity c hq1 hqi eSigma ePi hSig hPi_lo hPi_hi
  have hbar_nn : 0 ≤ c.hbar_q := le_of_lt (c.hbar_q_and_step_h_pos hq1 hqi).1
  have hjet := jet_inductive_attenuation_bound c.hbar_q 1 hbar_nn zero_le_one le_rfl delta hrec r
  have hbr := alkane_branching_geminal_stabilization wGem wGauche hGauche hGem
  have hpe := polyene_peierls_gap_pos_of_q_gt_one c hq1 hqi eSigma hSig (fun _ => 0) (fun _ => le_rfl)
  have hhu := huckel_4m_plus_2_vs_4m_cyclic_parity m X 1 0 one_ne_zero
  have hco := carbonyl_polarization_and_n_pi_star c hq1 hqi tPi htPi
  have hwh := woodward_hoffmann_cycloaddition_parity
  have hchair0 : ∀ i : Fin 6,
      3 + 3 * dot3Z (neg3Z (chairBondVec i)) (chairBondVec (nextFin6 i)) = 0 := by
    decide
  exact ⟨⟨hcat.1, c.qInt3_eq, htl.1, hconc.2.2.2.1, hconc.2.2.2.2⟩,
    ⟨hjet.1, hjet.2 h10⟩,
    ⟨hbr.2.2.1, hbr.2.2.2, hchair0⟩,
    ⟨hpe.1, hhu.1.1, hhu.1.2, hhu.2.1.1, hhu.2.1.2.1⟩,
    ⟨hco.2.2.2.1, hwh.1⟩⟩

/-! ### The bond scales are not fixed by the package

Every hypothesis that `organic_confinement_and_toolbox_package` puts on the
bond scales `(eSigma, ePi, wGem, wGauche)` is homogeneous of degree one.  So a
positive rescaling of an admissible tuple is admissible, and the package holds
for it with the same conclusions.  The scales are therefore a choice: nothing
in the package fixes them.  No measured value enters. -/

/-- **Scaling lemma.** The hypotheses of `organic_confinement_and_toolbox_package`
on the bond scales are preserved by every positive rescaling `lam`. -/
theorem organic_bond_scale_hyps_rescale
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (hbar eSigma ePi wGem wGauche lam : R) (hlam : 0 < lam)
    (hSig : 0 < eSigma) (hPi_lo : hbar ^ 2 * eSigma < ePi) (hPi_hi : ePi < eSigma)
    (hGauche : 0 < wGauche) (hGem : wGauche < wGem) :
    0 < lam * eSigma ∧ hbar ^ 2 * (lam * eSigma) < lam * ePi ∧ lam * ePi < lam * eSigma ∧
      0 < lam * wGauche ∧ lam * wGauche < lam * wGem := by
  refine ⟨mul_pos hlam hSig, ?_, mul_lt_mul_of_pos_left hPi_hi hlam,
    mul_pos hlam hGauche, mul_lt_mul_of_pos_left hGem hlam⟩
  calc hbar ^ 2 * (lam * eSigma) = lam * (hbar ^ 2 * eSigma) := by ring
    _ < lam * ePi := mul_lt_mul_of_pos_left hPi_lo hlam

/-- **The σ-bond scale is not fixed.** If one tuple of bond scales meets the
package's hypotheses, then so does its double, whose `eSigma` is different, so
`organic_confinement_and_toolbox_package` holds for both tuples. -/
theorem organic_bond_scale_not_fixed
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (hbar eSigma ePi wGem wGauche : R)
    (hSig : 0 < eSigma) (hPi_lo : hbar ^ 2 * eSigma < ePi) (hPi_hi : ePi < eSigma)
    (hGauche : 0 < wGauche) (hGem : wGauche < wGem) :
    2 * eSigma ≠ eSigma ∧
      (0 < 2 * eSigma ∧ hbar ^ 2 * (2 * eSigma) < 2 * ePi ∧ 2 * ePi < 2 * eSigma ∧
        0 < 2 * wGauche ∧ 2 * wGauche < 2 * wGem) :=
  ⟨by intro h; linarith,
    organic_bond_scale_hyps_rescale _ _ _ _ _ 2 two_pos hSig hPi_lo hPi_hi hGauche hGem⟩

end QOU.Molecular.OrganicConfinementAndToolbox
