/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation

/-!
# `QOU.Nuclear.FccGamowTellerSelection` — Discrete `Λ_FCC` Beta Selection Rules,
# Parity Orthogonality, `K_3` Mirror-Doublet (`³H → ³He`) `|M_F|² = 1, |M_{GT}|² = 3`,
# Mayer–Jensen Open-Subshell Factors, and `§3b-cond` Composite Half-Life Classes

Pure combinatorial, finite spin–isospin Slater-determinant, and `[CommRing R]` /
ordered-commutative-ring formalization (`0 ℝ/ℂ`, `0 [Field]`, `0 field_simp`, `0 sorry`,
`0` custom axioms, `0` global instances):

1. **§1 — Exact `Λ_FCC` Magic Closures (`[2, 8, 20, 28, 50, 82, 126, 184]`) & `BetaSelectionSector`:**
   - Derives `fccBeltMagicClosure_table` (`[2, 8, 20, 28, 50, 82, 126, 184]`) from the Borromean
     `|S₃| = 6` belt-folding threshold `N(N + 1) > 6` with zero hardcoded magic numbers.
   - Formalizes `BetaSelectionSector` (`superallowed00 | mirrorHalf | allowedGT |
     firstForbiddenUnique | firstForbiddenNonUnique`) and `BetaSelectionGrade`, proving universal
     mirror classification and exact sector assignment across all six `Table 3.4a` benchmarks
     (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`) plus superallowed `0⁺ → 0⁺` decays.

2. **§2 — Constructive Parity Orthogonality (`fermiGT_parity_orthogonality`):**
   - Proves over every `2`-torsion-free `[CommRing R]` and every finite carrier `X` equipped with
     a spatial parity involution `P : Equiv.Perm X` that opposite-parity nuclear states
     (`Δπ = -1`) have exact zero Fermi and Gamow–Teller matrix elements
     (`M_F = 0 ∧ M_{GT} = 0`), forcing parity-flip transitions (`Δn_osc = 1`: `⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`)
     into first-forbidden sectors.

3. **§3 — Constructive `K_3` Mirror Doublet (`³H(nnp) → ³He(ppn)`) & Mayer–Jensen `S_MJ`:**
   - Constructs the exact Pauli-antisymmetric three-nucleon `0s³` Slater-determinant quartet on
     `(Fin 2 × Fin 2)³` (`64` basis states over `ℤ`), proving `|M_F|² = 1`, `|M_{GT}|² = 3`, and
     cleared `B_eff = 1 + 3 g_A^{(0)}(q)²` (`mirrorHalf_su4_casimir_three`) over every `[CommRing R]`.
   - Formalizes the Mayer–Jensen open-subshell single-particle degeneracy product
     `mayerJensenDegProd(2 j_n, 2 j_p) = (2 j_n + 1)(2 j_p + 1)` and pair factor
     `S_MJ(j_n, j_p) = 1 / ((2 j_n + 1)(2 j_p + 1))` (`1/96` on `¹³⁷Cs`, `1/12` on `⁹⁰Sr`,
     `1/48` on `⁶⁰Co`, `1/100` on `²¹⁰Bi`).

4. **§4 — `§3b-cond` Hypothesis Classes (`0` Global Instances + Constructive `trivialModel`s):**
   - `BetaTransferMatrixPerQuarkScaleClass`: formalizes over any strict linearly ordered
     `[CommRing K]` the conditional step scale hypothesis `3 c = ħ_q m_e` behind the six
     `Table 3.4a` monotone transfer-matrix skein shift rows.
   - `FccGamowTellerSelectionClass`: formalizes over any strict linearly ordered `[CommRing K]`
     the conditional cleared-denominator composite `β`-decay half-life bridge coupled to the
     division-free Bring–Schwinger electroweak VEV fixed-point cubic (`Behrens–Bühring 1982`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccGamowTellerSelection

open QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
  (localTetrahedralClosure beltMagicClosure)

/-- Balanced quantum two `[2]_q = q + q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qTwoUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) + ↑q⁻¹

/-- Balanced quantum three `[3]_q = q² + 1 + q⁻²` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qThreeUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2

/-- Unimodular skein difference `h_A = q - q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def hSkeinUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) - ↑q⁻¹

/-- Cleared Cabibbo Cayley denominator `[2]_q² + 4 h_A²` over `[CommRing R]`. -/
def cabibboCayleyDen {R : Type*} [CommRing R] (q2 hA : R) : R :=
  q2 ^ 2 + 4 * hA ^ 2

/-- Exact division-free identity `[2]_q² + 4 h_A² = 5 h_A² + 4` over `[CommRing R]`. -/
theorem cabibboCayleyDen_eq_five_hSkein_sq_add_four {R : Type*} [CommRing R] (q : Rˣ) :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) = 5 * (hSkeinUnit q) ^ 2 + 4 := by
  unfold cabibboCayleyDen qTwoUnit hSkeinUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  linear_combination 4 * hq

/-! ## §1. Exact `Λ_FCC` Belt Closures & Discrete `BetaSelectionSector` Classification -/

/-- **Exact `Λ_FCC` Equatorial-Belt Magic-Closure Table (`[2, 8, 20, 28, 50, 82, 126, 184]`):**
Derived purely from `N(N + 1) > |S₃| = 3! = 6` (`borromeanBeltActive`) via `beltMagicClosure`,
with zero hardcoded magic numbers. -/
theorem fccBeltMagicClosure_table :
    ([0, 1, 2, 3, 4, 5, 6, 7].map beltMagicClosure) = [2, 8, 20, 28, 50, 82, 126, 184] := by
  decide

/-- Even-sum face-centered cubic lattice predicate `x + y + z ≡ 0 (mod 2)`. -/
def InFccLattice (pt : ℤ × ℤ × ℤ) : Prop :=
  (pt.1 + pt.2.1 + pt.2.2) % 2 = 0

/-- Shell parity `(-1)^n ∈ {1, -1}` of major oscillator shell `n`. -/
def fccShellParity (n : ℕ) : ℤ :=
  if n % 2 = 0 then 1 else -1

/-- Major `Λ_FCC` tetrahedral oscillator shell index `n_osc(k)` (`[2, 8, 20, 40, 70, 112, 168]`). -/
def oscillatorShellOf (k : ℕ) : ℕ :=
  if k ≤ localTetrahedralClosure 0 then 0
  else if k ≤ localTetrahedralClosure 1 then 1
  else if k ≤ localTetrahedralClosure 2 then 2
  else if k ≤ localTetrahedralClosure 3 then 3
  else if k ≤ localTetrahedralClosure 4 then 4
  else if k ≤ localTetrahedralClosure 5 then 5
  else if k ≤ localTetrahedralClosure 6 then 6
  else 7

/-- Equatorial-belt / Mayer–Jensen magic shell index `K_belt(k)` (`[2, 8, 20, 28, 50, 82, 126, 184]`). -/
def beltShellOf (k : ℕ) : ℕ :=
  if k ≤ beltMagicClosure 0 then 0
  else if k ≤ beltMagicClosure 1 then 1
  else if k ≤ beltMagicClosure 2 then 2
  else if k ≤ beltMagicClosure 3 then 3
  else if k ≤ beltMagicClosure 4 then 4
  else if k ≤ beltMagicClosure 5 then 5
  else if k ≤ beltMagicClosure 6 then 6
  else if k ≤ beltMagicClosure 7 then 7
  else 8

/-- Symmetric absolute difference `|a - b| = (a - b) + (b - a)` on `ℕ`. -/
def natDist (a b : ℕ) : ℕ :=
  (a - b) + (b - a)

/-- Oscillator shell jump `Δn_osc = |n_osc(N) - n_osc(Z + 1)|` for `β⁻` decay `(Z, N) → (Z + 1, N - 1)`. -/
def deltaNOsc (Z N : ℕ) : ℕ :=
  natDist (oscillatorShellOf N) (oscillatorShellOf (Z + 1))

/-- Equatorial-belt shell jump `Δbelt = |K_belt(N) - K_belt(Z + 1)|` for `β⁻` decay. -/
def deltaBelt (Z N : ℕ) : ℕ :=
  natDist (beltShellOf N) (beltShellOf (Z + 1))

/-- Discrete `Λ_FCC` shell-jump grade classified by `(Δn_osc, Δbelt)` and mirror symmetry. -/
inductive BetaSelectionGrade : Type
  | superallowedMirror : BetaSelectionGrade
  | allowedIntraShell : BetaSelectionGrade
  | spinOrbitBeltCrossed : BetaSelectionGrade
  | firstForbiddenParityFlip : BetaSelectionGrade
  | higherForbidden : BetaSelectionGrade
  deriving DecidableEq, Repr

/-- Spin–parity beta-decay selection sector combining `Λ_FCC` oscillator jump `Δn_osc` with
doubled nuclear total angular momenta `(2 J_i, 2 J_f)`. -/
inductive BetaSelectionSector : Type
  | superallowed00 : BetaSelectionSector
  | mirrorHalf : BetaSelectionSector
  | allowedGT : BetaSelectionSector
  | firstForbiddenUnique : BetaSelectionSector
  | firstForbiddenNonUnique : BetaSelectionSector
  deriving DecidableEq, Repr

/-- Classifies a `β⁻` transition `(Z, N) → (Z + 1, N - 1)` by its `Λ_FCC` shell and belt jumps.
The only inputs are the counts `(Z, N)`, with shells filled in order, so the grade describes the
transition of the last neutron to the first open proton shell. A decay that fills a higher proton
shell, or converts a neutron from a lower shell, is outside its scope. -/
def classifyBetaTransition (Z N : ℕ) : BetaSelectionGrade :=
  let dn := deltaNOsc Z N
  let db := deltaBelt Z N
  if dn = 0 then
    if db = 0 then
      if N = Z + 1 then BetaSelectionGrade.superallowedMirror
      else BetaSelectionGrade.allowedIntraShell
    else BetaSelectionGrade.spinOrbitBeltCrossed
  else if dn = 1 then
    BetaSelectionGrade.firstForbiddenParityFlip
  else
    BetaSelectionGrade.higherForbidden

/-- Assigns the physical `BetaSelectionSector` from `(Z, N)` and doubled spins `(twoJi, twoJf)`:
- `Δn_osc = 0` (`Δπ = +1`): `0⁺ → 0⁺` is `superallowed00`, `T = 1/2` mirror `1/2⁺ → 1/2⁺` is
  `mirrorHalf`, and remaining `Δπ = +1` Gamow–Teller channels are `allowedGT`;
- `Δn_osc ≥ 1` (`Δn_osc = 1` gives `Δπ = -1`): `|2 J_i - 2 J_f| = 4` (`|ΔJ| = 2`, `1u`) is
  `firstForbiddenUnique`, and `|ΔJ| ∈ {0, 1}` is `firstForbiddenNonUnique`. -/
def classifyBetaSector (Z N twoJi twoJf : ℕ) : BetaSelectionSector :=
  if deltaNOsc Z N = 0 then
    if twoJi = 0 ∧ twoJf = 0 then BetaSelectionSector.superallowed00
    else if N = Z + 1 ∧ twoJi = 1 ∧ twoJf = 1 then BetaSelectionSector.mirrorHalf
    else BetaSelectionSector.allowedGT
  else
    if natDist twoJi twoJf = 4 then BetaSelectionSector.firstForbiddenUnique
    else BetaSelectionSector.firstForbiddenNonUnique

/-- Zero oscillator jump preserves `fccShellParity`, while unit jump `|n₁ - n₂| = 1` flips parity. -/
theorem fccShellParity_selection_rule (n₁ n₂ : ℕ) :
    (natDist n₁ n₂ = 0 → fccShellParity n₁ = fccShellParity n₂) ∧
      (natDist n₁ n₂ = 1 → fccShellParity n₁ = -fccShellParity n₂) := by
  refine ⟨?_, ?_⟩
  · intro h0
    unfold natDist at h0
    have heq : n₁ = n₂ := by omega
    rw [heq]
  · intro h1
    unfold natDist at h1
    unfold fccShellParity
    split_ifs with h_e1 h_e2 h_e2'
    · exfalso; omega
    · omega
    · omega
    · exfalso; omega

/-- Every `T = 1/2` mirror `β⁻` transition `(Z, Z + 1) → (Z + 1, Z)` with `1/2 → 1/2` has
`Δn_osc = 0`, `Δbelt = 0`, grade `superallowedMirror`, and sector `mirrorHalf`. -/
theorem mirror_doublet_is_superallowed (Z : ℕ) :
    deltaNOsc Z (Z + 1) = 0 ∧
      deltaBelt Z (Z + 1) = 0 ∧
      classifyBetaTransition Z (Z + 1) = BetaSelectionGrade.superallowedMirror ∧
      classifyBetaSector Z (Z + 1) 1 1 = BetaSelectionSector.mirrorHalf := by
  unfold classifyBetaTransition classifyBetaSector deltaNOsc deltaBelt natDist
  simp

/-- **Exact `Λ_FCC` Grade & `BetaSelectionSector` Classification of Superallowed `0⁺ → 0⁺` and
All Six `Table 3.4a` Benchmarks (`³H, ¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi`):**
- Isobaric analogue `0⁺ → 0⁺` (`¹⁴C → ¹⁴N*(0⁺)` / `¹⁴O → ¹⁴N*`) is `superallowed00`;
- `³H (1, 2, 1/2⁺ → 1/2⁺)` is `mirrorHalf` (`Δn_osc = 0, Δbelt = 0`);
- `¹⁴C (6, 8, 0⁺ → 1⁺)` and `⁶⁰Co (27, 33, 5⁺ → 4⁺)` are `allowedGT` (`Δn_osc = 0`, with
  `⁶⁰Co` crossing the `Z' = 28` equatorial belt `Δbelt = 1`);
- `⁹⁰Sr (38, 52, 0⁺ → 2⁻)` and `¹³⁷Cs (55, 82, 7/2⁺ → 11/2⁻)` are `firstForbiddenUnique`
  (`Δn_osc = 1`, `|ΔJ| = 2`);
- `²¹⁰Bi (83, 127, 1⁻ → 0⁺)` is `firstForbiddenNonUnique` (`Δn_osc = 1`, `|ΔJ| = 1`). -/
theorem table34a_benchmarks_selection_grades :
    classifyBetaSector 6 8 0 0 = BetaSelectionSector.superallowed00 ∧
      classifyBetaSector 1 2 1 1 = BetaSelectionSector.mirrorHalf ∧
      classifyBetaSector 6 8 0 2 = BetaSelectionSector.allowedGT ∧
      classifyBetaSector 27 33 10 8 = BetaSelectionSector.allowedGT ∧
      classifyBetaSector 38 52 0 4 = BetaSelectionSector.firstForbiddenUnique ∧
      classifyBetaSector 55 82 7 11 = BetaSelectionSector.firstForbiddenUnique ∧
      classifyBetaSector 83 127 2 0 = BetaSelectionSector.firstForbiddenNonUnique ∧
      classifyBetaTransition 1 2 = BetaSelectionGrade.superallowedMirror ∧
      classifyBetaTransition 6 8 = BetaSelectionGrade.allowedIntraShell ∧
      classifyBetaTransition 27 33 = BetaSelectionGrade.spinOrbitBeltCrossed ∧
      classifyBetaTransition 38 52 = BetaSelectionGrade.firstForbiddenParityFlip ∧
      classifyBetaTransition 55 82 = BetaSelectionGrade.firstForbiddenParityFlip ∧
      classifyBetaTransition 83 127 = BetaSelectionGrade.firstForbiddenParityFlip ∧
      fccShellParity (oscillatorShellOf 52) = -fccShellParity (oscillatorShellOf 39) ∧
      fccShellParity (oscillatorShellOf 82) = -fccShellParity (oscillatorShellOf 56) ∧
      fccShellParity (oscillatorShellOf 127) = -fccShellParity (oscillatorShellOf 84) := by
  decide

/-! ## §2. Constructive Parity Orthogonality (`Δπ = -1 ⟹ M_F = 0 ∧ M_{GT} = 0`) -/

/-- **Exact Fermi & Gamow–Teller Parity Orthogonality (`fermiGT_parity_orthogonality`):**
Over any `2`-torsion-free `[CommRing R]` and finite configuration space `X` equipped with a spatial
parity bijection `P : Equiv.Perm X`, if `ψ_i` has spatial parity `π_i` (`π_i² = 1`), `ψ_f` has
opposite parity `-π_i` (`Δπ = -1`), and `O_F, O_GT : (X → R) → (X → R)` preserve spatial parity
(`O ψ_i (P x) = π_i · O ψ_i x`, satisfied by spin–isospin operators `τ_+` and `σ τ_+`), then both
transition matrix elements vanish identically:
`∑ x, ψ_f x * O_F ψ_i x = 0 ∧ ∑ x, ψ_f x * O_GT ψ_i x = 0`. -/
theorem fermiGT_parity_orthogonality
    {R : Type*} [CommRing R] (h2 : ∀ z : R, 2 * z = 0 → z = 0)
    {X : Type*} [Fintype X] (P : Equiv.Perm X)
    (ψ_i ψ_f : X → R) (π_i : R) (hπ_sq : π_i ^ 2 = 1)
    (hψ_f : ∀ x : X, ψ_f (P x) = -π_i * ψ_f x)
    (O_F O_GT : (X → R) → (X → R))
    (hOF : ∀ x : X, O_F ψ_i (P x) = π_i * O_F ψ_i x)
    (hOGT : ∀ x : X, O_GT ψ_i (P x) = π_i * O_GT ψ_i x) :
    (∑ x : X, ψ_f x * O_F ψ_i x = 0) ∧
      (∑ x : X, ψ_f x * O_GT ψ_i x = 0) := by
  have hvanish :
      ∀ (O : (X → R) → (X → R)),
        (∀ x : X, O ψ_i (P x) = π_i * O ψ_i x) →
        ∑ x : X, ψ_f x * O ψ_i x = 0 := by
    intro O hO
    set S : R := ∑ x : X, ψ_f x * O ψ_i x
    have hswap : S = -S := by
      calc
        S = ∑ x : X, ψ_f (P x) * O ψ_i (P x) :=
          (Equiv.sum_comp P (fun x => ψ_f x * O ψ_i x)).symm
        _ = ∑ x : X, -(π_i ^ 2 * (ψ_f x * O ψ_i x)) := by
          refine Finset.sum_congr rfl fun x _ => ?_
          rw [hψ_f x, hO x]
          ring
        _ = ∑ x : X, -(ψ_f x * O ψ_i x) := by
          refine Finset.sum_congr rfl fun x _ => ?_
          rw [hπ_sq, one_mul]
        _ = -S := by rw [Finset.sum_neg_distrib]
    have htwo : 2 * S = 0 := by linear_combination hswap
    exact h2 S htwo
  exact ⟨hvanish O_F hOF, hvanish O_GT hOGT⟩

/-! ## §3. Constructive `K_3` Mirror Doublet (`³H → ³He`) & Mayer–Jensen `S_MJ` Factor -/

/-- Single-nucleon spin–isospin state `(spin, isospin) ∈ Fin 2 × Fin 2`
(`spin`: `0 = ↑, 1 = ↓`; `isospin`: `0 = p, 1 = n`). -/
abbrev Nuc := Fin 2 × Fin 2

/-- Three-nucleon `K_3` `0s³` spin–isospin configuration (`64` basis states). -/
abbrev Nuc3 := Nuc × Nuc × Nuc

/-- Linear index `0..3` of a single-nucleon state (`0 = p↑, 1 = p↓, 2 = n↑, 3 = n↓`). -/
def nucIdx (a : Nuc) : ℕ :=
  2 * a.2.val + a.1.val

/-- Signed Levi-Civita antisymmetrizer on three indices in `ℕ` (`0` if any two indices coincide). -/
def leviCivita3 (i j k : ℕ) : ℤ :=
  if i = j ∨ j = k ∨ i = k then 0
  else
    let inv12 : ℤ := if i < j then 1 else -1
    let inv23 : ℤ := if j < k then 1 else -1
    let inv13 : ℤ := if i < k then 1 else -1
    inv12 * inv23 * inv13

/-- Slater determinant `|a ∧ b ∧ c⟩` of three distinct single-nucleon states `(i < j < k)` on `Nuc3`. -/
def slater3 (i j k : ℕ) (x : Nuc3) : ℤ :=
  let a := nucIdx x.1
  let b := nucIdx x.2.1
  let c := nucIdx x.2.2
  if (a == i || b == i || c == i) &&
     (a == j || b == j || c == j) &&
     (a == k || b == k || c == k) then
    leviCivita3 a b c
  else 0

/-- Spin-up triton `|³H↑⟩ = |p↑ ∧ n↑ ∧ n↓⟩` (`i = 0, j = 2, k = 3`: `nn` spin-singlet + `p↑`). -/
def tritonUp : Nuc3 → ℤ := slater3 0 2 3

/-- Spin-down triton `|³H↓⟩ = |p↓ ∧ n↑ ∧ n↓⟩` (`i = 1, j = 2, k = 3`: `nn` spin-singlet + `p↓`). -/
def tritonDown : Nuc3 → ℤ := slater3 1 2 3

/-- Total Fermi isospin-raising operator `τ_+ = ∑_{a=1}^3 τ_+^{(a)}` (`n ↦ p` preserving spin). -/
def fermiPlus (ψ : Nuc3 → ℤ) (x : Nuc3) : ℤ :=
  (if x.1.2 = 0 then ψ ((x.1.1, 1), x.2) else 0) +
  (if x.2.1.2 = 0 then ψ (x.1, (x.2.1.1, 1), x.2.2) else 0) +
  (if x.2.2.2 = 0 then ψ (x.1, x.2.1, (x.2.2.1, 1)) else 0)

/-- Spin-up helion `|³He↑⟩ = τ_+ |³H↑⟩ = -|p↑ ∧ p↓ ∧ n↑⟩` (`pp` spin-singlet + `n↑`). -/
def helionUp : Nuc3 → ℤ := fermiPlus tritonUp

/-- Spin-down helion `|³He↓⟩ = τ_+ |³H↓⟩ = |p↑ ∧ p↓ ∧ n↓⟩` (`pp` spin-singlet + `n↓`). -/
def helionDown : Nuc3 → ℤ := fermiPlus tritonDown

/-- Total spin-raising operator `S_+ = ∑_{a=1}^3 σ_+^{(a)}` (`↓ ↦ ↑` preserving isospin). -/
def totalSpinRaise (ψ : Nuc3 → ℤ) (x : Nuc3) : ℤ :=
  (if x.1.1 = 0 then ψ ((1, x.1.2), x.2) else 0) +
  (if x.2.1.1 = 0 then ψ (x.1, (1, x.2.1.2), x.2.2) else 0) +
  (if x.2.2.1 = 0 then ψ (x.1, x.2.1, (1, x.2.2.2)) else 0)

/-- Gamow–Teller longitudinal operator `O_z = ∑_{a=1}^3 σ_z^{(a)} τ_+^{(a)}`. -/
def gtLongitudinal (ψ : Nuc3 → ℤ) (x : Nuc3) : ℤ :=
  let sz (s : Fin 2) : ℤ := if s = 0 then 1 else -1
  (if x.1.2 = 0 then sz x.1.1 * ψ ((x.1.1, 1), x.2) else 0) +
  (if x.2.1.2 = 0 then sz x.2.1.1 * ψ (x.1, (x.2.1.1, 1), x.2.2) else 0) +
  (if x.2.2.2 = 0 then sz x.2.2.1 * ψ (x.1, x.2.1, (x.2.2.1, 1)) else 0)

/-- Gamow–Teller spin-raising operator `O_+ = ∑_{a=1}^3 σ_+^{(a)} τ_+^{(a)}` (`n↓ ↦ p↑`). -/
def gtRaise (ψ : Nuc3 → ℤ) (x : Nuc3) : ℤ :=
  (if x.1 = (0, 0) then ψ ((1, 1), x.2) else 0) +
  (if x.2.1 = (0, 0) then ψ (x.1, (1, 1), x.2.2) else 0) +
  (if x.2.2 = (0, 0) then ψ (x.1, x.2.1, (1, 1)) else 0)

/-- Gamow–Teller spin-lowering operator `O_- = ∑_{a=1}^3 σ_-^{(a)} τ_+^{(a)}` (`n↑ ↦ p↓`). -/
def gtLower (ψ : Nuc3 → ℤ) (x : Nuc3) : ℤ :=
  (if x.1 = (1, 0) then ψ ((0, 1), x.2) else 0) +
  (if x.2.1 = (1, 0) then ψ (x.1, (0, 1), x.2.2) else 0) +
  (if x.2.2 = (1, 0) then ψ (x.1, x.2.1, (0, 1)) else 0)

/-- Exact inner product `⟨φ | ψ⟩` on `Nuc3 → ℤ`. -/
def innerNuc3 (φ ψ : Nuc3 → ℤ) : ℤ :=
  ∑ x : Nuc3, φ x * ψ x

/-- **Pauli Antisymmetry, `S = 1/2`, `T = 1/2`, and Normalisation of `|³H⟩` and `|³He⟩` on `K_3`:**
1. Both `tritonUp` and `helionUp` are totally antisymmetric under `(1 ↔ 2)` and `(2 ↔ 3)`;
2. Both are annihilated by `totalSpinRaise` (`S = 1/2, S_z = +1/2`), and `helionUp` is annihilated
   by `fermiPlus` (`T = 1/2, T_3 = +1/2`);
3. All four quartet states have squared norm `6` and are mutually orthogonal. -/
theorem k3_mirror_doublet_pauli_and_norms :
    (∀ a b c : Nuc, tritonUp (b, a, c) = -tritonUp (a, b, c) ∧
      tritonUp (a, c, b) = -tritonUp (a, b, c) ∧
      helionUp (b, a, c) = -helionUp (a, b, c) ∧
      helionUp (a, c, b) = -helionUp (a, b, c)) ∧
    (∀ x : Nuc3, totalSpinRaise tritonUp x = 0 ∧
      totalSpinRaise helionUp x = 0 ∧
      fermiPlus helionUp x = 0) ∧
    innerNuc3 tritonUp tritonUp = 6 ∧
    innerNuc3 tritonDown tritonDown = 6 ∧
    innerNuc3 helionUp helionUp = 6 ∧
    innerNuc3 helionDown helionDown = 6 ∧
    innerNuc3 helionUp helionDown = 0 := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro a b c; revert a b c; decide
  · intro x; revert x; decide

/-- Unnormalised squared Fermi transition strength summed over final `³He` spin states `m_f ∈ {↑, ↓}`
from initial `|³H↑⟩`: `⟨³He↑|τ_+|³H↑⟩² + ⟨³He↓|τ_+|³H↑⟩²`. -/
def tritonFermiStrengthNum : ℤ :=
  (innerNuc3 helionUp (fermiPlus tritonUp)) ^ 2 +
    (innerNuc3 helionDown (fermiPlus tritonUp)) ^ 2

/-- Unnormalised squared Gamow–Teller Cartesian strength `|M_x|² + |M_y|² + |M_z|² =
|M_z|² + 2|M_+|² + 2|M_-|²` summed over final `³He` spin states `m_f ∈ {↑, ↓}` from `|³H↑⟩`. -/
def tritonGamowTellerStrengthNum : ℤ :=
  (innerNuc3 helionUp (gtLongitudinal tritonUp)) ^ 2 +
    (innerNuc3 helionDown (gtLongitudinal tritonUp)) ^ 2 +
    2 * (innerNuc3 helionUp (gtRaise tritonUp)) ^ 2 +
    2 * (innerNuc3 helionDown (gtRaise tritonUp)) ^ 2 +
    2 * (innerNuc3 helionUp (gtLower tritonUp)) ^ 2 +
    2 * (innerNuc3 helionDown (gtLower tritonUp)) ^ 2

/-- Normalisation denominator `⟨³He↑|³He↑⟩ · ⟨³H↑|³H↑⟩ = 6 × 6 = 36`. -/
def tritonNormSqProd : ℤ :=
  innerNuc3 helionUp helionUp * innerNuc3 tritonUp tritonUp

/-- **Exact Integer `|M_F|² = 1` and `|M_{GT}|² = 3` for `³H(nnp) → ³He(ppn)` on `K_3`:**
`tritonFermiStrengthNum = 1 * tritonNormSqProd` (`36 = 36`) and
`tritonGamowTellerStrengthNum = 3 * tritonNormSqProd` (`108 = 3 × 36`). -/
theorem triton_helion_fermi_eq_one_and_gt_eq_three_int :
    tritonNormSqProd = 36 ∧
      tritonFermiStrengthNum = 1 * tritonNormSqProd ∧
      tritonGamowTellerStrengthNum = 3 * tritonNormSqProd := by
  decide

/-- **Constructive `SU(4)` Mirror-Doublet Theorem (`mirrorHalf_su4_casimir_three`):**
Over every `[CommRing R]` (`gA : R`, `q : Rˣ`),
1. `(tritonFermiStrengthNum : R) = 1 * (tritonNormSqProd : R)` (`|M_F|² = 1` cleared),
2. `(tritonGamowTellerStrengthNum : R) = 3 * (tritonNormSqProd : R)` (`|M_{GT}|² = 3` cleared),
3. `(tritonFermiStrengthNum : R) + gA² · (tritonGamowTellerStrengthNum : R) =
   (tritonNormSqProd : R) · (1 + 3 gA²)`,
4. Cleared `(2,1)` reflection-depleted axial identity (`3 [2]_q^2 g_A^{(0)}(q) = 5 [3]_q`):
   `9 [2]_q^4 · tritonFermiStrengthNum + 25 [3]_q^2 · tritonGamowTellerStrengthNum =
   tritonNormSqProd · (9 [2]_q^4 + 75 [3]_q^2)`,
and over `ℚ`, `(tritonFermiStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 1` and
`(tritonGamowTellerStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 3`. -/
theorem mirrorHalf_su4_casimir_three
    {R : Type*} [CommRing R] (gA : R) (q : Rˣ) :
    ((tritonFermiStrengthNum : R) = 1 * (tritonNormSqProd : R)) ∧
    ((tritonGamowTellerStrengthNum : R) = 3 * (tritonNormSqProd : R)) ∧
    ((tritonFermiStrengthNum : R) + gA ^ 2 * (tritonGamowTellerStrengthNum : R) =
      (tritonNormSqProd : R) * (1 + 3 * gA ^ 2)) ∧
    (9 * (qTwoUnit q) ^ 4 * (tritonFermiStrengthNum : R) +
        25 * (qThreeUnit q) ^ 2 * (tritonGamowTellerStrengthNum : R) =
      (tritonNormSqProd : R) *
        (9 * (qTwoUnit q) ^ 4 + 75 * (qThreeUnit q) ^ 2)) ∧
    ((tritonFermiStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 1) ∧
    ((tritonGamowTellerStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 3) := by
  obtain ⟨hn, hf, hgt⟩ := triton_helion_fermi_eq_one_and_gt_eq_three_int
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hf, hn]; push_cast; ring
  · rw [hgt, hn]; push_cast; ring
  · rw [hf, hgt, hn]; push_cast; ring
  · rw [hf, hgt, hn]; push_cast; ring
  · rw [hf, hn]; norm_num
  · rw [hgt, hn]; norm_num

/-- **Mayer–Jensen Open-Subshell Single-Particle Degeneracy Product `(2 j_n + 1)(2 j_p + 1)`:**
For doubled single-particle total angular momenta `twoJn = 2 j_n` and `twoJp = 2 j_p`,
`mayerJensenDegProd twoJn twoJp = (twoJn + 1) * (twoJp + 1)`. -/
def mayerJensenDegProd (twoJn twoJp : ℕ) : ℕ :=
  (twoJn + 1) * (twoJp + 1)

/-- Rational Mayer–Jensen single-particle pair factor `S_MJ(j_n, j_p) = 1 / ((2 j_n + 1)(2 j_p + 1))`. -/
def mayerJensenPairFactorQ (twoJn twoJp : ℕ) : ℚ :=
  1 / ((mayerJensenDegProd twoJn twoJp : ℕ) : ℚ)

/-- **Positivity, Unit Ceiling, and Exact Benchmark Evaluations of Mayer–Jensen Pair Factors:**
1. Over any strict linearly ordered `[CommRing K]`, any element `sMJ : K` clearing the degeneracy
   product `((2 j_n + 1)(2 j_p + 1) : K) * sMJ = 1` satisfies `0 < sMJ ∧ sMJ ≤ 1`;
2. Over `ℚ`:
   - `¹³⁷Cs (1h_{11/2} → 1g_{7/2})`: `S_MJ(11/2, 7/2) = 1 / 96`,
   - `⁹⁰Sr (2d_{5/2} → 2p_{1/2})`: `S_MJ(5/2, 1/2) = 1 / 12`,
   - `⁶⁰Co (1f_{5/2} → 1f_{7/2})`: `S_MJ(5/2, 7/2) = 1 / 48`,
   - `²¹⁰Bi (2g_{9/2} → 1h_{9/2})`: `S_MJ(9/2, 9/2) = 1 / 100`. -/
theorem mayerJensenPairFactor_bounds_and_benchmarks :
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
      (twoJn twoJp : ℕ) (sMJ : K),
      ((mayerJensenDegProd twoJn twoJp : ℕ) : K) * sMJ = 1 →
      0 < sMJ ∧ sMJ ≤ 1) ∧
    mayerJensenPairFactorQ 11 7 = 1 / 96 ∧
    mayerJensenPairFactorQ 5 1 = 1 / 12 ∧
    mayerJensenPairFactorQ 5 7 = 1 / 48 ∧
    mayerJensenPairFactorQ 9 9 = 1 / 100 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro K _ _ _ twoJn twoJp sMJ hs
    have hd_nat : 1 ≤ mayerJensenDegProd twoJn twoJp := by
      unfold mayerJensenDegProd
      exact Nat.mul_le_mul (Nat.le_add_left 1 twoJn) (Nat.le_add_left 1 twoJp)
    have hd_ge_one : (1 : K) ≤ ((mayerJensenDegProd twoJn twoJp : ℕ) : K) := by
      exact_mod_cast hd_nat
    have hd_pos : (0 : K) < ((mayerJensenDegProd twoJn twoJp : ℕ) : K) :=
      lt_of_lt_of_le zero_lt_one hd_ge_one
    have hs_pos : 0 < sMJ := by
      by_contra hle
      push_neg at hle
      have hnp : ((mayerJensenDegProd twoJn twoJp : ℕ) : K) * sMJ ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hd_pos.le hle
      linarith [hs]
    have hsub : 0 ≤ (((mayerJensenDegProd twoJn twoJp : ℕ) : K) - 1) * sMJ :=
      mul_nonneg (sub_nonneg.mpr hd_ge_one) hs_pos.le
    have hexp :
        (((mayerJensenDegProd twoJn twoJp : ℕ) : K) - 1) * sMJ =
          ((mayerJensenDegProd twoJn twoJp : ℕ) : K) * sMJ - sMJ := by
      ring
    have hs_le_one : sMJ ≤ 1 := by linarith [hs, hsub, hexp]
    exact ⟨hs_pos, hs_le_one⟩
  · unfold mayerJensenPairFactorQ mayerJensenDegProd; norm_num
  · unfold mayerJensenPairFactorQ mayerJensenDegProd; norm_num
  · unfold mayerJensenPairFactorQ mayerJensenDegProd; norm_num
  · unfold mayerJensenPairFactorQ mayerJensenDegProd; norm_num

/-- **Master Package (`fcc_gamow_teller_selection_package`):**
Bundles the four unconditional discrete `Λ_FCC` beta-selection, parity-orthogonality, `K_3`
Slater-determinant (`|M_F|² = 1, |M_{GT}|² = 3`), and Mayer–Jensen open-subshell results for
1-to-1 narrative equivalence with `prop:fcc-gamow-teller-selection`. -/
theorem fcc_gamow_teller_selection_package :
    (([0, 1, 2, 3, 4, 5, 6, 7].map beltMagicClosure) = [2, 8, 20, 28, 50, 82, 126, 184] ∧
      (∀ n₁ n₂ : ℕ,
        (natDist n₁ n₂ = 0 → fccShellParity n₁ = fccShellParity n₂) ∧
          (natDist n₁ n₂ = 1 → fccShellParity n₁ = -fccShellParity n₂)) ∧
      (∀ Z : ℕ,
        deltaNOsc Z (Z + 1) = 0 ∧
          deltaBelt Z (Z + 1) = 0 ∧
          classifyBetaTransition Z (Z + 1) = BetaSelectionGrade.superallowedMirror ∧
          classifyBetaSector Z (Z + 1) 1 1 = BetaSelectionSector.mirrorHalf) ∧
      (classifyBetaSector 6 8 0 0 = BetaSelectionSector.superallowed00 ∧
        classifyBetaSector 1 2 1 1 = BetaSelectionSector.mirrorHalf ∧
        classifyBetaSector 6 8 0 2 = BetaSelectionSector.allowedGT ∧
        classifyBetaSector 27 33 10 8 = BetaSelectionSector.allowedGT ∧
        classifyBetaSector 38 52 0 4 = BetaSelectionSector.firstForbiddenUnique ∧
        classifyBetaSector 55 82 7 11 = BetaSelectionSector.firstForbiddenUnique ∧
        classifyBetaSector 83 127 2 0 = BetaSelectionSector.firstForbiddenNonUnique ∧
        classifyBetaTransition 1 2 = BetaSelectionGrade.superallowedMirror ∧
        classifyBetaTransition 6 8 = BetaSelectionGrade.allowedIntraShell ∧
        classifyBetaTransition 27 33 = BetaSelectionGrade.spinOrbitBeltCrossed ∧
        classifyBetaTransition 38 52 = BetaSelectionGrade.firstForbiddenParityFlip ∧
        classifyBetaTransition 55 82 = BetaSelectionGrade.firstForbiddenParityFlip ∧
        classifyBetaTransition 83 127 = BetaSelectionGrade.firstForbiddenParityFlip ∧
        fccShellParity (oscillatorShellOf 52) = -fccShellParity (oscillatorShellOf 39) ∧
        fccShellParity (oscillatorShellOf 82) = -fccShellParity (oscillatorShellOf 56) ∧
        fccShellParity (oscillatorShellOf 127) = -fccShellParity (oscillatorShellOf 84))) ∧
    (∀ {R : Type*} [CommRing R] (_ : ∀ z : R, 2 * z = 0 → z = 0)
      {X : Type*} [Fintype X] (P : Equiv.Perm X)
      (ψ_i ψ_f : X → R) (π_i : R) (_ : π_i ^ 2 = 1)
      (_ : ∀ x : X, ψ_f (P x) = -π_i * ψ_f x)
      (O_F O_GT : (X → R) → (X → R))
      (_ : ∀ x : X, O_F ψ_i (P x) = π_i * O_F ψ_i x)
      (_ : ∀ x : X, O_GT ψ_i (P x) = π_i * O_GT ψ_i x),
      (∑ x : X, ψ_f x * O_F ψ_i x = 0) ∧
        (∑ x : X, ψ_f x * O_GT ψ_i x = 0)) ∧
    ((∀ a b c : Nuc, tritonUp (b, a, c) = -tritonUp (a, b, c) ∧
        tritonUp (a, c, b) = -tritonUp (a, b, c) ∧
        helionUp (b, a, c) = -helionUp (a, b, c) ∧
        helionUp (a, c, b) = -helionUp (a, b, c)) ∧
      (∀ x : Nuc3, totalSpinRaise tritonUp x = 0 ∧
        totalSpinRaise helionUp x = 0 ∧
        fermiPlus helionUp x = 0) ∧
      innerNuc3 tritonUp tritonUp = 6 ∧
      innerNuc3 tritonDown tritonDown = 6 ∧
      innerNuc3 helionUp helionUp = 6 ∧
      innerNuc3 helionDown helionDown = 6 ∧
      innerNuc3 helionUp helionDown = 0 ∧
      tritonNormSqProd = 36 ∧
      tritonFermiStrengthNum = 1 * tritonNormSqProd ∧
      tritonGamowTellerStrengthNum = 3 * tritonNormSqProd ∧
      (∀ {R : Type*} [CommRing R] (gA : R) (q : Rˣ),
        ((tritonFermiStrengthNum : R) = 1 * (tritonNormSqProd : R)) ∧
        ((tritonGamowTellerStrengthNum : R) = 3 * (tritonNormSqProd : R)) ∧
        ((tritonFermiStrengthNum : R) + gA ^ 2 * (tritonGamowTellerStrengthNum : R) =
          (tritonNormSqProd : R) * (1 + 3 * gA ^ 2)) ∧
        (9 * (qTwoUnit q) ^ 4 * (tritonFermiStrengthNum : R) +
            25 * (qThreeUnit q) ^ 2 * (tritonGamowTellerStrengthNum : R) =
          (tritonNormSqProd : R) *
            (9 * (qTwoUnit q) ^ 4 + 75 * (qThreeUnit q) ^ 2)) ∧
        ((tritonFermiStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 1) ∧
        ((tritonGamowTellerStrengthNum : ℚ) / (tritonNormSqProd : ℚ) = 3))) ∧
    ((∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
        (twoJn twoJp : ℕ) (sMJ : K),
        ((mayerJensenDegProd twoJn twoJp : ℕ) : K) * sMJ = 1 →
        0 < sMJ ∧ sMJ ≤ 1) ∧
      mayerJensenPairFactorQ 11 7 = 1 / 96 ∧
      mayerJensenPairFactorQ 5 1 = 1 / 12 ∧
      mayerJensenPairFactorQ 5 7 = 1 / 48 ∧
      mayerJensenPairFactorQ 9 9 = 1 / 100) := by
  refine ⟨⟨fccBeltMagicClosure_table, fccShellParity_selection_rule,
      mirror_doublet_is_superallowed, table34a_benchmarks_selection_grades⟩,
    @fermiGT_parity_orthogonality,
    ?_,
    mayerJensenPairFactor_bounds_and_benchmarks⟩
  obtain ⟨hp1, hp2, hn1, hn2, hn3, hn4, hn5⟩ := k3_mirror_doublet_pauli_and_norms
  obtain ⟨ht1, ht2, ht3⟩ := triton_helion_fermi_eq_one_and_gt_eq_three_int
  exact ⟨hp1, hp2, hn1, hn2, hn3, hn4, hn5, ht1, ht2, ht3, @mirrorHalf_su4_casimir_three⟩

/-! ## §4. `§3b-cond` Hypothesis Classes (`0` Global Instances + Constructive `trivialModel`s) -/

/-- Division-free asymmetric Habiro deformation step `ħ_q = 1 - q⁻¹` for a unit `q : Rˣ`
over `[CommRing R]`. -/
def hbarQUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  1 - ↑q⁻¹

/-- Exact division-free identity `q · ħ_q = q - 1` over `[CommRing R]`. -/
theorem mul_hbarQUnit {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) * hbarQUnit q = (q : R) - 1 := by
  unfold hbarQUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  linear_combination -hq

/-- Balanced quantum four `[4]_q = q³ + q + q⁻¹ + q⁻³` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qFourUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3

/-- Balanced quantum six `[6]_q = q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵` over `[CommRing R]`. -/
def qSixUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 5 + (q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5

/-- Balanced quantum eight `[8]_q = q⁷ + q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵ + q⁻⁷` over `[CommRing R]`. -/
def qEightUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 7 + (q : R) ^ 5 + (q : R) ^ 3 + (q : R) +
    ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5 + (↑q⁻¹ : R) ^ 7

/-- Division-free bare electroweak crossing complexity `q · [4]_q · [6]_q · [8]_q` over `[CommRing R]`. -/
def ewBareTreeUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) * qFourUnit q * qSixUnit q * qEightUnit q

/-- Division-free cleared Bring–Schwinger electroweak VEV fixed-point cubic over `[CommRing R]`:
`8 p · ewFixedPointCubicP(p, q, α_v) = h² [2]_q α_v³ - [2]_q α_v² + (4 p N_bare [2]_q + 8) α_v - 8 p`,
with loop contraction `h² = (q - q⁻¹)²` (owner ruling 2026-12-18; formerly `ħ_q²`). -/
def ewClearedFixedPointCubicUnit {R : Type*} [CommRing R] (p : R) (q : Rˣ) (α_v : R) : R :=
  (hSkeinUnit q) ^ 2 * qTwoUnit q * α_v ^ 3 - qTwoUnit q * α_v ^ 2 +
    (4 * p * ewBareTreeUnit q * qTwoUnit q + 8) * α_v - 8 * p

/-- **`§3b-cond` Hypothesis Class for the `Table 3.4a` Transfer-Matrix Per-Quark Scale (`0` instances):**
`LogFormUniqueness` fixes the monotone transfer-matrix beta-decay `Q`-value functional up to an
overall energy constant `stepScale`. This conditional class posits over any strict linearly ordered
`[CommRing K]` `3 · stepScale = ħ_q · m_e` (`c = ħ_q m_e / 3`; the three steps are the crossings of the electron
word `σ₀σ₁σ₀`, see `QOU.Nuclear.BetaStepScale`, and the factor `ħ_q` is the conjecture)
behind `Q_bare = |log_q(P_dau / P_par)| · ħ_q m_e / 3`. -/
class BetaTransferMatrixPerQuarkScaleClass
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (m_e stepScale absLogQRatio qBetaBare : K) : Prop where
  one_lt_q : 1 < (q : K)
  me_pos : 0 < m_e
  absLogQRatio_pos : 0 < absLogQRatio
  per_quark_step_scale : 3 * stepScale = hbarQUnit q * m_e
  bare_q_law : qBetaBare = stepScale * absLogQRatio

/-- Conditional consequences derived from `BetaTransferMatrixPerQuarkScaleClass`:
`0 < hbarQUnit q`, `0 < stepScale`, `0 < qBetaBare` (exothermicity under positive skein log-ratio),
and cleared identity `3 · qBetaBare = ħ_q · m_e · |log_q(P_dau / P_par)|`. -/
theorem beta_transfer_matrix_per_quark_scale_derived
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (m_e stepScale absLogQRatio qBetaBare : K)
    [inst : BetaTransferMatrixPerQuarkScaleClass K q m_e stepScale absLogQRatio qBetaBare] :
    0 < hbarQUnit q ∧
      0 < stepScale ∧
      0 < qBetaBare ∧
      3 * qBetaBare = hbarQUnit q * m_e * absLogQRatio := by
  have hq_pos : 0 < (q : K) := lt_trans zero_lt_one inst.one_lt_q
  have hprod_pos : 0 < (q : K) * hbarQUnit q := by
    rw [mul_hbarQUnit]
    linarith [inst.one_lt_q]
  have hhb_pos : 0 < hbarQUnit q := by
    by_contra hle
    push_neg at hle
    have hnp : (q : K) * hbarQUnit q ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq_pos.le hle
    linarith
  have hrhs_pos : 0 < hbarQUnit q * m_e := mul_pos hhb_pos inst.me_pos
  have hstep_pos : 0 < stepScale := by linarith [inst.per_quark_step_scale]
  have hqb_pos : 0 < qBetaBare := by
    rw [inst.bare_q_law]
    exact mul_pos hstep_pos inst.absLogQRatio_pos
  have hcleared : 3 * qBetaBare = hbarQUnit q * m_e * absLogQRatio := by
    rw [inst.bare_q_law]
    linear_combination inst.per_quark_step_scale * absLogQRatio
  exact ⟨hhb_pos, hstep_pos, hqb_pos, hcleared⟩

/-- **Constructive consistency witness `trivialModel` over `ℚ` (`def`, NEVER `instance`):**
Exhibits an explicit rational tuple `(q = 2, m_e = 1, stepScale = 1/6, ...)` satisfying
`BetaTransferMatrixPerQuarkScaleClass`. -/
def trivialModelBetaTransferMatrixPerQuarkScale :
    ∃ (q : ℚˣ) (m_e stepScale absLogQRatio qBetaBare : ℚ),
      BetaTransferMatrixPerQuarkScaleClass ℚ q m_e stepScale absLogQRatio qBetaBare := by
  let q : ℚˣ := Units.mk0 2 (by norm_num)
  refine ⟨q, 1, 1 / 6, 1, 1 / 6, ?_⟩
  refine
    { one_lt_q := by dsimp only [q]; norm_num
      me_pos := by norm_num
      absLogQRatio_pos := by norm_num
      per_quark_step_scale := by
        dsimp only [q]
        unfold hbarQUnit
        norm_num
      bare_q_law := by norm_num }

/-- **`§3b-cond` Hypothesis Class for Composite `Λ_FCC` Beta Half-Lives (`0` instances):**
Over any strict linearly ordered `[CommRing K]`, couples the division-free Bring–Schwinger
electroweak VEV fixed-point cubic `ewClearedFixedPointCubicUnit p q α_v = 0` (`G_F = α_v² / (√2 m_p²)`)
and cleared Cabibbo Cayley denominator `[2]_q² + 4 h_A²` (`|V_ud(q)|² = [2]_q² / ([2]_q² + 4 h_A²)`)
to the Behrens–Bühring (`behrens-buhring1982`) composite nuclear half-life relation
`t_half · (α_v⁴ m_e⁵ [2]_q² bEff phaseSpace) = 4 p³ ħ ln2 m_p⁴ ([2]_q² + 4 h_A²)` and
`gamma_beta · t_half = ln2`, where `bEff` is the sector-resolved reduced nuclear matrix element
(`2` on `superallowed00`, `1 + 3 g_A^{(0)}(q)²` on `mirrorHalf`, and `g_A^{(0)}(q)² · S_MJ`
weighted by collision/recoil kinematics on open-subshell allowed and first-forbidden sectors).
-- Ref: [behrens-buhring1982] Behrens & Buhring, Electron Radial Wave Functions and Nuclear Beta-decay, Clarendon Press (1982) -/
class FccGamowTellerSelectionClass
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p bEff phaseSpace hbar ln2 t_half gamma_beta : K) : Prop where
  period_pos : 0 < p
  q_pos : 0 < (q : K)
  alpha_v_pos : 0 < α_v
  ew_fixed_point_cubic : ewClearedFixedPointCubicUnit p q α_v = 0
  me_pos : 0 < m_e
  mp_pos : 0 < m_p
  bEff_pos : 0 < bEff
  phaseSpace_pos : 0 < phaseSpace
  hbar_pos : 0 < hbar
  ln2_pos : 0 < ln2
  composite_halflife_cleared_law :
    t_half * (α_v ^ 4 * m_e ^ 5 * (qTwoUnit q) ^ 2 * bEff * phaseSpace) =
      4 * p ^ 3 * hbar * ln2 * m_p ^ 4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)
  width_halflife_ln2 : gamma_beta * t_half = ln2

/-- Conditional consequences derived from `FccGamowTellerSelectionClass`:
1. `ewClearedFixedPointCubicUnit p q α_v = 0` (the division-free Bring–Schwinger VEV cubic holds);
2. `0 < qTwoUnit q ∧ 0 < cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)`;
3. `0 < t_half ∧ 0 < gamma_beta` (strictly positive nuclear half-life and partial width);
4. On any superallowed `0⁺ → 0⁺` transition (`bEff = 2`), the `Ft` value `ft := t_half · phaseSpace`
   satisfies `ft · (2 α_v⁴ m_e⁵ [2]_q²) = 4 p³ ħ ln2 m_p⁴ ([2]_q² + 4 h_A²)`. -/
theorem fcc_gamow_teller_selection_derived
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p bEff phaseSpace hbar ln2 t_half gamma_beta : K)
    [inst : FccGamowTellerSelectionClass K p q α_v m_e m_p bEff phaseSpace hbar ln2 t_half gamma_beta] :
    ewClearedFixedPointCubicUnit p q α_v = 0 ∧
      0 < qTwoUnit q ∧
      0 < cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) ∧
      0 < t_half ∧
      0 < gamma_beta ∧
      (bEff = 2 →
        (t_half * phaseSpace) * (2 * α_v ^ 4 * m_e ^ 5 * (qTwoUnit q) ^ 2) =
          4 * p ^ 3 * hbar * ln2 * m_p ^ 4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) := by
  have hqi_pos : 0 < (↑q⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : K) * ↑q⁻¹ = 1 := Units.mul_inv q
    have hnp : (q : K) * ↑q⁻¹ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos inst.q_pos.le hle
    linarith
  have hq2_pos : 0 < qTwoUnit q := add_pos inst.q_pos hqi_pos
  have hden_pos : 0 < cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) := by
    rw [cabibboCayleyDen_eq_five_hSkein_sq_add_four]
    have hsq : 0 ≤ (hSkeinUnit q) ^ 2 := sq_nonneg _
    linarith
  have hlhs_fac_pos :
      0 < α_v ^ 4 * m_e ^ 5 * (qTwoUnit q) ^ 2 * bEff * phaseSpace := by
    have ha4 : 0 < α_v ^ 4 := pow_pos inst.alpha_v_pos 4
    have hm5 : 0 < m_e ^ 5 := pow_pos inst.me_pos 5
    have hq2_sq : 0 < (qTwoUnit q) ^ 2 := pow_pos hq2_pos 2
    exact mul_pos (mul_pos (mul_pos (mul_pos ha4 hm5) hq2_sq) inst.bEff_pos) inst.phaseSpace_pos
  have hrhs_pos :
      0 < 4 * p ^ 3 * hbar * ln2 * m_p ^ 4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) := by
    have hp3 : 0 < p ^ 3 := pow_pos inst.period_pos 3
    have hmp4 : 0 < m_p ^ 4 := pow_pos inst.mp_pos 4
    have h4p : 0 < 4 * p ^ 3 := mul_pos (by norm_num) hp3
    exact mul_pos (mul_pos (mul_pos (mul_pos h4p inst.hbar_pos) inst.ln2_pos) hmp4) hden_pos
  have hthalf_pos : 0 < t_half := by
    by_contra hle
    push_neg at hle
    have hnp : t_half * (α_v ^ 4 * m_e ^ 5 * (qTwoUnit q) ^ 2 * bEff * phaseSpace) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hlhs_fac_pos.le
    linarith [inst.composite_halflife_cleared_law, hrhs_pos]
  have hgam_pos : 0 < gamma_beta := by
    by_contra hle
    push_neg at hle
    have hnp : gamma_beta * t_half ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hthalf_pos.le
    linarith [inst.width_halflife_ln2, inst.ln2_pos]
  refine ⟨inst.ew_fixed_point_cubic, hq2_pos, hden_pos, hthalf_pos, hgam_pos, ?_⟩
  intro hb2
  have hlaw := inst.composite_halflife_cleared_law
  rw [hb2] at hlaw
  linear_combination hlaw

/-- **Constructive consistency witness `trivialModel` over `ℚ` (`def`, NEVER `instance`):**
Exhibits an explicit positive rational tuple over `ℚ` (`0 ℝ`, `0 field_simp`) satisfying
`FccGamowTellerSelectionClass`. -/
def trivialModelFccGamowTellerSelection :
    ∃ (p : ℚ) (q : ℚˣ) (α_v m_e m_p bEff phaseSpace hbar ln2 t_half gamma_beta : ℚ),
      FccGamowTellerSelectionClass ℚ p q α_v m_e m_p bEff phaseSpace hbar ln2 t_half gamma_beta := by
  let q : ℚˣ := Units.mk0 2 (by norm_num)
  let α_v : ℚ := 1 / 1000000
  let numP : ℚ := (hSkeinUnit q) ^ 2 * qTwoUnit q * α_v ^ 3 - qTwoUnit q * α_v ^ 2 + 8 * α_v
  let denP : ℚ := 8 - 4 * ewBareTreeUnit q * qTwoUnit q * α_v
  let p : ℚ := numP / denP
  let lhsFac : ℚ := α_v ^ 4 * 1 ^ 5 * (qTwoUnit q) ^ 2 * 2 * 1
  let rhsVal : ℚ := 4 * p ^ 3 * 1 * 1 * 1 ^ 4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)
  let t_half : ℚ := rhsVal / lhsFac
  let gamma_beta : ℚ := lhsFac / rhsVal
  refine ⟨p, q, α_v, 1, 1, 2, 1, 1, 1, t_half, gamma_beta, ?_⟩
  refine
    { period_pos := by
        dsimp only [p, numP, denP, α_v, q]
        unfold hSkeinUnit qTwoUnit ewBareTreeUnit qFourUnit qSixUnit qEightUnit
        norm_num
      q_pos := by dsimp only [q]; norm_num
      alpha_v_pos := by dsimp only [α_v]; norm_num
      ew_fixed_point_cubic := by
        dsimp only [p, numP, denP, α_v, q]
        unfold ewClearedFixedPointCubicUnit hSkeinUnit qTwoUnit ewBareTreeUnit
          qFourUnit qSixUnit qEightUnit
        norm_num
      me_pos := one_pos
      mp_pos := one_pos
      bEff_pos := by norm_num
      phaseSpace_pos := one_pos
      hbar_pos := one_pos
      ln2_pos := one_pos
      composite_halflife_cleared_law := by
        dsimp only [t_half, lhsFac, rhsVal, p, numP, denP, α_v, q]
        unfold cabibboCayleyDen hSkeinUnit qTwoUnit ewBareTreeUnit
          qFourUnit qSixUnit qEightUnit
        norm_num
      width_halflife_ln2 := by
        dsimp only [gamma_beta, t_half, lhsFac, rhsVal, p, numP, denP, α_v, q]
        unfold cabibboCayleyDen hSkeinUnit qTwoUnit ewBareTreeUnit
          qFourUnit qSixUnit qEightUnit
        norm_num }

end QOU.Nuclear.FccGamowTellerSelection
