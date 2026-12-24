/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Regular.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Pure `[CommRing R]` Proof of `rank G = rank Lie(G)` for `SL_n`, `Sp_{2ℓ}`, and `SO_{2ℓ+1}`

Ring-first (`{R : Type*} [CommRing R]`, zero division rings, zero principal-ideal hypotheses,
zero real/complex scalars, zero `sorry`, zero custom axioms) proof of `rank G = rank Lie(G)`
for the three split classical Chevalley families `A_{n-1}` (`SL_n`), `C_ℓ` (`Sp_{2ℓ}`), and
`B_ℓ` (`SO_{2ℓ+1}`), together with the Cayley–Hamilton / Lagrange interpolation cyclic-generation
theorem for regular-diagonal commutants.

## Architecture

1. **Coordinate-free function operator algebra (`Op ι R := ι → ι → R`)**:
   - Multiplication `opMul`, commutator `opBracket`, transpose `opTrans`, trace `opTrace`,
     diagonal `opDiag`, elementary unit `opSingle`, and polynomial evaluation `opEvalPoly`.
   - **Regular-diagonal commutant (`commutes_with_regular_diag_iff`,
     `mul_commutes_with_regular_diag_iff`)**: whenever `∀ i ≠ j, IsLeftRegular (d i - d j)`,
     the additive Lie centralizer and multiplicative group centralizer of `opDiag d` coincide
     with the diagonal subalgebra `IsDiagonal A`, which is maximal abelian.
   - **Cayley–Hamilton & Lagrange cyclic generation (`cayley_hamilton_diag`,
     `opEvalPoly_lagrangePoly_eq_single`, `commutant_eq_poly_span_of_unit_diffs`)**: whenever
     `∀ i ≠ j, IsUnit (d i - d j)`, the explicit Lagrange polynomials `L_i(X)` of degree
     `≤ |ι| - 1` evaluate to the orthogonal diagonal idempotents `L_i(D) = E_{ii}`, while
     `∏_j (D - d_j I) = 0`, proving `A ∈ Comm(D) ↔ A = ∑_i A_{ii} L_i(D) ∈ R[D]` of degree
     `< |ι|`.
2. **Type `A_{n-1}` (`SL_n` / `sl_n`, `1 ≤ n`)**:
   - Group maximal split torus `SLDiagTorus n R ≃ (Fin (n - 1) → Rˣ)` (`slDiagTorusEquiv`).
   - Regular-diagonal Lie centralizer `slCentralizer n d ≃ (Fin (n - 1) → R)` via simple coroots
     `h_k = E_{k,k} - E_{k+1,k+1}` (`slCentralizerEquiv`), maximal abelian of rank `n - 1`.
   - `rank_SL_eq_rank_sl`: both torus and Cartan subalgebra have explicit rank `n - 1`.
3. **Type `C_ℓ` (`Sp_{2ℓ}` / `sp_{2ℓ}` on `Fin ℓ ⊕ Fin ℓ`)**:
   - Split symplectic form `J_sp`; `gᵀ J g = J` forces `diag(u, u⁻¹)` (`spDiagTorusEquiv`).
   - Regular-diagonal Lie centralizer `spCentralizer ℓ d ≃ (Fin ℓ → R)` (`spCentralizerEquiv`),
     maximal abelian of rank `ℓ`.
   - `rank_Sp_eq_rank_sp`: both torus and Cartan subalgebra have explicit rank `ℓ`.
4. **Type `B_ℓ` (`SO_{2ℓ+1}` / `so_{2ℓ+1}` on `Option (Fin ℓ ⊕ Fin ℓ)`)**:
   - Split symmetric bilinear form `Q_so` (no `√(-1)` required over any `[CommRing R]`);
     `gᵀ Q g = Q` with `∏ d_a = 1` forces `diag(1, u, u⁻¹)` (`soDiagTorusEquiv`).
   - Assuming `IsLeftRegular (2 : R)` and regular `d`, `soOddCentralizer ℓ d ≃ (Fin ℓ → R)`
     (`soOddCentralizerEquiv`), maximal abelian of rank `ℓ`.
   - `rank_SO_odd_eq_rank_so_odd`: both torus and Cartan subalgebra have explicit rank `ℓ`.
5. **Non-vacuity over `ℤ`**:
   - Explicit concrete integer regular diagonals `slIntDiag n` (`k ↦ 2k - (n - 1)`, trace `0`)
     and `posIntDiag ℓ` (`k ↦ k + 1`), plus `fin2IntDiag` (`0, 1`) with unit differences `±1`,
     proving every theorem is inhabited over `ℤ`.

-- Ref: [milne2017] J. S. Milne, Algebraic Groups, Cambridge University Press (2017), §17.
-- Ref: [springer2009] T. A. Springer, Linear Algebraic Groups, 2nd ed., Birkhäuser (2009), §6–§7.
-/

set_option autoImplicit false

namespace QOU.Core.ClassicalRankCommRing

/-! ## Section 1: Function Operator Algebra, Regular Commutant, and Lagrange / Cayley–Hamilton -/

/-- Coordinate-free finite-index operator type `ι → ι → R` over any commutative ring `R`. -/
abbrev Op (ι : Type*) (R : Type*) := ι → ι → R

section OpAlgebra

variable {ι : Type*} {R : Type*} [CommRing R]

/-- Zero operator. -/
def opZero : Op ι R := fun _ _ => 0

/-- Identity operator. -/
def opOne [DecidableEq ι] : Op ι R := fun i j => if i = j then 1 else 0

/-- Operator addition. -/
def opAdd (A B : Op ι R) : Op ι R := fun i j => A i j + B i j

/-- Operator subtraction. -/
def opSub (A B : Op ι R) : Op ι R := fun i j => A i j - B i j

/-- Operator negation. -/
def opNeg (A : Op ι R) : Op ι R := fun i j => -A i j

/-- Scalar multiplication on operators. -/
def opSmul (c : R) (A : Op ι R) : Op ι R := fun i j => c * A i j

/-- Finite sum of operators indexed by a finset. -/
def opFinsetSum {α : Type*} (s : Finset α) (f : α → Op ι R) : Op ι R :=
  fun i j => ∑ a ∈ s, f a i j

/-- Operator composition / multiplication over a finite index type. -/
def opMul [Fintype ι] (A B : Op ι R) : Op ι R :=
  fun i j => ∑ k : ι, A i k * B k j

/-- Lie commutator `[A, B] = A B - B A`. -/
def opBracket [Fintype ι] (A B : Op ι R) : Op ι R :=
  opSub (opMul A B) (opMul B A)

/-- Operator transpose. -/
def opTrans (A : Op ι R) : Op ι R := fun i j => A j i

/-- Operator trace `∑_i A i i`. -/
def opTrace [Fintype ι] (A : Op ι R) : R := ∑ i : ι, A i i

/-- Diagonal operator `diag(d)`. -/
def opDiag [DecidableEq ι] (d : ι → R) : Op ι R :=
  fun i j => if i = j then d i else 0

/-- Single-entry operator `c · E_{i,j}`. -/
def opSingle [DecidableEq ι] (i j : ι) (c : R) : Op ι R :=
  fun a b => if a = i ∧ b = j then c else 0

/-- Non-negative powers `A ^ k` under `opMul`. -/
def opPow [Fintype ι] [DecidableEq ι] (A : Op ι R) : ℕ → Op ι R
  | 0 => opOne
  | k + 1 => opMul (opPow A k) A

/-- Predicate that `A` vanishes off the diagonal. -/
def IsDiagonal (A : Op ι R) : Prop :=
  ∀ i j : ι, i ≠ j → A i j = 0

/-- Regularity of a diagonal tuple `d`: every off-diagonal difference `d i - d j` is left-regular. -/
def IsRegularDiag (d : ι → R) : Prop :=
  ∀ i j : ι, i ≠ j → IsLeftRegular (d i - d j)

lemma isLeftRegular_neg_of {x : R} (hx : IsLeftRegular x) : IsLeftRegular (-x) := by
  intro a b hab
  apply hx
  have h1 : -(x * a) = -(x * b) := by
    simpa [neg_mul] using hab
  exact neg_inj.mp h1

lemma opDiag_apply_self [DecidableEq ι] (d : ι → R) (i : ι) :
    opDiag d i i = d i := by
  simp [opDiag]

lemma opDiag_apply_ne [DecidableEq ι] (d : ι → R) {i j : ι} (hij : i ≠ j) :
    opDiag d i j = 0 := by
  simp [opDiag, hij]

lemma isDiagonal_opDiag [DecidableEq ι] (d : ι → R) : IsDiagonal (opDiag d) := by
  intro i j hij
  exact opDiag_apply_ne d hij

lemma opDiag_eq_of_isDiagonal [DecidableEq ι] {A : Op ι R} (hA : IsDiagonal A) :
    A = opDiag (fun i => A i i) := by
  funext i j
  by_cases hij : i = j
  · subst hij; simp [opDiag]
  · simp [opDiag, hij, hA i j hij]

lemma opDiag_injective [DecidableEq ι] {d₁ d₂ : ι → R} (h : opDiag d₁ = opDiag d₂) :
    d₁ = d₂ := by
  funext i
  have hi := congrFun (congrFun h i) i
  simpa [opDiag] using hi

lemma opTrans_diag [DecidableEq ι] (d : ι → R) :
    opTrans (opDiag d) = opDiag d := by
  funext i j
  by_cases hij : i = j
  · subst hij; simp [opTrans, opDiag]
  · have hji : j ≠ i := Ne.symm hij
    simp [opTrans, opDiag, hij, hji]

lemma opMul_diag_left [Fintype ι] [DecidableEq ι] (d : ι → R) (A : Op ι R) (i j : ι) :
    opMul (opDiag d) A i j = d i * A i j := by
  unfold opMul opDiag
  rw [Finset.sum_eq_single i]
  · simp
  · intro k _ hki
    have hik : i ≠ k := Ne.symm hki
    simp [hik]
  · intro hi
    exact False.elim (hi (Finset.mem_univ i))

lemma opMul_diag_right [Fintype ι] [DecidableEq ι] (A : Op ι R) (d : ι → R) (i j : ι) :
    opMul A (opDiag d) i j = A i j * d j := by
  unfold opMul opDiag
  rw [Finset.sum_eq_single j]
  · simp
  · intro k _ hkj
    simp [hkj]
  · intro hj
    exact False.elim (hj (Finset.mem_univ j))

lemma opMul_diag_diag [Fintype ι] [DecidableEq ι] (d₁ d₂ : ι → R) :
    opMul (opDiag d₁) (opDiag d₂) = opDiag (fun i => d₁ i * d₂ i) := by
  funext i j
  rw [opMul_diag_left]
  by_cases hij : i = j
  · subst hij; simp [opDiag]
  · simp [opDiag, hij]

lemma opPow_diag [Fintype ι] [DecidableEq ι] (d : ι → R) (k : ℕ) :
    opPow (opDiag d) k = opDiag (fun i => d i ^ k) := by
  induction k with
  | zero =>
    funext i j
    by_cases hij : i = j
    · subst hij; simp [opPow, opOne, opDiag]
    · simp [opPow, opOne, opDiag, hij]
  | succ k ih =>
    simp only [opPow, ih, opMul_diag_diag, pow_succ]

lemma opTrace_opDiag [Fintype ι] [DecidableEq ι] (d : ι → R) :
    opTrace (opDiag d) = ∑ i : ι, d i := by
  unfold opTrace
  refine Finset.sum_congr rfl ?_
  intro i _
  simp [opDiag]

lemma opBracket_eq_zero_iff_comm [Fintype ι] (A B : Op ι R) :
    opBracket A B = opZero ↔ opMul A B = opMul B A := by
  constructor
  · intro h
    funext i j
    have hij : opMul A B i j - opMul B A i j = 0 := congrFun (congrFun h i) j
    exact sub_eq_zero.mp hij
  · intro h
    funext i j
    change opMul A B i j - opMul B A i j = 0
    rw [h, sub_self]

/-- **Diagonal commutator entry formula**: `([diag(d), A])_{ij} = (d_i - d_j) A_{ij}`. -/
theorem opBracket_diag_entry [Fintype ι] [DecidableEq ι] (d : ι → R) (A : Op ι R) (i j : ι) :
    opBracket (opDiag d) A i j = (d i - d j) * A i j := by
  unfold opBracket opSub
  rw [opMul_diag_left, opMul_diag_right]
  ring

lemma opBracket_diag_diag [Fintype ι] [DecidableEq ι] (d₁ d₂ : ι → R) :
    opBracket (opDiag d₁) (opDiag d₂) = opZero := by
  funext i j
  rw [opBracket_diag_entry]
  by_cases hij : i = j
  · subst hij; simp [opZero]
  · simp [opDiag, hij, opZero]

lemma opBracket_antisymm [Fintype ι] (A B : Op ι R) :
    opBracket A B = opNeg (opBracket B A) := by
  funext i j
  unfold opBracket opSub opNeg
  ring

/-- **Regular-diagonal Lie commutant theorem (pure `[CommRing R]`)**:
If every off-diagonal difference `d i - d j` is left-regular, then `[diag(d), A] = 0`
if and only if `A` is diagonal. -/
theorem commutes_with_regular_diag_iff [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hd : IsRegularDiag d) (A : Op ι R) :
    opBracket (opDiag d) A = opZero ↔ IsDiagonal A := by
  constructor
  · intro h i j hij
    have he : (d i - d j) * A i j = 0 := by
      have h0 := congrFun (congrFun h i) j
      rwa [opBracket_diag_entry] at h0
    apply hd i j hij
    simpa [mul_zero] using he
  · intro hA
    funext i j
    rw [opBracket_diag_entry]
    by_cases hij : i = j
    · subst hij; simp [opZero]
    · simp [hA i j hij, opZero]

/-- **Regular-diagonal multiplicative commutant theorem (group side, pure `[CommRing R]`)**:
For regular `d`, `diag(d) · A = A · diag(d)` if and only if `A` is diagonal. -/
theorem mul_commutes_with_regular_diag_iff [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hd : IsRegularDiag d) (A : Op ι R) :
    opMul (opDiag d) A = opMul A (opDiag d) ↔ IsDiagonal A := by
  rw [← opBracket_eq_zero_iff_comm]
  exact commutes_with_regular_diag_iff hd A

/-- Any two operators commuting with a regular diagonal operator commute with each other. -/
theorem commutant_regular_diag_abelian [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hd : IsRegularDiag d) {A B : Op ι R}
    (hA : opBracket (opDiag d) A = opZero) (hB : opBracket (opDiag d) B = opZero) :
    opBracket A B = opZero := by
  have hAd : IsDiagonal A := (commutes_with_regular_diag_iff hd A).mp hA
  have hBd : IsDiagonal B := (commutes_with_regular_diag_iff hd B).mp hB
  rw [opDiag_eq_of_isDiagonal hAd, opDiag_eq_of_isDiagonal hBd]
  exact opBracket_diag_diag _ _

/-- The diagonal subalgebra is self-centralizing whenever a regular diagonal exists. -/
theorem regular_diag_self_centralizing [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hd : IsRegularDiag d) {A : Op ι R}
    (h : ∀ B : Op ι R, IsDiagonal B → opBracket B A = opZero) :
    IsDiagonal A :=
  (commutes_with_regular_diag_iff hd A).mp (h (opDiag d) (isDiagonal_opDiag d))

/-! ### Polynomial Evaluation, Cayley–Hamilton, and Lagrange Cyclic Generation -/

/-- Evaluate a polynomial `p ∈ R[X]` at an operator `A : Op ι R`:
`opEvalPoly p A = ∑_{k ∈ supp(p)} coeff_k(p) · A^k`. -/
noncomputable def opEvalPoly [Fintype ι] [DecidableEq ι]
    (p : Polynomial R) (A : Op ι R) : Op ι R :=
  opFinsetSum p.support (fun k => opSmul (p.coeff k) (opPow A k))

/-- On a diagonal operator `diag(d)`, polynomial evaluation acts entrywise by `Polynomial.eval`. -/
theorem opEvalPoly_diag [Fintype ι] [DecidableEq ι] (p : Polynomial R) (d : ι → R) :
    opEvalPoly p (opDiag d) = opDiag (fun i => p.eval (d i)) := by
  funext i j
  unfold opEvalPoly opFinsetSum opSmul
  dsimp only
  by_cases hij : i = j
  · subst hij
    rw [opDiag_apply_self, Polynomial.eval_eq_sum, Polynomial.sum_def]
    refine Finset.sum_congr rfl ?_
    intro k _
    rw [opPow_diag, opDiag_apply_self]
  · rw [opDiag_apply_ne _ hij]
    refine Finset.sum_eq_zero ?_
    intro k _
    rw [opPow_diag, opDiag_apply_ne _ hij, mul_zero]

lemma opEvalPoly_add [Fintype ι] [DecidableEq ι] (p q : Polynomial R) (d : ι → R) :
    opEvalPoly (p + q) (opDiag d) = opAdd (opEvalPoly p (opDiag d)) (opEvalPoly q (opDiag d)) := by
  rw [opEvalPoly_diag, opEvalPoly_diag, opEvalPoly_diag]
  funext i j
  by_cases hij : i = j
  · subst hij; simp [opAdd, opDiag, Polynomial.eval_add]
  · simp [opAdd, opDiag, hij]

lemma opEvalPoly_mul [Fintype ι] [DecidableEq ι] (p q : Polynomial R) (d : ι → R) :
    opEvalPoly (p * q) (opDiag d) = opMul (opEvalPoly p (opDiag d)) (opEvalPoly q (opDiag d)) := by
  rw [opEvalPoly_diag, opEvalPoly_diag, opEvalPoly_diag, opMul_diag_diag]
  funext i j
  by_cases hij : i = j
  · subst hij; simp [opDiag, Polynomial.eval_mul]
  · simp [opDiag, hij]

/-- Characteristic polynomial `∏_{j : ι} (X - d_j)` of `opDiag d`. -/
noncomputable def diagCharPoly [Fintype ι] (d : ι → R) : Polynomial R :=
  ∏ j : ι, (Polynomial.X - Polynomial.C (d j))

/-- **Cayley–Hamilton for `opDiag d`**: `diagCharPoly d` annihilates `opDiag d` over any `[CommRing R]`. -/
theorem cayley_hamilton_diag [Fintype ι] [DecidableEq ι] (d : ι → R) :
    opEvalPoly (diagCharPoly d) (opDiag d) = opZero := by
  rw [opEvalPoly_diag]
  funext i j
  by_cases hij : i = j
  · subst hij
    rw [opDiag_apply_self]
    unfold diagCharPoly
    rw [Polynomial.eval_prod]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp)
  · simp [opDiag, hij, opZero]

/-- Explicit Lagrange interpolation polynomial `L_i(X) = ∏_{j ≠ i} (d_i - d_j)⁻¹ (X - d_j)`
over any `[CommRing R]` where off-diagonal differences `d_i - d_j` are units. -/
noncomputable def lagrangePoly [Fintype ι] [DecidableEq ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (i : ι) : Polynomial R :=
  ∏ j ∈ Finset.univ.erase i,
    (Polynomial.C (if hij : i = j then (1 : R) else ((hunit i j hij).unit⁻¹).val) *
      (Polynomial.X - Polynomial.C (d j)))

theorem lagrangePoly_eval_self [Fintype ι] [DecidableEq ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (i : ι) :
    (lagrangePoly d hunit i).eval (d i) = 1 := by
  unfold lagrangePoly
  rw [Polynomial.eval_prod]
  refine Finset.prod_eq_one ?_
  intro j hj
  have hij : i ≠ j := Ne.symm (Finset.ne_of_mem_erase hj)
  simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_sub, Polynomial.eval_X,
    dif_neg hij]
  have hinv : ((hunit i j hij).unit⁻¹).val * ((hunit i j hij).unit).val = 1 :=
    Units.inv_mul (hunit i j hij).unit
  rwa [IsUnit.unit_spec] at hinv

theorem lagrangePoly_eval_ne [Fintype ι] [DecidableEq ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) {i k : ι} (hik : i ≠ k) :
    (lagrangePoly d hunit i).eval (d k) = 0 := by
  unfold lagrangePoly
  rw [Polynomial.eval_prod]
  refine Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨Ne.symm hik, Finset.mem_univ k⟩) ?_
  simp

theorem lagrangePoly_natDegree_le [Fintype ι] [DecidableEq ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (i : ι) :
    (lagrangePoly d hunit i).natDegree ≤ Fintype.card ι - 1 := by
  unfold lagrangePoly
  calc
    (∏ j ∈ Finset.univ.erase i,
        (Polynomial.C (if hij : i = j then (1 : R) else ((hunit i j hij).unit⁻¹).val) *
          (Polynomial.X - Polynomial.C (d j)))).natDegree
      ≤ ∑ j ∈ Finset.univ.erase i,
          (Polynomial.C (if hij : i = j then (1 : R) else ((hunit i j hij).unit⁻¹).val) *
            (Polynomial.X - Polynomial.C (d j))).natDegree :=
        Polynomial.natDegree_prod_le _ _
    _ ≤ ∑ _j ∈ Finset.univ.erase i, 1 := by
        refine Finset.sum_le_sum ?_
        intro j _
        calc
          (Polynomial.C _ * (Polynomial.X - Polynomial.C (d j))).natDegree
            ≤ (Polynomial.X - Polynomial.C (d j)).natDegree := Polynomial.natDegree_C_mul_le _ _
          _ ≤ 1 := Polynomial.natDegree_X_sub_C_le (d j)
    _ = (Finset.univ.erase i).card := by simp
    _ = Fintype.card ι - 1 := by
        rw [Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ]

theorem lagrangePoly_natDegree_lt [Fintype ι] [DecidableEq ι] [Nonempty ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (i : ι) :
    (lagrangePoly d hunit i).natDegree < Fintype.card ι := by
  have hpos : 0 < Fintype.card ι := Fintype.card_pos
  have hle := lagrangePoly_natDegree_le d hunit i
  omega

/-- Each Lagrange polynomial `L_i(X)` evaluates at `D = opDiag d` to the idempotent `E_{ii}`. -/
theorem opEvalPoly_lagrangePoly_eq_single [Fintype ι] [DecidableEq ι] (d : ι → R)
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (i : ι) :
    opEvalPoly (lagrangePoly d hunit i) (opDiag d) = opSingle i i 1 := by
  rw [opEvalPoly_diag]
  funext a b
  by_cases hab : a = b
  · subst hab
    rw [opDiag_apply_self]
    by_cases hai : a = i
    · subst hai
      simp [opSingle, lagrangePoly_eval_self]
    · simp [opSingle, hai, lagrangePoly_eval_ne d hunit (Ne.symm hai)]
  · rw [opDiag_apply_ne _ hab]
    unfold opSingle
    split_ifs with h
    · exact False.elim (hab (h.1.trans h.2.symm))
    · rfl

lemma isRegularDiag_of_unit_diffs {d : ι → R}
    (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) : IsRegularDiag d :=
  fun i j hij => (hunit i j hij).isRegular.left

/-- **Cayley–Hamilton / Lagrange Cyclic Generation Theorem (pure `[CommRing R]`)**:
Whenever `∀ i ≠ j, IsUnit (d i - d j)`, the entire commutant of `D = opDiag d` coincides with
the polynomial subalgebra `R[D]` of degree `≤ |ι| - 1` (bypassing PID/field structure completely):
`[D, A] = 0 ↔ ∃ p ∈ R[X], deg(p) ≤ |ι| - 1 ∧ A = p(D)`. -/
theorem commutant_eq_poly_span_of_unit_diffs [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) (A : Op ι R) :
    opBracket (opDiag d) A = opZero ↔
      ∃ p : Polynomial R, p.natDegree ≤ Fintype.card ι - 1 ∧ A = opEvalPoly p (opDiag d) := by
  constructor
  · intro hcomm
    have hdiag : IsDiagonal A :=
      (commutes_with_regular_diag_iff (isRegularDiag_of_unit_diffs hunit) A).mp hcomm
    refine ⟨∑ i : ι, Polynomial.C (A i i) * lagrangePoly d hunit i, ?_, ?_⟩
    · refine (Polynomial.natDegree_sum_le _ _).trans ?_
      rw [Finset.fold_max_le]
      refine ⟨Nat.zero_le _, ?_⟩
      intro i _
      exact (Polynomial.natDegree_C_mul_le _ _).trans (lagrangePoly_natDegree_le d hunit i)
    · calc
        A = opDiag (fun k => A k k) := opDiag_eq_of_isDiagonal hdiag
        _ = opDiag (fun k => (∑ i : ι, Polynomial.C (A i i) * lagrangePoly d hunit i).eval (d k)) := by
            congr 1
            funext k
            rw [Polynomial.eval_finset_sum]
            rw [Finset.sum_eq_single k]
            · simp [lagrangePoly_eval_self]
            · intro i _ hik
              simp [lagrangePoly_eval_ne d hunit hik]
            · intro hk
              exact False.elim (hk (Finset.mem_univ k))
        _ = opEvalPoly (∑ i : ι, Polynomial.C (A i i) * lagrangePoly d hunit i) (opDiag d) :=
            (opEvalPoly_diag _ d).symm
  · rintro ⟨p, _, rfl⟩
    rw [opEvalPoly_diag]
    exact opBracket_diag_diag d _

/-- Explicit Lagrange idempotent expansion of any element of `Comm(opDiag d)`:
`A = ∑_i A_{ii} · L_i(D)`. -/
theorem commutant_eq_lagrange_sum_of_unit_diffs [Fintype ι] [DecidableEq ι]
    {d : ι → R} (hunit : ∀ i j : ι, i ≠ j → IsUnit (d i - d j)) {A : Op ι R}
    (hcomm : opBracket (opDiag d) A = opZero) :
    A = opFinsetSum Finset.univ
      (fun i => opSmul (A i i) (opEvalPoly (lagrangePoly d hunit i) (opDiag d))) := by
  have hdiag : IsDiagonal A :=
    (commutes_with_regular_diag_iff (isRegularDiag_of_unit_diffs hunit) A).mp hcomm
  funext a b
  unfold opFinsetSum opSmul
  dsimp only
  by_cases hab : a = b
  · subst hab
    rw [Finset.sum_eq_single a]
    · rw [opEvalPoly_lagrangePoly_eq_single]
      simp [opSingle]
    · intro i _ hia
      rw [opEvalPoly_lagrangePoly_eq_single]
      have hai : a ≠ i := Ne.symm hia
      simp [opSingle, hai]
    · intro ha
      exact False.elim (ha (Finset.mem_univ a))
  · rw [hdiag a b hab]
    symm
    refine Finset.sum_eq_zero ?_
    intro i _
    rw [opEvalPoly_lagrangePoly_eq_single]
    unfold opSingle
    split_ifs with h
    · exact False.elim (hab (h.1.trans h.2.symm))
    · ring

end OpAlgebra

/-! ## Section 2: Type `A_{n-1}` (`SL_n` / `sl_n`, `1 ≤ n`) -/

section TypeA

variable {R : Type*} [CommRing R]

/-- Split maximal diagonal torus of `SL_n(R)`: tuples of units `u : Fin n → Rˣ` with `∏ u_i = 1`. -/
def SLDiagTorus (n : ℕ) (R : Type*) [CommRing R] :=
  { u : Fin n → Rˣ // ∏ i : Fin n, u i = 1 }

/-- Embedding a diagonal unit tuple into `Op (Fin n) R`. -/
def diagUnitOp {ι : Type*} [DecidableEq ι] (u : ι → Rˣ) : Op ι R :=
  opDiag (fun i => (u i : R))

lemma diagUnitOp_mul {ι : Type*} [Fintype ι] [DecidableEq ι] (u v : ι → Rˣ) :
    opMul (diagUnitOp u) (diagUnitOp v) = diagUnitOp (fun i => u i * v i) := by
  unfold diagUnitOp
  rw [opMul_diag_diag]
  congr 1

lemma diagUnitOp_inv {ι : Type*} [Fintype ι] [DecidableEq ι] (u : ι → Rˣ) :
    opMul (diagUnitOp u) (diagUnitOp (fun i => (u i)⁻¹)) = opOne := by
  rw [diagUnitOp_mul]
  funext i j
  by_cases hij : i = j
  · subst hij; simp [diagUnitOp, opDiag, opOne]
  · simp [diagUnitOp, opDiag, opOne, hij]

/-- Product split at the top index `n - 1` of `Fin n` (`1 ≤ n`). -/
private lemma prod_fin_split_last {M : Type*} [CommMonoid M] {n : ℕ} (hn : 1 ≤ n)
    (f : Fin n → M) :
    (∏ i : Fin n, f i) =
      f ⟨n - 1, by omega⟩ * ∏ k : Fin (n - 1), f ⟨k.val, by omega⟩ := by
  set last : Fin n := ⟨n - 1, by omega⟩
  rw [← Finset.mul_prod_erase Finset.univ f (Finset.mem_univ last)]
  congr 1
  refine Finset.prod_bij (fun (i : Fin n) (_ : i ∈ Finset.univ.erase last) =>
      (⟨i.val, by
        have hne : i ≠ last := Finset.ne_of_mem_erase ‹_›
        have hlt := i.isLt
        have hv : i.val ≠ n - 1 := fun h => hne (Fin.ext h)
        omega⟩ : Fin (n - 1)))
    (fun _ _ => Finset.mem_univ _)
    (fun a₁ _ a₂ _ h => Fin.ext (by simpa using congrArg Fin.val h))
    (fun k _ => ⟨⟨k.val, by omega⟩, Finset.mem_erase.mpr
      ⟨fun h => by have := congrArg Fin.val h; dsimp [last] at this; omega,
       Finset.mem_univ _⟩, Fin.ext rfl⟩)
    (fun _ _ => rfl)

/-- **Explicit group-torus rank equivalence for `SL_n` (`1 ≤ n`)**:
`(Fin (n - 1) → Rˣ) ≃ SLDiagTorus n R`. -/
def slDiagTorusEquiv {n : ℕ} (hn : 1 ≤ n) :
    (Fin (n - 1) → Rˣ) ≃ SLDiagTorus n R where
  toFun t :=
    ⟨fun i => if h : i.val < n - 1 then t ⟨i.val, h⟩ else (∏ k : Fin (n - 1), t k)⁻¹, by
      rw [prod_fin_split_last hn]
      have hlast : ¬ (n - 1 < n - 1) := Nat.lt_irrefl _
      simp only [dif_neg hlast]
      have hrest :
          (∏ k : Fin (n - 1),
            if h : k.val < n - 1 then t ⟨k.val, h⟩ else (∏ m : Fin (n - 1), t m)⁻¹) =
          ∏ k : Fin (n - 1), t k := by
        refine Finset.prod_congr rfl ?_
        intro k _
        simp only [dif_pos k.isLt, Fin.eta]
      rw [hrest, inv_mul_cancel]⟩
  invFun u k := u.1 ⟨k.val, by omega⟩
  left_inv t := by
    funext k
    simp only [dif_pos k.isLt, Fin.eta]
  right_inv u := by
    apply Subtype.ext
    funext i
    by_cases h : i.val < n - 1
    · simp only [dif_pos h]
    · simp only [dif_neg h]
      have hi : i = ⟨n - 1, by omega⟩ := Fin.ext (by have := i.isLt; dsimp; omega)
      rw [hi]
      have hprod := u.2
      rw [prod_fin_split_last hn] at hprod
      exact (eq_inv_of_mul_eq_one_left hprod).symm

/-- The Lie algebra `sl_n(R) = { A : Op (Fin n) R // opTrace A = 0 }`. -/
def sl (n : ℕ) (R : Type*) [CommRing R] :=
  { A : Op (Fin n) R // opTrace A = 0 }

/-- The Lie centralizer of `opDiag d` inside `sl_n(R)`. -/
def slCentralizer (n : ℕ) (d : Fin n → R) :=
  { A : sl n R // opBracket (opDiag d) A.1 = opZero }

/-- Simple coroot `h_k = E_{k,k} - E_{k+1,k+1} ∈ sl_n(R)` for `k : Fin (n - 1)`. -/
def slCoroot {n : ℕ} (hn : 1 ≤ n) (k : Fin (n - 1)) : Op (Fin n) R :=
  opSub
    (opSingle ⟨k.val, by omega⟩ ⟨k.val, by omega⟩ 1)
    (opSingle ⟨k.val + 1, by omega⟩ ⟨k.val + 1, by omega⟩ 1)

lemma isDiagonal_slCoroot {n : ℕ} (hn : 1 ≤ n) (k : Fin (n - 1)) :
    IsDiagonal (slCoroot (R := R) hn k) := by
  intro a b hab
  unfold slCoroot opSub opSingle
  have h1 : ¬ (a = ⟨k.val, by omega⟩ ∧ b = ⟨k.val, by omega⟩) :=
    fun h => hab (h.1.trans h.2.symm)
  have h2 : ¬ (a = ⟨k.val + 1, by omega⟩ ∧ b = ⟨k.val + 1, by omega⟩) :=
    fun h => hab (h.1.trans h.2.symm)
  simp [h1, h2]

lemma opTrace_slCoroot {n : ℕ} (hn : 1 ≤ n) (k : Fin (n - 1)) :
    opTrace (slCoroot (R := R) hn k) = 0 := by
  unfold opTrace slCoroot opSub opSingle
  rw [Finset.sum_sub_distrib]
  have h1 : (∑ i : Fin n, if i = ⟨k.val, by omega⟩ ∧ i = ⟨k.val, by omega⟩ then (1 : R) else 0) = 1 := by
    rw [Finset.sum_eq_single ⟨k.val, by omega⟩]
    · simp
    · intro b _ hb; simp [hb]
    · intro h; exact False.elim (h (Finset.mem_univ _))
  have h2 : (∑ i : Fin n, if i = ⟨k.val + 1, by omega⟩ ∧ i = ⟨k.val + 1, by omega⟩ then (1 : R) else 0) = 1 := by
    rw [Finset.sum_eq_single ⟨k.val + 1, by omega⟩]
    · simp
    · intro b _ hb; simp [hb]
    · intro h; exact False.elim (h (Finset.mem_univ _))
  rw [h1, h2, sub_self]

/-- Linear combination `∑_k c_k h_k` of the `n - 1` simple coroots in `sl_n(R)`. -/
def slCorootCombo {n : ℕ} (hn : 1 ≤ n) (c : Fin (n - 1) → R) : Op (Fin n) R :=
  opFinsetSum Finset.univ (fun k => opSmul (c k) (slCoroot hn k))

lemma isDiagonal_slCorootCombo {n : ℕ} (hn : 1 ≤ n) (c : Fin (n - 1) → R) :
    IsDiagonal (slCorootCombo hn c) := by
  intro a b hab
  unfold slCorootCombo opFinsetSum opSmul
  dsimp only
  refine Finset.sum_eq_zero ?_
  intro k _
  rw [isDiagonal_slCoroot hn k a b hab, mul_zero]

lemma opTrace_slCorootCombo {n : ℕ} (hn : 1 ≤ n) (c : Fin (n - 1) → R) :
    opTrace (slCorootCombo hn c) = 0 := by
  unfold opTrace slCorootCombo opFinsetSum opSmul
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero ?_
  intro k _
  rw [← Finset.mul_sum]
  change c k * opTrace (slCoroot hn k) = 0
  rw [opTrace_slCoroot, mul_zero]

/-- Diagonal entry of `slCorootCombo hn c` at index `i : Fin n`:
`c_i` (if `i < n - 1`) minus `c_{i-1}` (if `0 < i`). -/
lemma slCorootCombo_diag_entry {n : ℕ} (hn : 1 ≤ n) (c : Fin (n - 1) → R) (i : Fin n) :
    slCorootCombo hn c i i =
      (if h₁ : i.val < n - 1 then c ⟨i.val, h₁⟩ else 0) -
      (if h₂ : 0 < i.val then c ⟨i.val - 1, by omega⟩ else 0) := by
  unfold slCorootCombo opFinsetSum opSmul slCoroot opSub opSingle
  dsimp only
  have hmul : ∀ k : Fin (n - 1),
      c k * ((if i = ⟨k.val, by omega⟩ ∧ i = ⟨k.val, by omega⟩ then (1 : R) else 0) -
             (if i = ⟨k.val + 1, by omega⟩ ∧ i = ⟨k.val + 1, by omega⟩ then (1 : R) else 0)) =
      (if i.val = k.val then c k else 0) - (if i.val = k.val + 1 then c k else 0) := by
    intro k
    have e1 : (i = ⟨k.val, by omega⟩ ∧ i = ⟨k.val, by omega⟩) ↔ i.val = k.val := by
      constructor
      · intro h; exact congrArg Fin.val h.1
      · intro h; exact ⟨Fin.ext h, Fin.ext h⟩
    have e2 : (i = ⟨k.val + 1, by omega⟩ ∧ i = ⟨k.val + 1, by omega⟩) ↔ i.val = k.val + 1 := by
      constructor
      · intro h; exact congrArg Fin.val h.1
      · intro h; exact ⟨Fin.ext h, Fin.ext h⟩
    simp only [e1, e2]
    split_ifs <;> ring
  simp_rw [hmul]
  rw [Finset.sum_sub_distrib]
  congr 1
  · by_cases h₁ : i.val < n - 1
    · rw [dif_pos h₁]
      rw [Finset.sum_eq_single ⟨i.val, h₁⟩]
      · simp
      · intro k _ hk
        have hv : i.val ≠ k.val := fun h => hk (Fin.ext h.symm)
        simp [hv]
      · intro h; exact False.elim (h (Finset.mem_univ _))
    · rw [dif_neg h₁]
      refine Finset.sum_eq_zero ?_
      intro k _
      have hv : i.val ≠ k.val := by omega
      simp [hv]
  · by_cases h₂ : 0 < i.val
    · rw [dif_pos h₂]
      rw [Finset.sum_eq_single ⟨i.val - 1, by omega⟩]
      · have hv : i.val = i.val - 1 + 1 := by omega
        exact if_pos hv
      · intro k _ hk
        have hv : i.val ≠ k.val + 1 := fun h => hk (Fin.ext (by dsimp; omega))
        exact if_neg hv
      · intro h; exact False.elim (h (Finset.mem_univ _))
    · rw [dif_neg h₂]
      refine Finset.sum_eq_zero ?_
      intro k _
      have hv : i.val ≠ k.val + 1 := by omega
      simp [hv]

/-- Cumulative partial-sum inverse to `slCorootCombo`: `k ↦ ∑_{j ≤ k} a_j`. -/
def slPartialSum {n : ℕ} (a : Fin n → R) (k : Fin (n - 1)) : R :=
  ∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val), a j

lemma slPartialSum_slCorootCombo {n : ℕ} (hn : 1 ≤ n) (c : Fin (n - 1) → R)
    (k : Fin (n - 1)) :
    slPartialSum (fun j => slCorootCombo hn c j j) k = c k := by
  unfold slPartialSum slCorootCombo opFinsetSum opSmul slCoroot opSub opSingle
  dsimp only
  rw [Finset.sum_comm]
  rw [Finset.sum_eq_single k]
  · rw [← Finset.mul_sum, Finset.sum_sub_distrib]
    have h1 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
        if j = ⟨k.val, by omega⟩ ∧ j = ⟨k.val, by omega⟩ then (1 : R) else 0) = 1 := by
      rw [Finset.sum_eq_single ⟨k.val, by omega⟩]
      · simp
      · intro b _ hb; simp [hb]
      · intro h
        exact False.elim (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_refl _⟩))
    have h2 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
        if j = ⟨k.val + 1, by omega⟩ ∧ j = ⟨k.val + 1, by omega⟩ then (1 : R) else 0) = 0 := by
      refine Finset.sum_eq_zero ?_
      intro b hb
      have hle : b.val ≤ k.val := (Finset.mem_filter.mp hb).2
      have hne : b ≠ ⟨k.val + 1, by omega⟩ := fun h => by
        have := congrArg Fin.val h; dsimp at this; omega
      simp [hne]
    rw [h1, h2, sub_zero, mul_one]
  · intro m _ hmk
    rw [← Finset.mul_sum, Finset.sum_sub_distrib]
    by_cases hlt : m.val < k.val
    · have h1 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
          if j = ⟨m.val, by omega⟩ ∧ j = ⟨m.val, by omega⟩ then (1 : R) else 0) = 1 := by
        rw [Finset.sum_eq_single ⟨m.val, by omega⟩]
        · simp
        · intro b _ hb; simp [hb]
        · intro h
          exact False.elim (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp; omega⟩))
      have h2 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
          if j = ⟨m.val + 1, by omega⟩ ∧ j = ⟨m.val + 1, by omega⟩ then (1 : R) else 0) = 1 := by
        rw [Finset.sum_eq_single ⟨m.val + 1, by omega⟩]
        · simp
        · intro b _ hb; simp [hb]
        · intro h
          exact False.elim (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp; omega⟩))
      rw [h1, h2, sub_self, mul_zero]
    · have hgt : k.val < m.val := by
        have hne : m.val ≠ k.val := fun h => hmk (Fin.ext h)
        omega
      have h1 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
          if j = ⟨m.val, by omega⟩ ∧ j = ⟨m.val, by omega⟩ then (1 : R) else 0) = 0 := by
        refine Finset.sum_eq_zero ?_
        intro b hb
        have hle : b.val ≤ k.val := (Finset.mem_filter.mp hb).2
        have hne : b ≠ ⟨m.val, by omega⟩ := fun h => by
          have := congrArg Fin.val h; dsimp at this; omega
        simp [hne]
      have h2 : (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ k.val),
          if j = ⟨m.val + 1, by omega⟩ ∧ j = ⟨m.val + 1, by omega⟩ then (1 : R) else 0) = 0 := by
        refine Finset.sum_eq_zero ?_
        intro b hb
        have hle : b.val ≤ k.val := (Finset.mem_filter.mp hb).2
        have hne : b ≠ ⟨m.val + 1, by omega⟩ := fun h => by
          have := congrArg Fin.val h; dsimp at this; omega
        simp [hne]
      rw [h1, h2, sub_self, mul_zero]
  · intro hk
    exact False.elim (hk (Finset.mem_univ k))

lemma slCorootCombo_slPartialSum {n : ℕ} (hn : 1 ≤ n) {a : Fin n → R}
    (htr : ∑ j : Fin n, a j = 0) (i : Fin n) :
    slCorootCombo hn (slPartialSum a) i i = a i := by
  rw [slCorootCombo_diag_entry]
  by_cases h₁ : i.val < n - 1
  · rw [dif_pos h₁]
    by_cases h₂ : 0 < i.val
    · rw [dif_pos h₂]
      unfold slPartialSum
      have hset :
          Finset.univ.filter (fun j : Fin n => j.val ≤ i.val) =
          insert i (Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1)) := by
        ext j
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
        constructor
        · intro hle
          by_cases hji : j = i
          · exact Or.inl hji
          · right
            have hne : j.val ≠ i.val := fun h => hji (Fin.ext h)
            omega
        · rintro (rfl | hle)
          · exact le_refl _
          · omega
      have hnotmem : i ∉ Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1) := by
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        omega
      rw [hset, Finset.sum_insert hnotmem]
      ring
    · rw [dif_neg h₂]
      have hi0 : i.val = 0 := by omega
      unfold slPartialSum
      have hset : Finset.univ.filter (fun j : Fin n => j.val ≤ i.val) = {i} := by
        ext j
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
        constructor
        · intro hle; exact Fin.ext (by omega)
        · rintro rfl; exact le_refl _
      rw [hset, Finset.sum_singleton, sub_zero]
  · rw [dif_neg h₁]
    have hilast : i.val = n - 1 := by omega
    by_cases h₂ : 0 < i.val
    · rw [dif_pos h₂]
      unfold slPartialSum
      have hset :
          (Finset.univ : Finset (Fin n)) =
          insert i (Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1)) := by
        ext j
        simp only [Finset.mem_univ, Finset.mem_insert, Finset.mem_filter, true_and, true_iff]
        by_cases hji : j = i
        · exact Or.inl hji
        · right
          have hlt := j.isLt
          have hne : j.val ≠ i.val := fun h => hji (Fin.ext h)
          omega
      have hnotmem : i ∉ Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1) := by
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        omega
      have hsplit : a i + ∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1), a j = 0 := by
        rw [← Finset.sum_insert hnotmem, ← hset]
        exact htr
      have : (0 : R) - ∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val ≤ i.val - 1), a j = a i := by
        have hsub := eq_neg_of_add_eq_zero_left hsplit
        simpa using hsub.symm
      exact this
    · rw [dif_neg h₂]
      have hn1 : n = 1 := by omega
      have huniv : (Finset.univ : Finset (Fin n)) = {i} := by
        ext j
        simp only [Finset.mem_univ, Finset.mem_singleton, true_iff]
        exact Fin.ext (by omega)
      rw [huniv, Finset.sum_singleton] at htr
      simpa using htr.symm

/-- **Explicit Lie-Cartan rank equivalence for `sl_n` (`1 ≤ n`) via simple coroots**:
For any regular diagonal `d : Fin n → R`, `(Fin (n - 1) → R) ≃ slCentralizer n d`. -/
def slCentralizerEquiv {n : ℕ} (hn : 1 ≤ n) (d : Fin n → R) (hd : IsRegularDiag d) :
    (Fin (n - 1) → R) ≃ slCentralizer n d where
  toFun c :=
    ⟨⟨slCorootCombo hn c, opTrace_slCorootCombo hn c⟩,
      (commutes_with_regular_diag_iff hd _).mpr (isDiagonal_slCorootCombo hn c)⟩
  invFun A := slPartialSum (fun j => A.1.1 j j)
  left_inv c := by
    funext k
    exact slPartialSum_slCorootCombo hn c k
  right_inv A := by
    apply Subtype.ext
    apply Subtype.ext
    dsimp only
    have hdiag : IsDiagonal A.1.1 := (commutes_with_regular_diag_iff hd A.1.1).mp A.2
    have htr : ∑ j : Fin n, A.1.1 j j = 0 := A.1.2
    funext a b
    by_cases hab : a = b
    · subst hab
      exact slCorootCombo_slPartialSum hn htr a
    · rw [isDiagonal_slCorootCombo hn _ a b hab, hdiag a b hab]

theorem slCentralizer_abelian {n : ℕ} (d : Fin n → R) (hd : IsRegularDiag d)
    (A B : slCentralizer n d) : opBracket A.1.1 B.1.1 = opZero :=
  commutant_regular_diag_abelian hd A.2 B.2

theorem slCentralizer_maximal {n : ℕ} (d : Fin n → R) (hd_tr : ∑ i : Fin n, d i = 0)
    (A : sl n R) (hcomm : ∀ B : slCentralizer n d, opBracket B.1.1 A.1 = opZero) :
    opBracket (opDiag d) A.1 = opZero := by
  let D : slCentralizer n d :=
    ⟨⟨opDiag d, by rw [opTrace_opDiag]; exact hd_tr⟩, opBracket_diag_diag d d⟩
  exact hcomm D

/-- Algebraic-group torus rank of `SL_n`. -/
def groupRankSL (n : ℕ) : ℕ := n - 1

/-- Lie-algebra Cartan rank of `sl_n`. -/
def lieRankSL (n : ℕ) : ℕ := n - 1

/-- **`rank(SL_n) = rank(sl_n) = n - 1` over any `[CommRing R]` (`1 ≤ n`)**:
Witnesses both the maximal split group torus `SLDiagTorus n R ≃ (Fin (n - 1) → Rˣ)` and
the maximal abelian Cartan subalgebra `slCentralizer n d ≃ (Fin (n - 1) → R)` and equates
their ranks. -/
theorem rank_SL_eq_rank_sl {n : ℕ} (hn : 1 ≤ n) (d : Fin n → R)
    (hd : IsRegularDiag d) :
    Nonempty ((Fin (groupRankSL n) → Rˣ) ≃ SLDiagTorus n R) ∧
    Nonempty ((Fin (lieRankSL n) → R) ≃ slCentralizer n d) ∧
    groupRankSL n = lieRankSL n :=
  ⟨⟨slDiagTorusEquiv hn⟩, ⟨slCentralizerEquiv hn d hd⟩, rfl⟩

end TypeA

/-! ## Section 3: Type `C_ℓ` (`Sp_{2ℓ}` / `sp_{2ℓ}` on `Fin ℓ ⊕ Fin ℓ`) -/

section TypeC

variable {R : Type*} [CommRing R]

/-- Standard split symplectic index set `Fin ℓ ⊕ Fin ℓ` of cardinality `2ℓ`. -/
abbrev SpIdx (ℓ : ℕ) := Fin ℓ ⊕ Fin ℓ

/-- Standard split skew-symmetric symplectic form `J_sp` on `Fin ℓ ⊕ Fin ℓ`. -/
def J_sp (ℓ : ℕ) (R : Type*) [CommRing R] : Op (SpIdx ℓ) R
  | Sum.inl i, Sum.inr j => if i = j then 1 else 0
  | Sum.inr i, Sum.inl j => if i = j then -1 else 0
  | _, _ => 0

theorem jSp_skew (ℓ : ℕ) : opTrans (J_sp ℓ R) = opNeg (J_sp ℓ R) := by
  funext a b
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [opTrans, opNeg, J_sp]
    | inr j =>
      by_cases hij : i = j
      · subst hij; simp [opTrans, opNeg, J_sp]
      · have hji : j ≠ i := Ne.symm hij
        simp [opTrans, opNeg, J_sp, hij, hji]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij; simp [opTrans, opNeg, J_sp]
      · have hji : j ≠ i := Ne.symm hij
        simp [opTrans, opNeg, J_sp, hij, hji]
    | inr j => simp [opTrans, opNeg, J_sp]

theorem jSp_sq (ℓ : ℕ) : opMul (J_sp ℓ R) (J_sp ℓ R) = opNeg opOne := by
  funext a b
  unfold opMul opNeg opOne
  rw [Fintype.sum_sum_type]
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      simp only [J_sp, zero_mul, Finset.sum_const_zero, zero_add]
      rw [Finset.sum_eq_single i]
      · by_cases hij : i = j <;> simp [hij]
      · intro k _ hki
        have hik : i ≠ k := Ne.symm hki
        simp [hik]
      · intro hi; exact False.elim (hi (Finset.mem_univ i))
    | inr j =>
      simp [J_sp]
  | inr i =>
    cases b with
    | inl j =>
      simp [J_sp]
    | inr j =>
      simp only [J_sp, zero_mul, Finset.sum_const_zero, add_zero]
      rw [Finset.sum_eq_single i]
      · by_cases hij : i = j <;> simp [hij]
      · intro k _ hki
        have hik : i ≠ k := Ne.symm hki
        simp [hik]
      · intro hi; exact False.elim (hi (Finset.mem_univ i))

/-- Symplectic group equation `gᵀ J g = J`. -/
def IsSpGroup {ℓ : ℕ} (g : Op (SpIdx ℓ) R) : Prop :=
  opMul (opTrans g) (opMul (J_sp ℓ R) g) = J_sp ℓ R

/-- Maximal split diagonal torus of `Sp_{2ℓ}(R)`: diagonal units satisfying `gᵀ J g = J`. -/
def SpDiagTorus (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { u : SpIdx ℓ → Rˣ // IsSpGroup (diagUnitOp u) }

/-- Explicit unit embedding `u ↦ diag(u, u⁻¹)` for `Sp_{2ℓ}(R)`. -/
def spTorusUnits {ℓ : ℕ} (u : Fin ℓ → Rˣ) : SpIdx ℓ → Rˣ
  | Sum.inl i => u i
  | Sum.inr i => (u i)⁻¹

lemma spTorusUnits_isSpGroup {ℓ : ℕ} (u : Fin ℓ → Rˣ) :
    IsSpGroup (diagUnitOp (spTorusUnits u)) := by
  unfold IsSpGroup diagUnitOp
  rw [opTrans_diag]
  funext a b
  rw [opMul_diag_left, opMul_diag_right]
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [J_sp]
    | inr j =>
      by_cases hij : i = j
      · subst hij
        simp [J_sp, spTorusUnits]
      · simp [J_sp, hij]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij
        simp only [J_sp, spTorusUnits, ↓reduceIte]
        have hmul : ((u i)⁻¹).val * (u i).val = 1 := Units.inv_mul (u i)
        calc
          ((u i)⁻¹).val * (-1 * (u i).val) = -(((u i)⁻¹).val * (u i).val) := by ring
          _ = -1 := by rw [hmul]
      · simp [J_sp, hij]
    | inr j => simp [J_sp]

/-- **Explicit group-torus rank equivalence for `Sp_{2ℓ}`**:
`gᵀ J g = J` on diagonal units forces `u(inr i) = u(inl i)⁻¹`, giving
`(Fin ℓ → Rˣ) ≃ SpDiagTorus ℓ R`. -/
def spDiagTorusEquiv (ℓ : ℕ) : (Fin ℓ → Rˣ) ≃ SpDiagTorus ℓ R where
  toFun u := ⟨spTorusUnits u, spTorusUnits_isSpGroup u⟩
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
      have h := congrFun (congrFun d.2 (Sum.inl i)) (Sum.inr i)
      unfold diagUnitOp at h
      rw [opTrans_diag, opMul_diag_left, opMul_diag_right] at h
      simp only [J_sp, ↓reduceIte, one_mul] at h
      have hu : d.1 (Sum.inl i) * d.1 (Sum.inr i) = 1 := by
        apply Units.ext
        simpa using h
      exact (eq_inv_of_mul_eq_one_right hu).symm

/-- Symplectic Lie algebra `sp_{2ℓ}(R) = { A : Op (SpIdx ℓ) R // Aᵀ J + J A = 0 }`. -/
def sp (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { A : Op (SpIdx ℓ) R // opAdd (opMul (opTrans A) (J_sp ℓ R)) (opMul (J_sp ℓ R) A) = opZero }

/-- Symplectic diagonal tuple `d ↦ (d, -d)` on `Fin ℓ ⊕ Fin ℓ`. -/
def spLieDiag {ℓ : ℕ} (d : Fin ℓ → R) : SpIdx ℓ → R
  | Sum.inl i => d i
  | Sum.inr i => -d i

lemma spLieDiag_mem_sp {ℓ : ℕ} (d : Fin ℓ → R) :
    opAdd (opMul (opTrans (opDiag (spLieDiag d))) (J_sp ℓ R))
          (opMul (J_sp ℓ R) (opDiag (spLieDiag d))) = opZero := by
  rw [opTrans_diag]
  funext a b
  unfold opAdd opZero
  rw [opMul_diag_left, opMul_diag_right]
  cases a with
  | inl i =>
    cases b with
    | inl j => simp [J_sp]
    | inr j =>
      by_cases hij : i = j
      · subst hij; simp [J_sp, spLieDiag]
      · simp [J_sp, hij]
  | inr i =>
    cases b with
    | inl j =>
      by_cases hij : i = j
      · subst hij; simp [J_sp, spLieDiag]
      · simp [J_sp, hij]
    | inr j => simp [J_sp]

/-- Regularity condition for a symplectic diagonal tuple `d : Fin ℓ → R`:
all root values `d_i - d_j` (`i ≠ j`) and `d_i + d_j` (all `i, j`, including `2 d_i`) are left-regular. -/
def IsRegularSp {ℓ : ℕ} (d : Fin ℓ → R) : Prop :=
  (∀ i j : Fin ℓ, i ≠ j → IsLeftRegular (d i - d j)) ∧
  (∀ i j : Fin ℓ, IsLeftRegular (d i + d j))

lemma isRegularDiag_spLieDiag {ℓ : ℕ} {d : Fin ℓ → R} (hd : IsRegularSp d) :
    IsRegularDiag (spLieDiag d) := by
  intro a b hab
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      have hij : i ≠ j := fun h => hab (congrArg Sum.inl h)
      simpa [spLieDiag] using hd.1 i j hij
    | inr j =>
      have heq : spLieDiag d (Sum.inl i) - spLieDiag d (Sum.inr j) = d i + d j := by
        simp [spLieDiag, sub_neg_eq_add]
      rw [heq]
      exact hd.2 i j
  | inr i =>
    cases b with
    | inl j =>
      have heq : spLieDiag d (Sum.inr i) - spLieDiag d (Sum.inl j) = -(d i + d j) := by
        simp [spLieDiag]; ring
      rw [heq]
      exact isLeftRegular_neg_of (hd.2 i j)
    | inr j =>
      have hij : i ≠ j := fun h => hab (congrArg Sum.inr h)
      have heq : spLieDiag d (Sum.inr i) - spLieDiag d (Sum.inr j) = -(d i - d j) := by
        simp [spLieDiag]; ring
      rw [heq]
      exact isLeftRegular_neg_of (hd.1 i j hij)

/-- The Lie centralizer of `opDiag (spLieDiag d)` inside `sp_{2ℓ}(R)`. -/
def spCentralizer (ℓ : ℕ) (d : Fin ℓ → R) :=
  { A : sp ℓ R // opBracket (opDiag (spLieDiag d)) A.1 = opZero }

/-- **Explicit Lie-Cartan rank equivalence for `sp_{2ℓ}`**:
For any regular symplectic tuple `d`, `(Fin ℓ → R) ≃ spCentralizer ℓ d`. -/
def spCentralizerEquiv (ℓ : ℕ) (d : Fin ℓ → R) (hd : IsRegularSp d) :
    (Fin ℓ → R) ≃ spCentralizer ℓ d where
  toFun x :=
    ⟨⟨opDiag (spLieDiag x), spLieDiag_mem_sp x⟩,
      opBracket_diag_diag (spLieDiag d) (spLieDiag x)⟩
  invFun A i := A.1.1 (Sum.inl i) (Sum.inl i)
  left_inv x := by
    funext i
    simp [opDiag, spLieDiag]
  right_inv A := by
    apply Subtype.ext
    apply Subtype.ext
    dsimp only
    have hdiag : IsDiagonal A.1.1 :=
      (commutes_with_regular_diag_iff (isRegularDiag_spLieDiag hd) A.1.1).mp A.2
    have hAdiag : A.1.1 = opDiag (fun a => A.1.1 a a) := opDiag_eq_of_isDiagonal hdiag
    have hsp := A.1.2
    rw [hAdiag, opTrans_diag] at hsp
    have hpair : ∀ i : Fin ℓ, A.1.1 (Sum.inr i) (Sum.inr i) = -A.1.1 (Sum.inl i) (Sum.inl i) := by
      intro i
      have hi := congrFun (congrFun hsp (Sum.inl i)) (Sum.inr i)
      unfold opAdd opZero at hi
      rw [opMul_diag_left, opMul_diag_right] at hi
      simp only [J_sp, ↓reduceIte, mul_one, one_mul] at hi
      exact eq_neg_of_add_eq_zero_right hi
    refine Eq.trans ?_ hAdiag.symm
    congr 1
    funext a
    cases a with
    | inl i => rfl
    | inr i =>
      dsimp only [spLieDiag]
      exact (hpair i).symm

theorem spCentralizer_abelian {ℓ : ℕ} (d : Fin ℓ → R) (hd : IsRegularSp d)
    (A B : spCentralizer ℓ d) : opBracket A.1.1 B.1.1 = opZero :=
  commutant_regular_diag_abelian (isRegularDiag_spLieDiag hd) A.2 B.2

theorem spCentralizer_maximal {ℓ : ℕ} (d : Fin ℓ → R)
    (A : sp ℓ R) (hcomm : ∀ B : spCentralizer ℓ d, opBracket B.1.1 A.1 = opZero) :
    opBracket (opDiag (spLieDiag d)) A.1 = opZero := by
  let D : spCentralizer ℓ d :=
    ⟨⟨opDiag (spLieDiag d), spLieDiag_mem_sp d⟩, opBracket_diag_diag _ _⟩
  exact hcomm D

/-- Algebraic-group torus rank of `Sp_{2ℓ}`. -/
def groupRankSp (ℓ : ℕ) : ℕ := ℓ

/-- Lie-algebra Cartan rank of `sp_{2ℓ}`. -/
def lieRankSp (ℓ : ℕ) : ℕ := ℓ

/-- **`rank(Sp_{2ℓ}) = rank(sp_{2ℓ}) = ℓ` over any `[CommRing R]`**. -/
theorem rank_Sp_eq_rank_sp (ℓ : ℕ) (d : Fin ℓ → R) (hd : IsRegularSp d) :
    Nonempty ((Fin (groupRankSp ℓ) → Rˣ) ≃ SpDiagTorus ℓ R) ∧
    Nonempty ((Fin (lieRankSp ℓ) → R) ≃ spCentralizer ℓ d) ∧
    groupRankSp ℓ = lieRankSp ℓ :=
  ⟨⟨spDiagTorusEquiv ℓ⟩, ⟨spCentralizerEquiv ℓ d hd⟩, rfl⟩

end TypeC

/-! ## Section 4: Type `B_ℓ` (`SO_{2ℓ+1}` / `so_{2ℓ+1}` on `Option (Fin ℓ ⊕ Fin ℓ)`) -/

section TypeB

variable {R : Type*} [CommRing R]

/-- Standard split odd-orthogonal index set `Option (Fin ℓ ⊕ Fin ℓ)` of cardinality `2ℓ + 1`. -/
abbrev SOOddIdx (ℓ : ℕ) := Option (Fin ℓ ⊕ Fin ℓ)

/-- Standard split symmetric bilinear form `Q_so` on `Option (Fin ℓ ⊕ Fin ℓ)`:
`Q none none = 1`, `Q (some (inl i)) (some (inr j)) = δ_{ij}`,
`Q (some (inr i)) (some (inl j)) = δ_{ij}`, zero elsewhere.
Works over every `[CommRing R]` without adjoining `√(-1)`. -/
def Q_so (ℓ : ℕ) (R : Type*) [CommRing R] : Op (SOOddIdx ℓ) R
  | none, none => 1
  | some (Sum.inl i), some (Sum.inr j) => if i = j then 1 else 0
  | some (Sum.inr i), some (Sum.inl j) => if i = j then 1 else 0
  | _, _ => 0

theorem qSo_symm (ℓ : ℕ) : opTrans (Q_so ℓ R) = Q_so ℓ R := by
  funext a b
  rcases a with _ | (i | i) <;> rcases b with _ | (j | j)
  · simp [opTrans, Q_so]
  · simp [opTrans, Q_so]
  · simp [opTrans, Q_so]
  · simp [opTrans, Q_so]
  · simp [opTrans, Q_so]
  · by_cases hij : i = j
    · subst hij; simp [opTrans, Q_so]
    · have hji : j ≠ i := Ne.symm hij
      simp [opTrans, Q_so, hij, hji]
  · simp [opTrans, Q_so]
  · by_cases hij : i = j
    · subst hij; simp [opTrans, Q_so]
    · have hji : j ≠ i := Ne.symm hij
      simp [opTrans, Q_so, hij, hji]
  · simp [opTrans, Q_so]

theorem qSo_sq (ℓ : ℕ) : opMul (Q_so ℓ R) (Q_so ℓ R) = opOne := by
  funext a b
  unfold opMul opOne
  rw [Fintype.sum_option, Fintype.sum_sum_type]
  rcases a with _ | (i | i) <;> rcases b with _ | (j | j)
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · simp only [Q_so, zero_mul, Finset.sum_const_zero, zero_add]
    rw [Finset.sum_eq_single i]
    · by_cases hij : i = j <;> simp [hij]
    · intro k _ hki
      have hik : i ≠ k := Ne.symm hki
      simp [hik]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · simp only [Q_so, zero_mul, Finset.sum_const_zero, zero_add, add_zero]
    rw [Finset.sum_eq_single i]
    · by_cases hij : i = j <;> simp [hij]
    · intro k _ hki
      have hik : i ≠ k := Ne.symm hki
      simp [hik]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))

/-- Orthogonal group equation `gᵀ Q g = Q`. -/
def IsOGroup {ℓ : ℕ} (g : Op (SOOddIdx ℓ) R) : Prop :=
  opMul (opTrans g) (opMul (Q_so ℓ R) g) = Q_so ℓ R

/-- Maximal split diagonal torus of `SO_{2ℓ+1}(R)`: diagonal units satisfying
`gᵀ Q g = Q` and determinant `∏ d_a = 1`. -/
def SODiagTorus (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { u : SOOddIdx ℓ → Rˣ // IsOGroup (diagUnitOp u) ∧ ∏ a : SOOddIdx ℓ, u a = 1 }

/-- Explicit unit embedding `u ↦ diag(1, u, u⁻¹)` for `SO_{2ℓ+1}(R)`. -/
def soTorusUnits {ℓ : ℕ} (u : Fin ℓ → Rˣ) : SOOddIdx ℓ → Rˣ
  | none => 1
  | some (Sum.inl i) => u i
  | some (Sum.inr i) => (u i)⁻¹

lemma soTorusUnits_isOGroup {ℓ : ℕ} (u : Fin ℓ → Rˣ) :
    IsOGroup (diagUnitOp (soTorusUnits u)) := by
  unfold IsOGroup diagUnitOp
  rw [opTrans_diag]
  funext a b
  rw [opMul_diag_left, opMul_diag_right]
  rcases a with _ | (i | i) <;> rcases b with _ | (j | j)
  · simp [Q_so, soTorusUnits]
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · by_cases hij : i = j
    · subst hij; simp [Q_so, soTorusUnits]
    · simp [Q_so, hij]
  · simp [Q_so]
  · by_cases hij : i = j
    · subst hij
      simp only [Q_so, soTorusUnits, ↓reduceIte, one_mul]
      exact Units.inv_mul (u i)
    · simp [Q_so, hij]
  · simp [Q_so]

lemma soTorusUnits_prod_one {ℓ : ℕ} (u : Fin ℓ → Rˣ) :
    ∏ a : SOOddIdx ℓ, soTorusUnits u a = 1 := by
  rw [Fintype.prod_option, Fintype.prod_sum_type]
  simp only [soTorusUnits, one_mul, ← Finset.prod_mul_distrib]
  refine Finset.prod_eq_one ?_
  intro i _
  exact mul_inv_cancel (u i)

/-- **Explicit group-torus rank equivalence for `SO_{2ℓ+1}`**:
`gᵀ Q g = Q` forces `u(inr i) = u(inl i)⁻¹` and `∏ u_a = 1` then forces `u(none) = 1`
(over every `[CommRing R]`), yielding `(Fin ℓ → Rˣ) ≃ SODiagTorus ℓ R`. -/
def soDiagTorusEquiv (ℓ : ℕ) : (Fin ℓ → Rˣ) ≃ SODiagTorus ℓ R where
  toFun u := ⟨soTorusUnits u, soTorusUnits_isOGroup u, soTorusUnits_prod_one u⟩
  invFun d i := d.1 (some (Sum.inl i))
  left_inv u := by
    funext i
    rfl
  right_inv d := by
    apply Subtype.ext
    have hpair : ∀ i : Fin ℓ, d.1 (some (Sum.inr i)) = (d.1 (some (Sum.inl i)))⁻¹ := by
      intro i
      have h := congrFun (congrFun d.2.1 (some (Sum.inl i))) (some (Sum.inr i))
      unfold diagUnitOp at h
      rw [opTrans_diag, opMul_diag_left, opMul_diag_right] at h
      simp only [Q_so, ↓reduceIte, one_mul] at h
      have hu : d.1 (some (Sum.inl i)) * d.1 (some (Sum.inr i)) = 1 := by
        apply Units.ext
        simpa using h
      exact eq_inv_of_mul_eq_one_right hu
    have hnone : d.1 none = 1 := by
      have hdet := d.2.2
      rw [Fintype.prod_option, Fintype.prod_sum_type, ← Finset.prod_mul_distrib] at hdet
      have hprod1 : (∏ i : Fin ℓ, d.1 (some (Sum.inl i)) * d.1 (some (Sum.inr i))) = 1 := by
        refine Finset.prod_eq_one ?_
        intro i _
        rw [hpair i, mul_inv_cancel]
      rwa [hprod1, mul_one] at hdet
    funext a
    rcases a with _ | (i | i)
    · exact hnone.symm
    · rfl
    · exact (hpair i).symm

/-- Odd-orthogonal Lie algebra `so_{2ℓ+1}(R) = { A : Op (SOOddIdx ℓ) R // Aᵀ Q + Q A = 0 }`. -/
def soOdd (ℓ : ℕ) (R : Type*) [CommRing R] :=
  { A : Op (SOOddIdx ℓ) R // opAdd (opMul (opTrans A) (Q_so ℓ R)) (opMul (Q_so ℓ R) A) = opZero }

/-- Orthogonal diagonal tuple `d ↦ (0, d, -d)` on `Option (Fin ℓ ⊕ Fin ℓ)`. -/
def soLieDiag {ℓ : ℕ} (d : Fin ℓ → R) : SOOddIdx ℓ → R
  | none => 0
  | some (Sum.inl i) => d i
  | some (Sum.inr i) => -d i

lemma soLieDiag_mem_soOdd {ℓ : ℕ} (d : Fin ℓ → R) :
    opAdd (opMul (opTrans (opDiag (soLieDiag d))) (Q_so ℓ R))
          (opMul (Q_so ℓ R) (opDiag (soLieDiag d))) = opZero := by
  rw [opTrans_diag]
  funext a b
  unfold opAdd opZero
  rw [opMul_diag_left, opMul_diag_right]
  rcases a with _ | (i | i) <;> rcases b with _ | (j | j)
  · simp [Q_so, soLieDiag]
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · simp [Q_so]
  · by_cases hij : i = j
    · subst hij; simp [Q_so, soLieDiag]
    · simp [Q_so, hij]
  · simp [Q_so]
  · by_cases hij : i = j
    · subst hij; simp [Q_so, soLieDiag]
    · simp [Q_so, hij]
  · simp [Q_so]

/-- Regularity condition for an odd-orthogonal diagonal tuple `d : Fin ℓ → R`:
all short roots `d_i` and long roots `d_i ± d_j` (`i ≠ j`) are left-regular. -/
def IsRegularSOOdd {ℓ : ℕ} (d : Fin ℓ → R) : Prop :=
  (∀ i : Fin ℓ, IsLeftRegular (d i)) ∧
  (∀ i j : Fin ℓ, i ≠ j → IsLeftRegular (d i - d j)) ∧
  (∀ i j : Fin ℓ, i ≠ j → IsLeftRegular (d i + d j))

lemma isRegularDiag_soLieDiag {ℓ : ℕ} {d : Fin ℓ → R}
    (h2 : IsLeftRegular (2 : R)) (hd : IsRegularSOOdd d) :
    IsRegularDiag (soLieDiag d) := by
  intro a b hab
  rcases a with _ | (i | i) <;> rcases b with _ | (j | j)
  · exact False.elim (hab rfl)
  · have heq : soLieDiag d none - soLieDiag d (some (Sum.inl j)) = -d j := by
      simp [soLieDiag]
    rw [heq]; exact isLeftRegular_neg_of (hd.1 j)
  · have heq : soLieDiag d none - soLieDiag d (some (Sum.inr j)) = d j := by
      simp [soLieDiag]
    rw [heq]; exact hd.1 j
  · have heq : soLieDiag d (some (Sum.inl i)) - soLieDiag d none = d i := by
      simp [soLieDiag]
    rw [heq]; exact hd.1 i
  · have hij : i ≠ j := fun h => hab (by rw [h])
    simpa [soLieDiag] using hd.2.1 i j hij
  · by_cases hij : i = j
    · subst hij
      have heq : soLieDiag d (some (Sum.inl i)) - soLieDiag d (some (Sum.inr i)) = 2 * d i := by
        simp [soLieDiag]; ring
      rw [heq]
      exact h2.mul (hd.1 i)
    · have heq : soLieDiag d (some (Sum.inl i)) - soLieDiag d (some (Sum.inr j)) = d i + d j := by
        simp [soLieDiag, sub_neg_eq_add]
      rw [heq]
      exact hd.2.2 i j hij
  · have heq : soLieDiag d (some (Sum.inr i)) - soLieDiag d none = -d i := by
      simp [soLieDiag]
    rw [heq]; exact isLeftRegular_neg_of (hd.1 i)
  · by_cases hij : i = j
    · subst hij
      have heq : soLieDiag d (some (Sum.inr i)) - soLieDiag d (some (Sum.inl i)) = -(2 * d i) := by
        simp [soLieDiag]; ring
      rw [heq]
      exact isLeftRegular_neg_of (h2.mul (hd.1 i))
    · have heq : soLieDiag d (some (Sum.inr i)) - soLieDiag d (some (Sum.inl j)) = -(d i + d j) := by
        simp [soLieDiag]; ring
      rw [heq]
      exact isLeftRegular_neg_of (hd.2.2 i j hij)
  · have hij : i ≠ j := fun h => hab (by rw [h])
    have heq : soLieDiag d (some (Sum.inr i)) - soLieDiag d (some (Sum.inr j)) = -(d i - d j) := by
      simp [soLieDiag]; ring
    rw [heq]
    exact isLeftRegular_neg_of (hd.2.1 i j hij)

/-- The Lie centralizer of `opDiag (soLieDiag d)` inside `so_{2ℓ+1}(R)`. -/
def soOddCentralizer (ℓ : ℕ) (d : Fin ℓ → R) :=
  { A : soOdd ℓ R // opBracket (opDiag (soLieDiag d)) A.1 = opZero }

/-- **Explicit Lie-Cartan rank equivalence for `so_{2ℓ+1}`**:
Assuming `IsLeftRegular (2 : R)` and regular `d`, `(Fin ℓ → R) ≃ soOddCentralizer ℓ d`. -/
def soOddCentralizerEquiv (ℓ : ℕ) (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOOdd d) :
    (Fin ℓ → R) ≃ soOddCentralizer ℓ d where
  toFun x :=
    ⟨⟨opDiag (soLieDiag x), soLieDiag_mem_soOdd x⟩,
      opBracket_diag_diag (soLieDiag d) (soLieDiag x)⟩
  invFun A i := A.1.1 (some (Sum.inl i)) (some (Sum.inl i))
  left_inv x := by
    funext i
    simp [opDiag, soLieDiag]
  right_inv A := by
    apply Subtype.ext
    apply Subtype.ext
    dsimp only
    have hdiag : IsDiagonal A.1.1 :=
      (commutes_with_regular_diag_iff (isRegularDiag_soLieDiag h2 hd) A.1.1).mp A.2
    have hAdiag : A.1.1 = opDiag (fun a => A.1.1 a a) := opDiag_eq_of_isDiagonal hdiag
    have hso := A.1.2
    rw [hAdiag, opTrans_diag] at hso
    have hnone : A.1.1 none none = 0 := by
      have h0 := congrFun (congrFun hso none) none
      unfold opAdd opZero at h0
      rw [opMul_diag_left, opMul_diag_right] at h0
      simp only [Q_so, mul_one, one_mul] at h0
      apply h2
      have : (2 : R) * A.1.1 none none = 0 := by
        calc
          (2 : R) * A.1.1 none none = A.1.1 none none + A.1.1 none none := two_mul _
          _ = 0 := h0
      simpa [mul_zero] using this
    have hpair : ∀ i : Fin ℓ,
        A.1.1 (some (Sum.inr i)) (some (Sum.inr i)) =
        -A.1.1 (some (Sum.inl i)) (some (Sum.inl i)) := by
      intro i
      have hi := congrFun (congrFun hso (some (Sum.inl i))) (some (Sum.inr i))
      unfold opAdd opZero at hi
      rw [opMul_diag_left, opMul_diag_right] at hi
      simp only [Q_so, ↓reduceIte, mul_one, one_mul] at hi
      exact eq_neg_of_add_eq_zero_right hi
    refine Eq.trans ?_ hAdiag.symm
    congr 1
    funext a
    rcases a with _ | (i | i)
    · exact hnone.symm
    · rfl
    · exact (hpair i).symm

theorem soOddCentralizer_abelian {ℓ : ℕ} (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOOdd d)
    (A B : soOddCentralizer ℓ d) : opBracket A.1.1 B.1.1 = opZero :=
  commutant_regular_diag_abelian (isRegularDiag_soLieDiag h2 hd) A.2 B.2

theorem soOddCentralizer_maximal {ℓ : ℕ} (d : Fin ℓ → R)
    (A : soOdd ℓ R) (hcomm : ∀ B : soOddCentralizer ℓ d, opBracket B.1.1 A.1 = opZero) :
    opBracket (opDiag (soLieDiag d)) A.1 = opZero := by
  let D : soOddCentralizer ℓ d :=
    ⟨⟨opDiag (soLieDiag d), soLieDiag_mem_soOdd d⟩, opBracket_diag_diag _ _⟩
  exact hcomm D

/-- Algebraic-group torus rank of `SO_{2ℓ+1}`. -/
def groupRankSOOdd (ℓ : ℕ) : ℕ := ℓ

/-- Lie-algebra Cartan rank of `so_{2ℓ+1}`. -/
def lieRankSOOdd (ℓ : ℕ) : ℕ := ℓ

/-- **`rank(SO_{2ℓ+1}) = rank(so_{2ℓ+1}) = ℓ` over any `[CommRing R]` with `IsLeftRegular (2 : R)`**. -/
theorem rank_SO_odd_eq_rank_so_odd (ℓ : ℕ) (h2 : IsLeftRegular (2 : R))
    (d : Fin ℓ → R) (hd : IsRegularSOOdd d) :
    Nonempty ((Fin (groupRankSOOdd ℓ) → Rˣ) ≃ SODiagTorus ℓ R) ∧
    Nonempty ((Fin (lieRankSOOdd ℓ) → R) ≃ soOddCentralizer ℓ d) ∧
    groupRankSOOdd ℓ = lieRankSOOdd ℓ :=
  ⟨⟨soDiagTorusEquiv ℓ⟩, ⟨soOddCentralizerEquiv ℓ h2 d hd⟩, rfl⟩

end TypeB

/-! ## Section 5: Concrete Non-Vacuity Over `ℤ` -/

section NonVacuityInt

lemma int_isLeftRegular_of_ne_zero {z : ℤ} (hz : z ≠ 0) : IsLeftRegular z :=
  fun _ _ h => mul_left_cancel₀ hz h

/-- `2 : ℤ` is left-regular. -/
theorem two_isLeftRegular_int : IsLeftRegular (2 : ℤ) :=
  int_isLeftRegular_of_ne_zero (by decide)

/-- Concrete regular trace-zero integer diagonal for `SL_n`: `d_k = 2k - (n - 1)`. -/
def slIntDiag (n : ℕ) (k : Fin n) : ℤ :=
  2 * (k.val : ℤ) - ((n : ℤ) - 1)

private lemma two_mul_sum_fin_val (n : ℕ) :
    2 * ∑ k : Fin n, (k.val : ℤ) = (n : ℤ) * ((n : ℤ) - 1) := by
  induction n with
  | zero => simp
  | succ m ih =>
    rw [Fin.sum_univ_castSucc, mul_add]
    simp only [Fin.coe_castSucc, Fin.val_last]
    rw [ih]
    push_cast
    ring

/-- The concrete integer diagonal `slIntDiag n` has trace `0` for every `n`. -/
theorem slIntDiag_sum_zero (n : ℕ) : ∑ k : Fin n, slIntDiag n k = 0 := by
  unfold slIntDiag
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, two_mul_sum_fin_val]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- `slIntDiag n` is regular over `ℤ` for every `n`. -/
theorem slIntDiag_isRegular (n : ℕ) : IsRegularDiag (slIntDiag n) := by
  intro i j hij
  apply int_isLeftRegular_of_ne_zero
  unfold slIntDiag
  have hne : (i.val : ℤ) ≠ (j.val : ℤ) := by
    intro h
    exact hij (Fin.ext (Int.ofNat.inj h))
  omega

/-- Concrete positive integer diagonal `d_k = k + 1` for `Sp_{2ℓ}` and `SO_{2ℓ+1}`. -/
def posIntDiag (ℓ : ℕ) (k : Fin ℓ) : ℤ := (k.val : ℤ) + 1

/-- `posIntDiag ℓ` is symplectic-regular over `ℤ` for every `ℓ`. -/
theorem posIntDiag_isRegularSp (ℓ : ℕ) : IsRegularSp (posIntDiag ℓ) := by
  refine ⟨?_, ?_⟩
  · intro i j hij
    apply int_isLeftRegular_of_ne_zero
    unfold posIntDiag
    have hne : (i.val : ℤ) ≠ (j.val : ℤ) := fun h => hij (Fin.ext (Int.ofNat.inj h))
    omega
  · intro i j
    apply int_isLeftRegular_of_ne_zero
    unfold posIntDiag
    omega

/-- `posIntDiag ℓ` is odd-orthogonal-regular over `ℤ` for every `ℓ`. -/
theorem posIntDiag_isRegularSOOdd (ℓ : ℕ) : IsRegularSOOdd (posIntDiag ℓ) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i
    apply int_isLeftRegular_of_ne_zero
    unfold posIntDiag
    omega
  · intro i j hij
    exact (posIntDiag_isRegularSp ℓ).1 i j hij
  · intro i j _
    exact (posIntDiag_isRegularSp ℓ).2 i j

/-- Concrete non-vacuity witness over `ℤ` for `rank(SL_n) = rank(sl_n) = n - 1` (`1 ≤ n`). -/
theorem rank_SL_eq_rank_sl_int {n : ℕ} (hn : 1 ≤ n) :
    Nonempty ((Fin (groupRankSL n) → ℤˣ) ≃ SLDiagTorus n ℤ) ∧
    Nonempty ((Fin (lieRankSL n) → ℤ) ≃ slCentralizer n (slIntDiag n)) ∧
    groupRankSL n = lieRankSL n :=
  rank_SL_eq_rank_sl hn (slIntDiag n) (slIntDiag_isRegular n)

/-- Concrete non-vacuity witness over `ℤ` for `rank(Sp_{2ℓ}) = rank(sp_{2ℓ}) = ℓ`. -/
theorem rank_Sp_eq_rank_sp_int (ℓ : ℕ) :
    Nonempty ((Fin (groupRankSp ℓ) → ℤˣ) ≃ SpDiagTorus ℓ ℤ) ∧
    Nonempty ((Fin (lieRankSp ℓ) → ℤ) ≃ spCentralizer ℓ (posIntDiag ℓ)) ∧
    groupRankSp ℓ = lieRankSp ℓ :=
  rank_Sp_eq_rank_sp ℓ (posIntDiag ℓ) (posIntDiag_isRegularSp ℓ)

/-- Concrete non-vacuity witness over `ℤ` for `rank(SO_{2ℓ+1}) = rank(so_{2ℓ+1}) = ℓ`. -/
theorem rank_SO_odd_eq_rank_so_odd_int (ℓ : ℕ) :
    Nonempty ((Fin (groupRankSOOdd ℓ) → ℤˣ) ≃ SODiagTorus ℓ ℤ) ∧
    Nonempty ((Fin (lieRankSOOdd ℓ) → ℤ) ≃ soOddCentralizer ℓ (posIntDiag ℓ)) ∧
    groupRankSOOdd ℓ = lieRankSOOdd ℓ :=
  rank_SO_odd_eq_rank_so_odd ℓ two_isLeftRegular_int (posIntDiag ℓ) (posIntDiag_isRegularSOOdd ℓ)

/-- Concrete unit-difference diagonal `0, 1` on `Fin 2` over `ℤ`, witnessing non-vacuity of
the Lagrange / Cayley–Hamilton cyclic generation theorem over `ℤ` itself. -/
def fin2IntDiag (i : Fin 2) : ℤ := (i.val : ℤ)

theorem fin2IntDiag_unit_diffs :
    ∀ i j : Fin 2, i ≠ j → IsUnit (fin2IntDiag i - fin2IntDiag j) := by
  intro i j hij
  fin_cases i <;> fin_cases j
  · exact False.elim (hij rfl)
  · exact isUnit_neg_one
  · exact isUnit_one
  · exact False.elim (hij rfl)

/-- Concrete `ℤ` instantiation of `commutant_eq_poly_span_of_unit_diffs` on `Fin 2`. -/
theorem commutant_eq_poly_span_fin2_int (A : Op (Fin 2) ℤ) :
    opBracket (opDiag fin2IntDiag) A = opZero ↔
      ∃ p : Polynomial ℤ, p.natDegree ≤ 1 ∧ A = opEvalPoly p (opDiag fin2IntDiag) := by
  simpa using commutant_eq_poly_span_of_unit_diffs fin2IntDiag_unit_diffs A

end NonVacuityInt

end QOU.Core.ClassicalRankCommRing
