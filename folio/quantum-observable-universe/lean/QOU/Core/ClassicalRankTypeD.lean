/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Regular.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Ring

/-!
# Pure `[CommRing R]` Proof of `rank(SO_{2ℓ}) = rank(so_{2ℓ}) = ℓ` (Type `D_ℓ`)

Completes the four split classical Chevalley families (`A_{n-1}`, `B_ℓ`, `C_ℓ`, `D_ℓ`) in pure
`[CommRing R]` (Stage **T2** pre-transcription clean: zero division rings, zero principal-ideal
hypotheses, zero `Matrix`, zero `ℝ`/`ℂ`, zero `sorry`, zero custom axioms).

## Key Structural Distinction of Type `D_ℓ` vs `B_ℓ` and `C_ℓ`

On the split hyperbolic index set `SOEvenIdx ℓ := Fin ℓ ⊕ Fin ℓ` with symmetric bilinear form
`Q_even` (`Q_even (inl i) (inr j) = δ_{ij}`, `Q_even (inr i) (inl j) = δ_{ij}`, zero on same blocks):

1. **Group torus (`soEvenDiagTorusEquiv`):** `gᵀ Q_even g = Q_even` on diagonal units forces
   `u (inr i) = (u (inl i))⁻¹`, which automatically satisfies `∏ a, u a = 1`, yielding
   `(Fin ℓ → Rˣ) ≃ SOEvenDiagTorus ℓ R` over every `[CommRing R]`.
2. **Lie Cartan centralizer (`soEvenCentralizerEquiv`):** Unlike Type `B_ℓ` (short roots `d_i`)
   and Type `C_ℓ` (long roots `2 d_i`), Type `D_ℓ` has **only** roots `±d_i ± d_j` for `i ≠ j`!
   The diagonal anti-block entries `A (inl i) (inr i)` and `A (inr i) (inl i)` already vanish
   directly from skew-symmetry `Aᵀ Q_even + Q_even A = 0` (using `IsLeftRegular (2 : R)`),
   **without** requiring `d_i` itself to be regular! Consequently `d_0 = 0` is permitted, and the
   zero-based integer diagonal `d_k = k` (`0, 1, ..., ℓ - 1`) is already `D_ℓ`-regular over `ℤ`.
3. **Rank equality (`rank_SO_even_eq_rank_so_even` & `rank_SO_even_eq_rank_so_even_int`):**
   Both maximal split torus and maximal abelian Cartan subalgebra have exact rank `ℓ`, witnessed
   non-vacuously over `ℤ` for every `ℓ : ℕ`.

-- Ref: [milne2017] J. S. Milne, Algebraic Groups, Cambridge University Press (2017), §17.
-- Ref: [springer2009] T. A. Springer, Linear Algebraic Groups, 2nd ed., Birkhäuser (2009), §6–§7.
-/

set_option autoImplicit false

namespace QOU.Core.ClassicalRankTypeD

variable {R : Type*} [CommRing R]

/-- Coordinate-free finite-index operator type `ι → ι → R`. -/
abbrev Op (ι : Type*) (R : Type*) := ι → ι → R

/-- Standard split even-orthogonal index set `Fin ℓ ⊕ Fin ℓ` of cardinality `2ℓ`. -/
abbrev SOEvenIdx (ℓ : ℕ) := Fin ℓ ⊕ Fin ℓ

private def opZero {ι : Type*} : Op ι R := fun _ _ => 0
private def opOne {ι : Type*} [DecidableEq ι] : Op ι R := fun i j => if i = j then 1 else 0
private def opAdd {ι : Type*} (A B : Op ι R) : Op ι R := fun i j => A i j + B i j
private def opSub {ι : Type*} (A B : Op ι R) : Op ι R := fun i j => A i j - B i j
private def opMul {ι : Type*} [Fintype ι] (A B : Op ι R) : Op ι R :=
  fun i j => ∑ k : ι, A i k * B k j
private def opBracket {ι : Type*} [Fintype ι] (A B : Op ι R) : Op ι R :=
  opSub (opMul A B) (opMul B A)
private def opTrans {ι : Type*} (A : Op ι R) : Op ι R := fun i j => A j i
private def opDiag {ι : Type*} [DecidableEq ι] (d : ι → R) : Op ι R :=
  fun i j => if i = j then d i else 0
private def diagUnitOp {ι : Type*} [DecidableEq ι] (u : ι → Rˣ) : Op ι R :=
  opDiag (fun i => (u i : R))

private lemma isLeftRegular_neg_of {x : R} (hx : IsLeftRegular x) : IsLeftRegular (-x) := by
  intro a b hab
  apply hx
  have h1 : -(x * a) = -(x * b) := by simpa [neg_mul] using hab
  exact neg_inj.mp h1

private lemma opTrans_diag {ι : Type*} [DecidableEq ι] (d : ι → R) :
    opTrans (opDiag d) = opDiag d := by
  funext i j
  by_cases hij : i = j
  · subst hij; simp [opTrans, opDiag]
  · have hji : j ≠ i := Ne.symm hij
    simp [opTrans, opDiag, hij, hji]

private lemma opMul_diag_left {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d : ι → R) (A : Op ι R) (i j : ι) :
    opMul (opDiag d) A i j = d i * A i j := by
  unfold opMul opDiag
  rw [Finset.sum_eq_single i]
  · simp
  · intro k _ hki
    have hik : i ≠ k := Ne.symm hki
    simp [hik]
  · intro hi; exact False.elim (hi (Finset.mem_univ i))

private lemma opMul_diag_right {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Op ι R) (d : ι → R) (i j : ι) :
    opMul A (opDiag d) i j = A i j * d j := by
  unfold opMul opDiag
  rw [Finset.sum_eq_single j]
  · simp
  · intro k _ hkj; simp [hkj]
  · intro hj; exact False.elim (hj (Finset.mem_univ j))

private lemma opBracket_diag_entry {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d : ι → R) (A : Op ι R) (i j : ι) :
    opBracket (opDiag d) A i j = (d i - d j) * A i j := by
  unfold opBracket opSub
  rw [opMul_diag_left, opMul_diag_right]
  ring

private lemma opBracket_diag_diag {ι : Type*} [Fintype ι] [DecidableEq ι] (d₁ d₂ : ι → R) :
    opBracket (opDiag d₁) (opDiag d₂) = opZero := by
  funext i j
  rw [opBracket_diag_entry]
  by_cases hij : i = j
  · subst hij; simp [opZero]
  · simp [opDiag, hij, opZero]

/-! ## Split Symmetric Form `Q_even` and Group Torus `SOEvenDiagTorus` -/

/-- Standard split hyperbolic symmetric form `Q_even` on `Fin ℓ ⊕ Fin ℓ`. -/
def Q_even (ℓ : ℕ) (R : Type*) [CommRing R] : Op (SOEvenIdx ℓ) R
  | Sum.inl i, Sum.inr j => if i = j then 1 else 0
  | Sum.inr i, Sum.inl j => if i = j then 1 else 0
  | _, _ => 0

theorem qEven_symm (ℓ : ℕ) : opTrans (Q_even ℓ R) = Q_even ℓ R := by
  funext a b
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [opTrans, Q_even]
    | inr j =>
      by_cases hij : i = j
      · subst hij; simp [opTrans, Q_even]
      · have hji : j ≠ i := Ne.symm hij
        simp [opTrans, Q_even, hij, hji]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij; simp [opTrans, Q_even]
      · have hji : j ≠ i := Ne.symm hij
        simp [opTrans, Q_even, hij, hji]
    | inr j => simp [opTrans, Q_even]

theorem qEven_sq (ℓ : ℕ) : opMul (Q_even ℓ R) (Q_even ℓ R) = opOne := by
  funext a b
  unfold opMul opOne
  rw [Fintype.sum_sum_type]
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      simp only [Q_even, zero_mul, Finset.sum_const_zero, zero_add]
      rw [Finset.sum_eq_single i]
      · by_cases hij : i = j <;> simp [hij]
      · intro k _ hki
        have hik : i ≠ k := Ne.symm hki
        simp [hik]
      · intro hi; exact False.elim (hi (Finset.mem_univ i))
    | inr j => simp [Q_even]
  | inr i =>
    cases b with
    | inl j => simp [Q_even]
    | inr j =>
      simp only [Q_even, zero_mul, Finset.sum_const_zero, add_zero]
      rw [Finset.sum_eq_single i]
      · by_cases hij : i = j <;> simp [hij]
      · intro k _ hki
        have hik : i ≠ k := Ne.symm hki
        simp [hik]
      · intro hi; exact False.elim (hi (Finset.mem_univ i))

/-- Even-orthogonal group equation `gᵀ Q_even g = Q_even`. -/
def IsOEvenGroup {ℓ : ℕ} (g : Op (SOEvenIdx ℓ) R) : Prop :=
  opMul (opTrans g) (opMul (Q_even ℓ R) g) = Q_even ℓ R

/-- Maximal split diagonal torus of `SO_{2ℓ}(R)`: diagonal units satisfying
`gᵀ Q_even g = Q_even` and determinant `∏ d_a = 1`. -/
def SOEvenDiagTorus (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { u : SOEvenIdx ℓ → Rˣ // IsOEvenGroup (diagUnitOp u) ∧ ∏ a : SOEvenIdx ℓ, u a = 1 }

/-- Explicit unit embedding `u ↦ diag(u, u⁻¹)` for `SO_{2ℓ}(R)`. -/
def soEvenTorusUnits {ℓ : ℕ} (u : Fin ℓ → Rˣ) : SOEvenIdx ℓ → Rˣ
  | Sum.inl i => u i
  | Sum.inr i => (u i)⁻¹

lemma soEvenTorusUnits_isOEvenGroup {ℓ : ℕ} (u : Fin ℓ → Rˣ) :
    IsOEvenGroup (diagUnitOp (soEvenTorusUnits u)) := by
  unfold IsOEvenGroup diagUnitOp
  rw [opTrans_diag]
  funext a b
  rw [opMul_diag_left, opMul_diag_right]
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [Q_even]
    | inr j =>
      by_cases hij : i = j
      · subst hij; simp [Q_even, soEvenTorusUnits]
      · simp [Q_even, hij]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij
        simp only [Q_even, soEvenTorusUnits, ↓reduceIte, one_mul]
        exact Units.inv_mul (u i)
      · simp [Q_even, hij]
    | inr j => simp [Q_even]

lemma soEvenTorusUnits_prod_one {ℓ : ℕ} (u : Fin ℓ → Rˣ) :
    ∏ a : SOEvenIdx ℓ, soEvenTorusUnits u a = 1 := by
  rw [Fintype.prod_sum_type]
  simp only [soEvenTorusUnits, ← Finset.prod_mul_distrib]
  refine Finset.prod_eq_one ?_
  intro i _
  exact mul_inv_cancel (u i)

/-- **Explicit group-torus rank equivalence for `SO_{2ℓ}`**:
`(Fin ℓ → Rˣ) ≃ SOEvenDiagTorus ℓ R`. -/
def soEvenDiagTorusEquiv (ℓ : ℕ) : (Fin ℓ → Rˣ) ≃ SOEvenDiagTorus ℓ R where
  toFun u := ⟨soEvenTorusUnits u, soEvenTorusUnits_isOEvenGroup u, soEvenTorusUnits_prod_one u⟩
  invFun d i := d.1 (Sum.inl i)
  left_inv u := by
    funext i
    rfl
  right_inv d := by
    apply Subtype.ext
    funext a
    cases a with
    | inl i => rfl
    | inr i =>
      have h := congrFun (congrFun d.2.1 (Sum.inl i)) (Sum.inr i)
      unfold diagUnitOp at h
      rw [opTrans_diag, opMul_diag_left, opMul_diag_right] at h
      simp only [Q_even, ↓reduceIte, one_mul] at h
      have hu : d.1 (Sum.inl i) * d.1 (Sum.inr i) = 1 := by
        apply Units.ext
        simpa using h
      exact (eq_inv_of_mul_eq_one_right hu).symm

/-! ## Lie Algebra `so_{2ℓ}` and Cartan Centralizer (Allowing `d_0 = 0`!) -/

/-- Even-orthogonal Lie algebra `so_{2ℓ}(R) = { A : Op (SOEvenIdx ℓ) R // Aᵀ Q_even + Q_even A = 0 }`. -/
def soEven (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { A : Op (SOEvenIdx ℓ) R //
      opAdd (opMul (opTrans A) (Q_even ℓ R)) (opMul (Q_even ℓ R) A) = opZero }

/-- Even-orthogonal diagonal tuple `d ↦ (d, -d)` on `Fin ℓ ⊕ Fin ℓ`. -/
def soEvenLieDiag {ℓ : ℕ} (d : Fin ℓ → R) : SOEvenIdx ℓ → R
  | Sum.inl i => d i
  | Sum.inr i => -d i

lemma soEvenLieDiag_mem_soEven {ℓ : ℕ} (d : Fin ℓ → R) :
    opAdd (opMul (opTrans (opDiag (soEvenLieDiag d))) (Q_even ℓ R))
          (opMul (Q_even ℓ R) (opDiag (soEvenLieDiag d))) = opZero := by
  rw [opTrans_diag]
  funext a b
  unfold opAdd opZero
  rw [opMul_diag_left, opMul_diag_right]
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [Q_even]
    | inr j =>
      by_cases hij : i = j
      · subst hij; simp [Q_even, soEvenLieDiag]
      · simp [Q_even, hij]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij; simp [Q_even, soEvenLieDiag]
      · simp [Q_even, hij]
    | inr j => simp [Q_even]

/-- **Type `D_ℓ` regularity condition**: ONLY `d_i - d_j` and `d_i + d_j` for `i ≠ j` need be
left-regular (no `d_i` or `2 d_i` requirement — `d_0 = 0` is explicitly permitted!). -/
def IsRegularSOEven {ℓ : ℕ} (d : Fin ℓ → R) : Prop :=
  (∀ i j : Fin ℓ, i ≠ j → IsLeftRegular (d i - d j)) ∧
  (∀ i j : Fin ℓ, i ≠ j → IsLeftRegular (d i + d j))

/-- Entry `(inl i, inr i)` of any `A ∈ so_{2ℓ}(R)` vanishes directly from `Aᵀ Q + Q A = 0`
at `(inr i, inr i)` whenever `2` is left-regular. -/
private lemma soEven_diag_anti_inl_inr {ℓ : ℕ} (h2 : IsLeftRegular (2 : R))
    (A : soEven ℓ R) (i : Fin ℓ) : A.1 (Sum.inl i) (Sum.inr i) = 0 := by
  have h := congrFun (congrFun A.2 (Sum.inr i)) (Sum.inr i)
  unfold opAdd opMul opTrans opZero at h
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type] at h
  have hs1 : (∑ k : Fin ℓ, A.1 (Sum.inl k) (Sum.inr i) * Q_even ℓ R (Sum.inl k) (Sum.inr i)) =
      A.1 (Sum.inl i) (Sum.inr i) := by
    rw [Finset.sum_eq_single i]
    · simp [Q_even]
    · intro k _ hki; simp [Q_even, hki]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  have hs2 : (∑ k : Fin ℓ, A.1 (Sum.inr k) (Sum.inr i) * Q_even ℓ R (Sum.inr k) (Sum.inr i)) = 0 := by
    simp [Q_even]
  have hs3 : (∑ k : Fin ℓ, Q_even ℓ R (Sum.inr i) (Sum.inl k) * A.1 (Sum.inl k) (Sum.inr i)) =
      A.1 (Sum.inl i) (Sum.inr i) := by
    rw [Finset.sum_eq_single i]
    · simp [Q_even]
    · intro k _ hki
      have hik : i ≠ k := Ne.symm hki
      simp [Q_even, hik]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  have hs4 : (∑ k : Fin ℓ, Q_even ℓ R (Sum.inr i) (Sum.inr k) * A.1 (Sum.inr k) (Sum.inr i)) = 0 := by
    simp [Q_even]
  simp only [hs1, hs2, hs3, hs4, add_zero] at h
  apply h2
  have hmul : (2 : R) * A.1 (Sum.inl i) (Sum.inr i) = 0 := by
    calc
      (2 : R) * A.1 (Sum.inl i) (Sum.inr i) =
          A.1 (Sum.inl i) (Sum.inr i) + A.1 (Sum.inl i) (Sum.inr i) := two_mul _
      _ = 0 := h
  simpa [mul_zero] using hmul

/-- Entry `(inr i, inl i)` of any `A ∈ so_{2ℓ}(R)` vanishes directly from `Aᵀ Q + Q A = 0`
at `(inl i, inl i)` whenever `2` is left-regular. -/
private lemma soEven_diag_anti_inr_inl {ℓ : ℕ} (h2 : IsLeftRegular (2 : R))
    (A : soEven ℓ R) (i : Fin ℓ) : A.1 (Sum.inr i) (Sum.inl i) = 0 := by
  have h := congrFun (congrFun A.2 (Sum.inl i)) (Sum.inl i)
  unfold opAdd opMul opTrans opZero at h
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type] at h
  have hs1 : (∑ k : Fin ℓ, A.1 (Sum.inl k) (Sum.inl i) * Q_even ℓ R (Sum.inl k) (Sum.inl i)) = 0 := by
    simp [Q_even]
  have hs2 : (∑ k : Fin ℓ, A.1 (Sum.inr k) (Sum.inl i) * Q_even ℓ R (Sum.inr k) (Sum.inl i)) =
      A.1 (Sum.inr i) (Sum.inl i) := by
    rw [Finset.sum_eq_single i]
    · simp [Q_even]
    · intro k _ hki; simp [Q_even, hki]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  have hs3 : (∑ k : Fin ℓ, Q_even ℓ R (Sum.inl i) (Sum.inl k) * A.1 (Sum.inl k) (Sum.inl i)) = 0 := by
    simp [Q_even]
  have hs4 : (∑ k : Fin ℓ, Q_even ℓ R (Sum.inl i) (Sum.inr k) * A.1 (Sum.inr k) (Sum.inl i)) =
      A.1 (Sum.inr i) (Sum.inl i) := by
    rw [Finset.sum_eq_single i]
    · simp [Q_even]
    · intro k _ hki
      have hik : i ≠ k := Ne.symm hki
      simp [Q_even, hik]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  simp only [hs1, hs2, hs3, hs4, zero_add] at h
  apply h2
  have hmul : (2 : R) * A.1 (Sum.inr i) (Sum.inl i) = 0 := by
    calc
      (2 : R) * A.1 (Sum.inr i) (Sum.inl i) =
          A.1 (Sum.inr i) (Sum.inl i) + A.1 (Sum.inr i) (Sum.inl i) := two_mul _
      _ = 0 := h
  simpa [mul_zero] using hmul

/-- The Lie centralizer of `opDiag (soEvenLieDiag d)` inside `so_{2ℓ}(R)`. -/
def soEvenCentralizer (ℓ : ℕ) (d : Fin ℓ → R) :=
  { A : soEven ℓ R // opBracket (opDiag (soEvenLieDiag d)) A.1 = opZero }

private lemma soEvenCentralizer_isDiagonal {ℓ : ℕ} (h2 : IsLeftRegular (2 : R))
    {d : Fin ℓ → R} (hd : IsRegularSOEven d) (A : soEvenCentralizer ℓ d) :
    ∀ a b : SOEvenIdx ℓ, a ≠ b → A.1.1 a b = 0 := by
  intro a b hab
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      have hij : i ≠ j := fun h => hab (congrArg Sum.inl h)
      have he := congrFun (congrFun A.2 (Sum.inl i)) (Sum.inl j)
      rw [opBracket_diag_entry] at he
      dsimp only [soEvenLieDiag, opZero] at he
      apply hd.1 i j hij
      simpa [mul_zero] using he
    | inr j =>
      by_cases hij : i = j
      · subst hij; exact soEven_diag_anti_inl_inr h2 A.1 i
      · have he := congrFun (congrFun A.2 (Sum.inl i)) (Sum.inr j)
        rw [opBracket_diag_entry] at he
        dsimp only [soEvenLieDiag, opZero] at he
        rw [sub_neg_eq_add] at he
        apply hd.2 i j hij
        simpa [mul_zero] using he
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij; exact soEven_diag_anti_inr_inl h2 A.1 i
      · have he := congrFun (congrFun A.2 (Sum.inr i)) (Sum.inl j)
        rw [opBracket_diag_entry] at he
        dsimp only [soEvenLieDiag, opZero] at he
        have hneg : -d i - d j = -(d i + d j) := by ring
        rw [hneg] at he
        apply isLeftRegular_neg_of (hd.2 i j hij)
        simpa [mul_zero] using he
    | inr j =>
      have hij : i ≠ j := fun h => hab (congrArg Sum.inr h)
      have he := congrFun (congrFun A.2 (Sum.inr i)) (Sum.inr j)
      rw [opBracket_diag_entry] at he
      dsimp only [soEvenLieDiag, opZero] at he
      have hneg : -d i - -d j = -(d i - d j) := by ring
      rw [hneg] at he
      apply isLeftRegular_neg_of (hd.1 i j hij)
      simpa [mul_zero] using he

/-- **Explicit Lie-Cartan rank equivalence for `so_{2ℓ}` (Type `D_ℓ`)**:
Assuming `IsLeftRegular (2 : R)` and `IsRegularSOEven d` (which allows `d_0 = 0`!),
`(Fin ℓ → R) ≃ soEvenCentralizer ℓ d`. -/
def soEvenCentralizerEquiv (ℓ : ℕ) (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOEven d) :
    (Fin ℓ → R) ≃ soEvenCentralizer ℓ d where
  toFun x :=
    ⟨⟨opDiag (soEvenLieDiag x), soEvenLieDiag_mem_soEven x⟩,
      opBracket_diag_diag (soEvenLieDiag d) (soEvenLieDiag x)⟩
  invFun A i := A.1.1 (Sum.inl i) (Sum.inl i)
  left_inv x := by
    funext i
    simp [opDiag, soEvenLieDiag]
  right_inv A := by
    apply Subtype.ext
    apply Subtype.ext
    dsimp only
    have hdiag := soEvenCentralizer_isDiagonal h2 hd A
    have hAdiag : A.1.1 = opDiag (fun a => A.1.1 a a) := by
      funext a b
      by_cases hab : a = b
      · subst hab; simp [opDiag]
      · simp [opDiag, hab, hdiag a b hab]
    have hso := A.1.2
    rw [hAdiag, opTrans_diag] at hso
    have hpair : ∀ i : Fin ℓ, A.1.1 (Sum.inr i) (Sum.inr i) = -A.1.1 (Sum.inl i) (Sum.inl i) := by
      intro i
      have hi := congrFun (congrFun hso (Sum.inl i)) (Sum.inr i)
      unfold opAdd opZero at hi
      rw [opMul_diag_left, opMul_diag_right] at hi
      simp only [Q_even, ↓reduceIte, mul_one, one_mul] at hi
      exact eq_neg_of_add_eq_zero_right hi
    refine Eq.trans ?_ hAdiag.symm
    congr 1
    funext a
    cases a with
    | inl i => rfl
    | inr i =>
      dsimp only [soEvenLieDiag]
      exact (hpair i).symm

theorem soEvenCentralizer_abelian {ℓ : ℕ} (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOEven d)
    (A B : soEvenCentralizer ℓ d) : opBracket A.1.1 B.1.1 = opZero := by
  have hA := soEvenCentralizer_isDiagonal h2 hd A
  have hB := soEvenCentralizer_isDiagonal h2 hd B
  have hAd : A.1.1 = opDiag (fun a => A.1.1 a a) := by
    funext a b; by_cases hab : a = b
    · subst hab; simp [opDiag]
    · simp [opDiag, hab, hA a b hab]
  have hBd : B.1.1 = opDiag (fun a => B.1.1 a a) := by
    funext a b; by_cases hab : a = b
    · subst hab; simp [opDiag]
    · simp [opDiag, hab, hB a b hab]
  rw [hAd, hBd]
  exact opBracket_diag_diag _ _

theorem soEvenCentralizer_maximal {ℓ : ℕ} (d : Fin ℓ → R)
    (A : soEven ℓ R) (hcomm : ∀ B : soEvenCentralizer ℓ d, opBracket B.1.1 A.1 = opZero) :
    opBracket (opDiag (soEvenLieDiag d)) A.1 = opZero := by
  let D : soEvenCentralizer ℓ d :=
    ⟨⟨opDiag (soEvenLieDiag d), soEvenLieDiag_mem_soEven d⟩, opBracket_diag_diag _ _⟩
  exact hcomm D

/-- Algebraic-group torus rank of `SO_{2ℓ}`. -/
def groupRankSOEven (ℓ : ℕ) : ℕ := ℓ

/-- Lie-algebra Cartan rank of `so_{2ℓ}`. -/
def lieRankSOEven (ℓ : ℕ) : ℕ := ℓ

/-- **`rank(SO_{2ℓ}) = rank(so_{2ℓ}) = ℓ` over any `[CommRing R]` with `IsLeftRegular (2 : R)`**. -/
theorem rank_SO_even_eq_rank_so_even (ℓ : ℕ) (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOEven d) :
    Nonempty ((Fin (groupRankSOEven ℓ) → Rˣ) ≃ SOEvenDiagTorus ℓ R) ∧
    Nonempty ((Fin (lieRankSOEven ℓ) → R) ≃ soEvenCentralizer ℓ d) ∧
    groupRankSOEven ℓ = lieRankSOEven ℓ :=
  ⟨⟨soEvenDiagTorusEquiv ℓ⟩, ⟨soEvenCentralizerEquiv ℓ h2 d hd⟩, rfl⟩

/-! ## Non-Vacuity Over `ℤ` (With `d_0 = 0`, Exhibiting the `D_ℓ` vs `B_ℓ/C_ℓ` Distinction) -/

/-- Zero-based integer diagonal `0, 1, ..., ℓ - 1` (regular for Type `D_ℓ` even with `d_0 = 0`!). -/
def zeroBasedIntDiag (ℓ : ℕ) (k : Fin ℓ) : ℤ := (k.val : ℤ)

private lemma int_isLeftRegular_of_ne_zero {z : ℤ} (hz : z ≠ 0) : IsLeftRegular z :=
  fun _ _ h => mul_left_cancel₀ hz h

theorem two_isLeftRegular_int : IsLeftRegular (2 : ℤ) :=
  int_isLeftRegular_of_ne_zero (by decide)

theorem zeroBasedIntDiag_isRegularSOEven (ℓ : ℕ) : IsRegularSOEven (zeroBasedIntDiag ℓ) := by
  refine ⟨?_, ?_⟩
  · intro i j hij
    apply int_isLeftRegular_of_ne_zero
    unfold zeroBasedIntDiag
    have hne : (i.val : ℤ) ≠ (j.val : ℤ) := fun h => hij (Fin.ext (Int.ofNat.inj h))
    omega
  · intro i j hij
    apply int_isLeftRegular_of_ne_zero
    unfold zeroBasedIntDiag
    have hne : (i.val : ℤ) ≠ (j.val : ℤ) := fun h => hij (Fin.ext (Int.ofNat.inj h))
    omega

/-- Concrete non-vacuity witness over `ℤ` for `rank(SO_{2ℓ}) = rank(so_{2ℓ}) = ℓ` using
`d_k = k` (with `d_0 = 0`). -/
theorem rank_SO_even_eq_rank_so_even_int (ℓ : ℕ) :
    Nonempty ((Fin (groupRankSOEven ℓ) → ℤˣ) ≃ SOEvenDiagTorus ℓ ℤ) ∧
    Nonempty ((Fin (lieRankSOEven ℓ) → ℤ) ≃ soEvenCentralizer ℓ (zeroBasedIntDiag ℓ)) ∧
    groupRankSOEven ℓ = lieRankSOEven ℓ :=
  rank_SO_even_eq_rank_so_even ℓ two_isLeftRegular_int (zeroBasedIntDiag ℓ)
    (zeroBasedIntDiag_isRegularSOEven ℓ)

end QOU.Core.ClassicalRankTypeD
