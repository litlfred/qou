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
import Mathlib.Order.Bounds.Defs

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
5. *(Minimality, Björner–Brenti Prop. 1.5.2)* `inv(w)` is the least number of adjacent
   transpositions that sorts `w` (`inversionCount_isLeast_adjSwaps`); the whole proposition is
   `sorting_color_energy_full_statement`.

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


/-! ## Item (3), minimality: `inv(w)` is the least number of adjacent swaps that sorts `w`

Björner–Brenti, *Combinatorics of Coxeter Groups*, Proposition 1.5.2 (Coxeter length in `Sₙ`
equals the inversion number), proved here for arbitrary finite sequences of naturals.  A
permutation `π ∈ Sₙ` is the sequence `[π 0, …, π (n−1)]`; sorting it is realising `π⁻¹`. -/

/-- The adjacent transposition `sᵢ` acting on positions `i, i+1` of a sequence; it is the
    identity when `i + 1` is not a position. -/
def adjSwap : List ℕ → ℕ → List ℕ
  | a :: b :: xs, 0 => b :: a :: xs
  | a :: xs, n + 1 => a :: adjSwap xs n
  | l, _ => l

/-- Apply the adjacent transpositions `s_{i₁}, s_{i₂}, …` in order. -/
def applySwaps (w : List ℕ) (is : List ℕ) : List ℕ :=
  is.foldl adjSwap w

theorem adjSwap_cons_succ (a : ℕ) (xs : List ℕ) (n : ℕ) :
    adjSwap (a :: xs) (n + 1) = a :: adjSwap xs n := by
  cases xs <;> rfl

theorem adjSwap_perm : ∀ (l : List ℕ) (i : ℕ), (adjSwap l i).Perm l
  | a :: b :: xs, 0 => List.Perm.swap a b xs
  | [], _ => List.Perm.refl _
  | [_], 0 => List.Perm.refl _
  | a :: xs, n + 1 => by rw [adjSwap_cons_succ]; exact (adjSwap_perm xs n).cons a

theorem countInversionsWith_adjSwap (x : ℕ) (l : List ℕ) (i : ℕ) :
    countInversionsWith x (adjSwap l i) = countInversionsWith x l := by
  unfold countInversionsWith
  exact ((adjSwap_perm l i).filter _).length_eq

theorem countInversionsWith_eq_zero_iff (x : ℕ) (l : List ℕ) :
    countInversionsWith x l = 0 ↔ ∀ y ∈ l, x ≤ y := by
  induction l with
  | nil => simp [countInversionsWith]
  | cons y ys ih =>
    rw [countInversionsWith_cons, List.forall_mem_cons, ← ih]
    by_cases h : y < x
    · simp [h]
    · simp [h]; omega

/-- `inv(w) = 0` exactly when `w` is sorted. -/
theorem inversionCount_eq_zero_iff (w : List ℕ) :
    inversionCount w = 0 ↔ w.Pairwise (· ≤ ·) := by
  induction w with
  | nil => simp [inversionCount]
  | cons a xs ih =>
    rw [List.pairwise_cons, ← ih, ← countInversionsWith_eq_zero_iff, inversionCount]
    omega

/-- **One adjacent swap changes `inv` by at most one** (any sequence, any position). -/
theorem inversionCount_le_adjSwap_add_one : ∀ (w : List ℕ) (i : ℕ),
    inversionCount w ≤ inversionCount (adjSwap w i) + 1 ∧
      inversionCount (adjSwap w i) ≤ inversionCount w + 1
  | a :: b :: xs, 0 => by
    simp only [adjSwap, inversionCount, countInversionsWith_cons]
    split_ifs <;> omega
  | [], _ => by simp [adjSwap]
  | [_], 0 => by simp [adjSwap]
  | a :: xs, n + 1 => by
    have ih := inversionCount_le_adjSwap_add_one xs n
    simp only [adjSwap, inversionCount, countInversionsWith_adjSwap]
    omega

/-- **For distinct entries, every adjacent swap changes `inv` by exactly one.** -/
theorem inversionCount_adjSwap_of_nodup : ∀ (w : List ℕ) (i : ℕ), w.Nodup → i + 1 < w.length →
    inversionCount (adjSwap w i) + 1 = inversionCount w ∨
      inversionCount (adjSwap w i) = inversionCount w + 1
  | a :: b :: xs, 0, hnd, _ => by
    have hab : a ≠ b := by
      intro h; subst h; exact (List.nodup_cons.mp hnd).1 (List.mem_cons_self ..)
    simp only [adjSwap, inversionCount, countInversionsWith_cons]
    split_ifs <;> omega
  | [], _, _, h => by simp at h
  | [_], 0, _, h => by simp at h
  | a :: xs, n + 1, hnd, h => by
    have ih := inversionCount_adjSwap_of_nodup xs n (List.nodup_cons.mp hnd).2
      (by simpa using h)
    simp only [adjSwap, inversionCount, countInversionsWith_adjSwap]
    omega

/-- **A sequence with `inv(w) > 0` has an adjacent disordered pair**, whose swap lowers `inv`
    by exactly one. -/
theorem exists_adjSwap_of_inversionCount_ne_zero : ∀ (w : List ℕ), inversionCount w ≠ 0 →
    ∃ i, inversionCount w = inversionCount (adjSwap w i) + 1
  | [], h => by simp [inversionCount] at h
  | a :: xs, h => by
    by_cases hxs : inversionCount xs = 0
    · cases xs with
      | nil => simp [inversionCount, countInversionsWith] at h
      | cons b ys =>
        by_cases hba : b < a
        · exact ⟨0, by simp only [adjSwap]; exact inversionCount_swap_adj hba ys⟩
        · exfalso
          have hsorted := (inversionCount_eq_zero_iff _).mp hxs
          rw [List.pairwise_cons] at hsorted
          have h0 : countInversionsWith a (b :: ys) = 0 := by
            rw [countInversionsWith_eq_zero_iff]
            intro y hy
            rcases List.mem_cons.mp hy with rfl | hy
            · omega
            · have := hsorted.1 y hy; omega
          have hdef : inversionCount (a :: b :: ys) =
              countInversionsWith a (b :: ys) + inversionCount (b :: ys) := rfl
          omega
    · obtain ⟨n, hn⟩ := exists_adjSwap_of_inversionCount_ne_zero xs hxs
      refine ⟨n + 1, ?_⟩
      simp only [adjSwap, inversionCount, countInversionsWith_adjSwap]
      omega

/-- Each swap lowers `inv` by at most one, so `k` swaps leave at least `inv(w) − k`. -/
theorem inversionCount_le_applySwaps_add_length (w : List ℕ) (is : List ℕ) :
    inversionCount w ≤ inversionCount (applySwaps w is) + is.length := by
  induction is generalizing w with
  | nil => simp [applySwaps]
  | cons i is ih =>
    have h1 := (inversionCount_le_adjSwap_add_one w i).1
    have h2 := ih (adjSwap w i)
    simp only [applySwaps, List.foldl_cons, List.length_cons] at h2 ⊢
    omega

/-- Bubble sort: `inv(w)` adjacent swaps suffice to sort `w`. -/
theorem exists_applySwaps_sorted (w : List ℕ) :
    ∃ is : List ℕ, is.length = inversionCount w ∧ (applySwaps w is).Pairwise (· ≤ ·) := by
  induction hk : inversionCount w generalizing w with
  | zero => exact ⟨[], rfl, (inversionCount_eq_zero_iff w).mp hk⟩
  | succ k ih =>
    obtain ⟨i, hi⟩ := exists_adjSwap_of_inversionCount_ne_zero w (by omega)
    obtain ⟨is, hlen, hsort⟩ := ih (adjSwap w i) (by omega)
    exact ⟨i :: is, by simp [hlen], by simpa [applySwaps] using hsort⟩

/-- **Item (3), minimality (Björner–Brenti Prop. 1.5.2).**  The inversion count `inv(w)` is the
    least number of adjacent transpositions whose successive application sorts `w`. -/
theorem inversionCount_isLeast_adjSwaps (w : List ℕ) :
    IsLeast {k | ∃ is : List ℕ, is.length = k ∧ (applySwaps w is).Pairwise (· ≤ ·)}
      (inversionCount w) := by
  refine ⟨exists_applySwaps_sorted w, ?_⟩
  rintro k ⟨is, rfl, hsort⟩
  have h := inversionCount_le_applySwaps_add_length w is
  rw [(inversionCount_eq_zero_iff _).mpr hsort] at h
  omega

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

/-- **`prop:sorting-color-energy`, items 1–3.**  Items 1–2 are `sorting_color_energy_statement`
    (spectral idempotents of the Hecke generator).  Item 3: for every sequence `w` (a permutation
    `π ∈ Sₙ` written as `[π 0, …, π (n−1)]`), `inv(w)` is the least number of adjacent
    transpositions that sorts `w` (Björner–Brenti Prop. 1.5.2), and every sort of that minimal
    length deposits `(#swaps)·(q + q⁻¹) = sortingColorEnergyTotal q w`. -/
theorem sorting_color_energy_full_statement {R A : Type*} [CommRing R] [CommRing A]
    [Algebra R A] (q s : Rˣ) (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R)) (σ : A)
    (hσ : σ * σ = algebraMap R A ((q : R) - ((q⁻¹ : Rˣ) : R)) * σ + 1) :
    (let ep := algebraMap R A ((s⁻¹ : Rˣ) : R) * (σ + algebraMap R A ((q⁻¹ : Rˣ) : R))
     let em := algebraMap R A ((s⁻¹ : Rˣ) : R) * (algebraMap R A (q : R) - σ)
     ep + em = 1 ∧ ep * em = 0 ∧ ep * ep = ep ∧ em * em = em ∧
      σ * ep = algebraMap R A (q : R) * ep ∧
      σ * em = -(algebraMap R A ((q⁻¹ : Rˣ) : R)) * em ∧
      ∀ x y : R, ep * (algebraMap R A x + algebraMap R A y * σ) * em = 0) ∧
    ∀ w : List ℕ,
      IsLeast {k | ∃ is : List ℕ, is.length = k ∧ (applySwaps w is).Pairwise (· ≤ ·)}
        (inversionCount w) ∧
      ∀ is : List ℕ, (applySwaps w is).Pairwise (· ≤ ·) →
        is.length ≤ inversionCount w →
          sortingColorEnergyTotal q w = (is.length : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  refine ⟨sorting_color_energy_statement q s hs σ hσ, fun w => ⟨inversionCount_isLeast_adjSwaps w,
    fun is hsort hle => ?_⟩⟩
  have hge := (inversionCount_isLeast_adjSwaps w).2 ⟨is, rfl, hsort⟩
  have heq : is.length = inversionCount w := le_antisymm hle hge
  rw [sortingColorEnergyTotal, heq]

end QOU.BraidKnot
