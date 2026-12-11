import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Data.List.Sort
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.Module

/-!
# QOU.BraidKnot.sorting_color_energy — Hecke eigendecomposition, sorting projectors, and inversion-count crossing energy

**Proposition** ([`prop:sorting-color-energy`](../../../measurement-observation/sorting-color-energy.md)).

*Let `σᵢ` be the Hecke generator acting on `V ⊗ V`. Then:*
1. *(Eigenspace decomposition)* `σᵢ` has eigenvalues `q` (symmetric, ordered) and
   `−q⁻¹` (antisymmetric, disordered) as the unique roots of `(x − q)(x + q⁻¹) = 0`.
2. *(Sorting is projection)* The spectral idempotents
   `e₊ = (σᵢ + q⁻¹)/(q + q⁻¹)` and `e₋ = (q − σᵢ)/(q + q⁻¹)` satisfy
   `e₊ + e₋ = 1`, `e₊ e₋ = 0`, `e₊² = e₊`, and `e₋² = e₋` whenever `σᵢ`
   satisfies the Hecke relation `(σᵢ − q)(σᵢ + q⁻¹) = 0` and `q + q⁻¹ ≠ 0`.
3. *(Energy per crossing)* The eigenvalue gap is `ΔE_colour = q − (−q⁻¹) = q + q⁻¹ ≥ 2`
   (strictly `> 2` for `q > 0, q ≠ 1` over any strict-ordered field).
4. *(Total sorting energy)* For a sequence `w` with inversion count `inv(w)`,
   `E_colour(w) = inv(w) · (q + q⁻¹)`, and swapping an adjacent disordered pair
   `a > b` reduces `inv` by `1` and deposits `q + q⁻¹`.

**Base ring (§7c).** Everything is stated over a generic `[CommRing R]` (ordered results over
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`), with `q⁻¹ := Ring.inverse q` and unit
hypotheses; the `FieldForms` section recovers the `/`, `⁻¹` forms. **Zero `Real` / `ℝ`** imports.

Bean `qou-z9ws`.

-- Ref: [leitner2026] quantum-observable-universe/measurement-observation/sorting-color-energy.md
-/

namespace QOU.BraidKnot

section AlgebraicHeckeRoots

variable {R : Type*} [CommRing R]

/-- **The Hecke relation** at a scalar: `(x − q)(x + q⁻¹) = 0`. -/
-- Ref: [leitner2026] quantum-observable-universe/measurement-observation/sorting-color-energy.md
def heckeRelation (q : Rˣ) (x : R) : Prop :=
  (x - (q : R)) * (x + ((q⁻¹ : Rˣ) : R)) = 0

/-- `q` is a root of the Hecke relation — the symmetric eigenvalue. -/
theorem heckeRelation_q (q : Rˣ) : heckeRelation q (q : R) := by
  simp [heckeRelation]

/-- `−q⁻¹` is a root of the Hecke relation — the antisymmetric eigenvalue. -/
theorem heckeRelation_neg_qInv (q : Rˣ) :
    heckeRelation q (-((q⁻¹ : Rˣ) : R)) := by
  simp [heckeRelation]

/-- **They are the only roots** — over a ring without zero divisors, `q` and `−q⁻¹`
    are the unique roots of the Hecke relation. -/
-- Ref: [leitner2026] quantum-observable-universe/measurement-observation/sorting-color-energy.md
theorem eq_or_eq_of_heckeRelation [NoZeroDivisors R] {q : Rˣ} {x : R}
    (h : heckeRelation q x) :
    x = (q : R) ∨ x = -((q⁻¹ : Rˣ) : R) := by
  rcases mul_eq_zero.mp h with h₁ | h₂
  · exact Or.inl (sub_eq_zero.mp h₁)
  · exact Or.inr (add_eq_zero_iff_eq_neg.mp h₂)

/-- **`NoZeroDivisors` is load-bearing:** counterexample in `ZMod 8` at `q = 1`, `x = 3`. -/
theorem exists_heckeRelation_ne_both_of_zeroDivisors :
    ∃ x : ZMod 8, heckeRelation (1 : (ZMod 8)ˣ) x ∧
      x ≠ ((1 : (ZMod 8)ˣ) : ZMod 8) ∧
      x ≠ -(((1 : (ZMod 8)ˣ)⁻¹ : (ZMod 8)ˣ) : ZMod 8) :=
  ⟨3, by unfold heckeRelation; decide, by decide, by decide⟩

/-- **Eigenspace decomposition with explicit Hecke eigenvalues**
([`prop:sorting-color-energy`] item (1)), as a proposition over caller-supplied data. -/
-- Ref: [leitner2026] quantum-observable-universe/measurement-observation/sorting-color-energy.md
def sorting_color_energy (q : Rˣ) (sym_eigenvalue wedge_eigenvalue : R) : Prop :=
  sym_eigenvalue = (q : R) ∧ wedge_eigenvalue = -((q⁻¹ : Rˣ) : R)

/-- **Item (1), derived** from the Hecke relation and channel separation. -/
-- Ref: [leitner2026] quantum-observable-universe/measurement-observation/sorting-color-energy.md
theorem sorting_color_energy_of_heckeRelation [NoZeroDivisors R] {q : Rˣ}
    {sym_eigenvalue wedge_eigenvalue : R}
    (hsym : heckeRelation q sym_eigenvalue)
    (hwedge : heckeRelation q wedge_eigenvalue)
    (hsym' : sym_eigenvalue ≠ -((q⁻¹ : Rˣ) : R))
    (hwedge' : wedge_eigenvalue ≠ (q : R)) :
    sorting_color_energy q sym_eigenvalue wedge_eigenvalue :=
  ⟨(eq_or_eq_of_heckeRelation hsym).resolve_right hsym',
   (eq_or_eq_of_heckeRelation hwedge).resolve_left hwedge'⟩

/-- Refutability of `sorting_color_energy` at freely-chosen eigenvalues. -/
theorem not_sorting_color_energy_of_free_data :
    ¬ sorting_color_energy (1 : ℤˣ) 0 0 := by
  simp [sorting_color_energy]

end AlgebraicHeckeRoots

/-! ## Items (2) and (3): Spectral idempotents `e₊, e₋` and the crossing-energy gap `q + q⁻¹` -/

section ProjectorsAndEnergyGap

/-- Single-crossing colour energy gap `ΔE_colour = q − (−q⁻¹) = q + q⁻¹` over any commutative
ring, with `q⁻¹ := Ring.inverse q` (the field inverse when `R` is a field). -/
noncomputable def crossingEnergyGap {K : Type*} [CommRing K] (q : K) : K :=
  q - (-Ring.inverse q)

theorem crossingEnergyGap_eq {K : Type*} [CommRing K] (q : K) :
    crossingEnergyGap q = q + Ring.inverse q := by
  unfold crossingEnergyGap
  ring

/-- Exact AM-GM identity `(q + q⁻¹ − 2)·q = (q − 1)²` for a unit `q`. -/
theorem crossingEnergyGap_sub_two_mul {K : Type*} [CommRing K] {q : K} (hq : IsUnit q) :
    (crossingEnergyGap q - 2) * q = (q - 1) ^ 2 := by
  rw [crossingEnergyGap_eq]
  have e := Ring.inverse_mul_cancel _ hq
  linear_combination e

/-- `q + q⁻¹ − 2 = (q − 1)²·q⁻¹` for a unit `q`. -/
theorem crossingEnergyGap_sub_two_eq {K : Type*} [CommRing K] {q : K} (hq : IsUnit q) :
    crossingEnergyGap q - 2 = (q - 1) ^ 2 * Ring.inverse q := by
  rw [← crossingEnergyGap_sub_two_mul hq, mul_assoc, Ring.mul_inverse_cancel _ hq, mul_one]

/-- For a positive unit `q` in a strict ordered commutative ring, `q⁻¹ > 0`. -/
theorem inverse_pos_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hu : IsUnit q) (hq : 0 < q) : 0 < Ring.inverse q := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  rcases lt_trichotomy (Ring.inverse q) 0 with h | h | h
  · have : q * Ring.inverse q < 0 := mul_neg_of_pos_of_neg hq h
    rw [e] at this; exact absurd this (by norm_num)
  · rw [h, mul_zero] at e; exact absurd e (by norm_num)
  · exact h

/-- Over a strict ordered commutative ring, `0 < q + q⁻¹` for a positive unit `q`. -/
theorem crossingEnergyGap_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hu : IsUnit q) (hq : 0 < q) :
    0 < crossingEnergyGap q := by
  rw [crossingEnergyGap_eq]
  have := inverse_pos_of_pos hu hq
  positivity

theorem crossingEnergyGap_ge_two {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hu : IsUnit q) (hq : 0 < q) :
    2 ≤ crossingEnergyGap q := by
  have hsub : 0 ≤ crossingEnergyGap q - 2 := by
    rw [crossingEnergyGap_sub_two_eq hu]
    have := inverse_pos_of_pos hu hq
    positivity
  linarith

theorem crossingEnergyGap_gt_two {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hu : IsUnit q) (hq : 0 < q) (hne : q ≠ 1) :
    2 < crossingEnergyGap q := by
  have hsub : 0 < crossingEnergyGap q - 2 := by
    rw [crossingEnergyGap_sub_two_eq hu]
    have hsq : 0 < (q - 1) ^ 2 := by
      rcases lt_or_gt_of_ne (sub_ne_zero.mpr hne) with h | h
      · nlinarith
      · positivity
    exact mul_pos hsq (inverse_pos_of_pos hu hq)
  linarith

/-- Symmetric Hecke spectral projector `e₊ = (σ + q⁻¹)·(q + q⁻¹)⁻¹` over any commutative ring. -/
noncomputable def heckeProjectorSym {K : Type*} [CommRing K] (q σ : K) : K :=
  (σ + Ring.inverse q) * Ring.inverse (q + Ring.inverse q)

/-- Antisymmetric Hecke spectral projector `e₋ = (q − σ)·(q + q⁻¹)⁻¹` over any commutative ring. -/
noncomputable def heckeProjectorWedge {K : Type*} [CommRing K] (q σ : K) : K :=
  (q - σ) * Ring.inverse (q + Ring.inverse q)

/-- Partition of unity: `e₊ + e₋ = 1` whenever `q + q⁻¹` is a unit. -/
theorem heckeProjector_add_eq_one {K : Type*} [CommRing K] {q : K}
    (hdenom : IsUnit (q + Ring.inverse q)) (σ : K) :
    heckeProjectorSym q σ + heckeProjectorWedge q σ = 1 := by
  unfold heckeProjectorSym heckeProjectorWedge
  have e := Ring.mul_inverse_cancel _ hdenom
  linear_combination e

/-- On the symmetric eigenspace (`σ = q`), `e₊(q) = 1` and `e₋(q) = 0`. -/
theorem heckeProjector_at_sym {K : Type*} [CommRing K] {q : K}
    (hdenom : IsUnit (q + Ring.inverse q)) :
    heckeProjectorSym q q = 1 ∧ heckeProjectorWedge q q = 0 := by
  unfold heckeProjectorSym heckeProjectorWedge
  have e := Ring.mul_inverse_cancel _ hdenom
  exact ⟨by linear_combination e, by ring⟩

/-- On the antisymmetric eigenspace (`σ = −q⁻¹`), `e₊(−q⁻¹) = 0` and `e₋(−q⁻¹) = 1`. -/
theorem heckeProjector_at_wedge {K : Type*} [CommRing K] {q : K}
    (hdenom : IsUnit (q + Ring.inverse q)) :
    heckeProjectorSym q (-Ring.inverse q) = 0 ∧ heckeProjectorWedge q (-Ring.inverse q) = 1 := by
  unfold heckeProjectorSym heckeProjectorWedge
  have e := Ring.mul_inverse_cancel _ hdenom
  exact ⟨by ring, by linear_combination e⟩

/-- Orthogonality of the spectral projectors: `(σ − q)(σ + q⁻¹) = 0 ⟹ e₊ e₋ = 0`. -/
theorem heckeProjector_mul_eq_zero {K : Type*} [CommRing K] {q σ : K}
    (hhecke : (σ - q) * (σ + Ring.inverse q) = 0) :
    heckeProjectorSym q σ * heckeProjectorWedge q σ = 0 := by
  unfold heckeProjectorSym heckeProjectorWedge
  linear_combination (-(Ring.inverse (q + Ring.inverse q)) ^ 2) * hhecke

/-- Idempotence of the symmetric projector: `(σ − q)(σ + q⁻¹) = 0 ⟹ e₊² = e₊`. -/
theorem heckeProjectorSym_sq {K : Type*} [CommRing K] {q σ : K}
    (hdenom : IsUnit (q + Ring.inverse q)) (hhecke : (σ - q) * (σ + Ring.inverse q) = 0) :
    (heckeProjectorSym q σ) ^ 2 = heckeProjectorSym q σ := by
  have hsum := heckeProjector_add_eq_one hdenom σ
  have hmul := heckeProjector_mul_eq_zero hhecke
  linear_combination heckeProjectorSym q σ * hsum - hmul

/-- Idempotence of the antisymmetric projector: `(σ − q)(σ + q⁻¹) = 0 ⟹ e₋² = e₋`. -/
theorem heckeProjectorWedge_sq {K : Type*} [CommRing K] {q σ : K}
    (hdenom : IsUnit (q + Ring.inverse q)) (hhecke : (σ - q) * (σ + Ring.inverse q) = 0) :
    (heckeProjectorWedge q σ) ^ 2 = heckeProjectorWedge q σ := by
  have hsum := heckeProjector_add_eq_one hdenom σ
  have hmul := heckeProjector_mul_eq_zero hhecke
  linear_combination heckeProjectorWedge q σ * hsum - hmul

end ProjectorsAndEnergyGap

section FieldForms

variable {K : Type*} [Field K]

/-- Field form: `ΔE_colour = q + q⁻¹`. -/
theorem crossingEnergyGap_eq_inv (q : K) : crossingEnergyGap q = q + q⁻¹ := by
  rw [crossingEnergyGap_eq, Ring.inverse_eq_inv']

/-- Field form of the AM-GM identity: `q + q⁻¹ − 2 = (q − 1)² / q` for `q ≠ 0`. -/
theorem crossingEnergyGap_sub_two_eq_div {q : K} (hq : q ≠ 0) :
    crossingEnergyGap q - 2 = (q - 1) ^ 2 / q := by
  rw [crossingEnergyGap_sub_two_eq hq.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Field form of the projectors: `e₊ = (σ + q⁻¹)/(q + q⁻¹)`, `e₋ = (q − σ)/(q + q⁻¹)`. -/
theorem heckeProjector_eq_div (q σ : K) :
    heckeProjectorSym q σ = (σ + q⁻¹) / (q + q⁻¹) ∧
      heckeProjectorWedge q σ = (q - σ) / (q + q⁻¹) := by
  unfold heckeProjectorSym heckeProjectorWedge
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv, and_self]

end FieldForms

/-! ## Item (4): Inversion count `inv(w)` and total colour-sorting energy `inv(w) · (q + q⁻¹)` -/

section InversionSortingEnergy

/-- Number of elements in `xs` strictly smaller than `x` (inversions anchored at head `x`). -/
def countInversionsWith (x : ℕ) (xs : List ℕ) : ℕ :=
  (xs.filter (fun y => y < x)).length

/-- Combinatorial inversion count `inv(w)` of a sequence `w`. -/
def inversionCount : List ℕ → ℕ
  | [] => 0
  | x :: xs => countInversionsWith x xs + inversionCount xs

/-- Total energy deposited in the colour fibre when sorting `w`, over any `[CommRing R]`
    with unit `q : Rˣ`: `E_colour(w) = inv(w) · (q + q⁻¹)`. -/
def sortingColorEnergyTotal {R : Type*} [CommRing R] (q : Rˣ) (w : List ℕ) : R :=
  (inversionCount w : R) * ((q : R) + ((q⁻¹ : Rˣ) : R))

theorem sortingColorEnergyTotal_nil {R : Type*} [CommRing R] (q : Rˣ) :
    sortingColorEnergyTotal q [] = 0 := by
  simp [sortingColorEnergyTotal, inversionCount]

theorem countInversionsWith_cons (x y : ℕ) (xs : List ℕ) :
    countInversionsWith x (y :: xs) =
      (if y < x then 1 else 0) + countInversionsWith x xs := by
  unfold countInversionsWith
  by_cases h : y < x
  · simp [List.filter, h, Nat.add_comm]
  · simp [List.filter, h]

/-- **Adjacent transposition step**: when `b < a`, swapping the disordered adjacent pair `a, b`
    at the head of `a :: b :: xs` to `b :: a :: xs` decreases `inversionCount` by `1`. -/
theorem inversionCount_swap_adj {a b : ℕ} (hab : b < a) (xs : List ℕ) :
    inversionCount (a :: b :: xs) = inversionCount (b :: a :: xs) + 1 := by
  have hnot : ¬ (a < b) := Nat.not_lt_of_gt hab
  simp only [inversionCount, countInversionsWith_cons, if_pos hab, if_neg hnot]
  omega

/-- **Energy per sorting swap**: sorting one adjacent disordered pair `a > b` reduces the remaining
    sorting energy by one crossing quantum `q + q⁻¹` in any commutative ring `R`. -/
theorem sortingColorEnergyTotal_swap_adj {R : Type*} [CommRing R] (q : Rˣ)
    {a b : ℕ} (hab : b < a) (xs : List ℕ) :
    sortingColorEnergyTotal q (a :: b :: xs) =
      sortingColorEnergyTotal q (b :: a :: xs) + ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  simp only [sortingColorEnergyTotal, inversionCount_swap_adj hab xs, Nat.cast_add, Nat.cast_one]
  ring

/-- Verification of the six permutations of `S₃` in `tbl:sorting-color-energy-table-data`. -/
theorem three_socks_inversion_table :
    inversionCount [1, 2, 3] = 0 ∧
    inversionCount [1, 3, 2] = 1 ∧
    inversionCount [2, 1, 3] = 1 ∧
    inversionCount [2, 3, 1] = 2 ∧
    inversionCount [3, 1, 2] = 2 ∧
    inversionCount [3, 2, 1] = 3 := by
  decide

end InversionSortingEnergy


section OperatorSpectralIdempotents

/-- **Items 1–2 of `prop:sorting-color-energy` at operator level.**  Let `A` be a commutative
    `R`-algebra (the algebra generated by `σᵢ`), `σ ∈ A` with the Hecke relation
    `σ² = (q − q⁻¹)σ + 1`, and `s = q + q⁻¹` a unit.  Then
    `e₊ = s⁻¹(σ + q⁻¹)` and `e₋ = s⁻¹(q − σ)` are complementary orthogonal idempotents,
    `σ e₊ = q e₊`, `σ e₋ = −q⁻¹ e₋`, and every element `x + yσ` of the algebra generated by `σ`
    satisfies `e₊ (x + yσ) e₋ = 0`: nothing generated by `σ` carries `im e₋` into `im e₊`. -/
theorem sorting_color_energy_statement {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    (q s : Rˣ) (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R)) (σ : A)
    (hσ : σ * σ = algebraMap R A ((q : R) - ((q⁻¹ : Rˣ) : R)) * σ + 1) :
    let ep := algebraMap R A ((s⁻¹ : Rˣ) : R) * (σ + algebraMap R A ((q⁻¹ : Rˣ) : R))
    let em := algebraMap R A ((s⁻¹ : Rˣ) : R) * (algebraMap R A (q : R) - σ)
    ep + em = 1 ∧ ep * em = 0 ∧ ep * ep = ep ∧ em * em = em ∧
      σ * ep = algebraMap R A (q : R) * ep ∧
      σ * em = -(algebraMap R A ((q⁻¹ : Rˣ) : R)) * em ∧
      ∀ x y : R, ep * (algebraMap R A x + algebraMap R A y * σ) * em = 0 := by
  intro ep em
  set a := algebraMap R A ((s⁻¹ : Rˣ) : R)
  set Q := algebraMap R A (q : R)
  set Qi := algebraMap R A ((q⁻¹ : Rˣ) : R)
  have hQ : Q * Qi = 1 := by
    simp only [Q, Qi, ← map_mul, Units.mul_inv, map_one]
  have ha : a * (Q + Qi) = 1 := by
    simp only [a, Q, Qi, ← map_add, ← map_mul, ← hs, Units.inv_mul, map_one]
  have hσ' : σ * σ = (Q - Qi) * σ + 1 := by simpa [Q, Qi, map_sub] using hσ
  -- `(σ − q)(σ + q⁻¹) = 0`
  have hroot : (σ - Q) * (σ + Qi) = 0 := by linear_combination hσ' - hQ
  have hprod : ep * em = 0 := by
    simp only [ep, em]; linear_combination (-(a * a)) * hroot
  have hsum : ep + em = 1 := by
    simp only [ep, em]; linear_combination ha
  refine ⟨hsum, hprod, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination ep * hsum - hprod
  · linear_combination em * hsum - hprod
  · simp only [ep]; linear_combination a * hroot
  · simp only [em]; linear_combination (-a) * hroot
  · intro x y
    simp only [ep, em]
    linear_combination (-(a * a) * (algebraMap R A x + algebraMap R A y * σ)) * hroot

end OperatorSpectralIdempotents


/-! ## Item (2): no element of `⟨σᵢ⟩` moves the antisymmetric channel into the symmetric one

Ring-first: `R` a commutative ring, `A` an `R`-algebra, `q` a unit and `[2]_q = q + q⁻¹` a unit
`b`.  For `σ` with `(σ − q)(σ + q⁻¹) = 0` the projectors are `e₊ = b⁻¹(σ + q⁻¹)`,
`e₋ = b⁻¹(q − σ)`. -/

section ChannelTransition

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `e₊ = [2]_q⁻¹ (σ + q⁻¹)`, the projector onto the symmetric (ordered) channel. -/
def symProjA (q b : Rˣ) (σ : A) : A :=
  ((b⁻¹ : Rˣ) : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))

/-- `e₋ = [2]_q⁻¹ (q − σ)`, the projector onto the antisymmetric (disordered) channel. -/
def wedgeProjA (q b : Rˣ) (σ : A) : A :=
  ((b⁻¹ : Rˣ) : R) • ((q : R) • (1 : A) - σ)

theorem symProjA_add_wedgeProjA {q b : Rˣ} (hb : (b : R) = q + ((q⁻¹ : Rˣ) : R)) (σ : A) :
    symProjA q b σ + wedgeProjA q b σ = 1 := by
  unfold symProjA wedgeProjA
  rw [← smul_add]
  have : σ + ((q⁻¹ : Rˣ) : R) • (1 : A) + ((q : R) • (1 : A) - σ) = (b : R) • (1 : A) := by
    rw [hb, add_smul]; abel
  rw [this, smul_smul, Units.inv_mul, one_smul]

theorem symProjA_mul_wedgeProjA {q b : Rˣ} {σ : A}
    (H : (σ - (q : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = 0) :
    symProjA q b σ * wedgeProjA q b σ = 0 ∧ wedgeProjA q b σ * symProjA q b σ = 0 := by
  unfold symProjA wedgeProjA
  have h1 : (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) * ((q : R) • (1 : A) - σ)
      = -((σ - (q : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))) := by
    simp only [mul_sub, sub_mul, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one]
    module
  have h2 : ((q : R) • (1 : A) - σ) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
      = -((σ - (q : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))) := by
    simp only [sub_mul, neg_sub]
  constructor
  · rw [smul_mul_smul_comm, h1, H, neg_zero, smul_zero]
  · rw [smul_mul_smul_comm, h2, H, neg_zero, smul_zero]

/-- **Item (2).** Every element `x` of the subalgebra generated by `σ` commutes with `e₋`, so
`e₊ x e₋ = 0`: whatever `x` does to the antisymmetric channel `im e₋`, the result has no
component in the symmetric channel. -/
theorem symProjA_mul_adjoin_mul_wedgeProjA {q b : Rˣ} {σ : A}
    (H : (σ - (q : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = 0)
    {x : A} (hx : x ∈ Algebra.adjoin R {σ}) :
    symProjA q b σ * x * wedgeProjA q b σ = 0 := by
  have hσx : Commute σ x := Algebra.commute_of_mem_adjoin_self hx
  have hcomm : Commute x (wedgeProjA q b σ) := by
    unfold wedgeProjA
    exact (((Commute.one_right x).smul_right _).sub_right hσx.symm).smul_right _
  rw [mul_assoc, hcomm.eq, ← mul_assoc, (symProjA_mul_wedgeProjA H).1, zero_mul]

/-- **Item (2), on a module.** Let `A` act on `M` (`M = V ⊗ V`).  If `x ∈ ⟨σ⟩` sends a vector
`e₋ w` of the antisymmetric channel to a vector `e₊ u` of the symmetric channel, that vector
is `0`.  So no element of the algebra generated by `σ` maps `⋀²V` onto `Sym²V` unless
`Sym²V = 0`. -/
theorem no_adjoin_element_moves_wedge_to_sym {M : Type*} [AddCommGroup M] [Module A M]
    {q b : Rˣ} (hb : (b : R) = q + ((q⁻¹ : Rˣ) : R)) {σ : A}
    (H : (σ - (q : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = 0)
    {x : A} (hx : x ∈ Algebra.adjoin R {σ}) (w u : M)
    (hxu : x • (wedgeProjA q b σ • w) = symProjA q b σ • u) :
    x • (wedgeProjA q b σ • w) = 0 := by
  have hsum := symProjA_add_wedgeProjA hb σ
  have hsw := (symProjA_mul_wedgeProjA (b := b) H).1
  -- `e₊² = e₊` from `e₊ + e₋ = 1` and `e₊ e₋ = 0`.
  have hidem : symProjA q b σ * symProjA q b σ = symProjA q b σ := by
    have : symProjA q b σ * (symProjA q b σ + wedgeProjA q b σ) = symProjA q b σ := by
      rw [hsum, mul_one]
    rwa [mul_add, hsw, add_zero] at this
  -- `e₊` kills the image: `e₊ x e₋ = 0`.
  have hkill : symProjA q b σ • (x • (wedgeProjA q b σ • w)) = 0 := by
    rw [smul_smul, smul_smul, symProjA_mul_adjoin_mul_wedgeProjA H hx, zero_smul]
  -- and fixes it, since it lies in `im e₊`.
  have hfix : symProjA q b σ • (x • (wedgeProjA q b σ • w)) = x • (wedgeProjA q b σ • w) := by
    rw [hxu, smul_smul, hidem]
  rw [← hfix, hkill]

end ChannelTransition

/-! ## Item (3): `inv(w)` is the minimum number of adjacent transpositions that sort `w`

`AdjSwap l l'`: `l'` is `l` with one adjacent pair exchanged.  `SwapsIn k l l'`: `l'` is reached
from `l` by `k` adjacent swaps.  A list is sorted exactly when its inversion count is `0`. -/

section MinimalSwaps

/-- One adjacent transposition, at any position. -/
inductive AdjSwap : List ℕ → List ℕ → Prop
  | head (a b : ℕ) (xs : List ℕ) : AdjSwap (a :: b :: xs) (b :: a :: xs)
  | cons (x : ℕ) {l l' : List ℕ} : AdjSwap l l' → AdjSwap (x :: l) (x :: l')

/-- `k` adjacent transpositions in sequence. -/
inductive SwapsIn : ℕ → List ℕ → List ℕ → Prop
  | refl (l : List ℕ) : SwapsIn 0 l l
  | step {k : ℕ} {l m l' : List ℕ} : AdjSwap l m → SwapsIn k m l' → SwapsIn (k + 1) l l'

theorem AdjSwap.perm {l l' : List ℕ} (h : AdjSwap l l') : l.Perm l' := by
  induction h with
  | head a b xs => exact List.Perm.swap b a xs
  | cons x _ ih => exact ih.cons x

theorem countInversionsWith_perm (x : ℕ) {l l' : List ℕ} (h : l.Perm l') :
    countInversionsWith x l = countInversionsWith x l' := by
  unfold countInversionsWith
  exact (h.filter _).length_eq

/-- One adjacent swap changes `inv` by at most one: `inv l ≤ inv l' + 1`. -/
theorem inversionCount_adjSwap_le {l l' : List ℕ} (h : AdjSwap l l') :
    inversionCount l ≤ inversionCount l' + 1 := by
  induction h with
  | head a b xs =>
    simp only [inversionCount, countInversionsWith_cons]
    split_ifs <;> omega
  | cons x hs ih =>
    simp only [inversionCount, countInversionsWith_perm x hs.perm]
    omega

/-- **Lower bound.** `k` adjacent swaps lower `inv` by at most `k`. -/
theorem inversionCount_le_of_swapsIn {k : ℕ} {l l' : List ℕ} (h : SwapsIn k l l') :
    inversionCount l ≤ inversionCount l' + k := by
  induction h with
  | refl l => simp
  | step hs _ ih => have := inversionCount_adjSwap_le hs; omega

/-- Monotonicity: if some element of `ys` is below `x` and `x ≤ y`, some element is below `y`. -/
theorem countInversionsWith_pos_mono {x y : ℕ} {ys : List ℕ} (hxy : x ≤ y)
    (h : 0 < countInversionsWith x ys) : 0 < countInversionsWith y ys := by
  unfold countInversionsWith at *
  obtain ⟨z, hz⟩ := List.exists_mem_of_length_pos h
  have hz' := List.mem_filter.mp hz
  apply List.length_pos_of_mem (a := z)
  refine List.mem_filter.mpr ⟨hz'.1, ?_⟩
  have : z < x := by simpa using hz'.2
  simpa using lt_of_lt_of_le this hxy

/-- **A descent exists while `inv > 0`**: some adjacent swap lowers `inv` by exactly one. -/
theorem exists_adjSwap_of_pos : ∀ (l : List ℕ), 0 < inversionCount l →
    ∃ l', AdjSwap l l' ∧ inversionCount l = inversionCount l' + 1
  | [], h => by simp [inversionCount] at h
  | x :: xs, h => by
    by_cases hxs : 0 < inversionCount xs
    · obtain ⟨l1, hs, he⟩ := exists_adjSwap_of_pos xs hxs
      refine ⟨x :: l1, AdjSwap.cons x hs, ?_⟩
      simp only [inversionCount, countInversionsWith_perm x hs.perm]
      omega
    · have hxs0 : inversionCount xs = 0 := by omega
      have hc : 0 < countInversionsWith x xs := by
        simp only [inversionCount] at h; omega
      match xs, hxs0, hc with
      | [], _, hc => simp [countInversionsWith] at hc
      | y :: ys, hxs0, hc =>
        by_cases hyx : y < x
        · exact ⟨y :: x :: ys, AdjSwap.head x y ys, inversionCount_swap_adj hyx ys⟩
        · exfalso
          have hcy : 0 < countInversionsWith x ys := by
            rw [countInversionsWith_cons, if_neg hyx] at hc; simpa using hc
          have := countInversionsWith_pos_mono (Nat.le_of_not_lt hyx) hcy
          simp only [inversionCount] at hxs0
          omega

/-- **Attainment.** Every list is sorted (`inv = 0`) by exactly `inv(l)` adjacent swaps. -/
theorem exists_swapsIn_inversionCount :
    ∀ (n : ℕ) (l : List ℕ), inversionCount l = n →
      ∃ l', SwapsIn n l l' ∧ inversionCount l' = 0
  | 0, l, h => ⟨l, SwapsIn.refl l, h⟩
  | n + 1, l, h => by
    obtain ⟨l1, hs, he⟩ := exists_adjSwap_of_pos l (by omega)
    obtain ⟨l', hl', h0⟩ := exists_swapsIn_inversionCount n l1 (by omega)
    exact ⟨l', SwapsIn.step hs hl', h0⟩

/-- `inv l = 0` exactly when `l` is sorted (weakly increasing). -/
theorem inversionCount_eq_zero_iff_sorted :
    ∀ l : List ℕ, inversionCount l = 0 ↔ l.Sorted (· ≤ ·)
  | [] => by simp [inversionCount]
  | x :: xs => by
    rw [List.sorted_cons, ← inversionCount_eq_zero_iff_sorted xs]
    simp only [inversionCount, countInversionsWith, Nat.add_eq_zero_iff, List.length_eq_zero_iff,
      List.filter_eq_nil_iff, decide_eq_true_eq, not_lt]

/-- **Item (3).** `inv(w)` is the minimum number of adjacent transpositions that sort `w`:
`inv(w)` swaps suffice, and any sequence of `k` swaps ending in a sorted list has
`k ≥ inv(w)`.  Each swap deposits one crossing quantum, so the total is
`sortingColorEnergyTotal = inv(w)(q + q⁻¹)`. -/
theorem inversionCount_eq_min_adjSwaps (w : List ℕ) :
    (∃ w', SwapsIn (inversionCount w) w w' ∧ w'.Sorted (· ≤ ·)) ∧
    (∀ (k : ℕ) (w' : List ℕ), SwapsIn k w w' → w'.Sorted (· ≤ ·) → inversionCount w ≤ k) := by
  constructor
  · obtain ⟨w', h1, h2⟩ := exists_swapsIn_inversionCount _ w rfl
    exact ⟨w', h1, (inversionCount_eq_zero_iff_sorted w').mp h2⟩
  · intro k w' hk hs
    have := inversionCount_le_of_swapsIn hk
    rw [(inversionCount_eq_zero_iff_sorted w').mpr hs] at this
    omega

end MinimalSwaps

end QOU.BraidKnot
