import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL
import MathlibExt.GradingOfCoaction

/-!
# The torus gradings of `O_q(SL_n)`

The maximal torus acts on `O_q(SL_n)` from the left and from the right. Let `ρ` and `κ` be integer
vectors of length `n` with sum zero. The circle that acts by `ρ` on the left and by `κ` on the right
gives `x_ij` the weight `ρ_i + κ_j`. The FRT relations are homogeneous for these weights, and the
quantum determinant has weight zero, so they define a `ℤ`-grading (`torusGraded`), over every
commutative ring and for every unit `q`. The adjoint action is the case `κ = -ρ`.

The restriction to the torus (`torusRestrict`) sends `x_ij` to `δ_ij T^{ρ_i}`. It shows that a
product of diagonal generators is not zero.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

open AddMonoidAlgebra

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

/-- FRT arrays stay FRT arrays when the entries carry weights that add over rows and columns. -/
theorem IsFRT.single {B : Type*} [Ring B] [Algebra R B] {y : Fin n → Fin n → B}
    (hy : IsFRT (R := R) (q := q) y) (ρ κ : Fin n → ℤ) :
    IsFRT (R := R) (q := q) fun i j => (single (ρ i + κ j) (y i j) : AddMonoidAlgebra B ℤ) where
  row {i j l} h := by
    rw [single_mul_single, single_mul_single, hy.row h, smul_single, add_comm (ρ i + κ j)]
  col {i k j} h := by
    rw [single_mul_single, single_mul_single, hy.col h, smul_single, add_comm (ρ i + κ j)]
  anti {i k j l} h h' := by
    rw [single_mul_single, single_mul_single, hy.anti h h', add_comm (ρ i + κ j)]
  diag {i k j l} h h' := by
    rw [single_mul_single, single_mul_single, single_mul_single, hy.diag h h', smul_single,
      add_comm (ρ k + κ l), show ρ i + κ l + (ρ k + κ j) = ρ i + κ j + (ρ k + κ l) by ring,
      ← single_add]

theorem prod_ofFn_single {B : Type*} [Ring B] {m : ℕ} (a : Fin m → ℤ) (b : Fin m → B) :
    (List.ofFn fun i => (single (a i) (b i) : AddMonoidAlgebra B ℤ)).prod =
      single (∑ i, a i) (List.ofFn b).prod := by
  induction m with
  | zero => simp [one_def]
  | succ m ih =>
    rw [List.ofFn_succ, List.prod_cons, ih, single_mul_single, List.ofFn_succ, List.prod_cons,
      Fin.sum_univ_succ]

/-- An FRT array of determinant one, with weights that add over rows and columns, gives an algebra
map on `O_q(SL_n)`. -/
noncomputable def weightedLift {B : Type*} [Ring B] [Algebra R B] (y : Fin n → Fin n → B)
    (hy : IsFRT (R := R) (q := q) y) (hd : minor q y Finset.univ Finset.univ = 1)
    (ρ κ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) (hκ : ∑ i, κ i = 0) :
    OqSL R q n →ₐ[R] AddMonoidAlgebra B ℤ :=
  slLift (lift _ (hy.single ρ κ)) (by
    rw [qdet_eq_sum_perm, map_sum]
    have h : ∀ σ : Equiv.Perm (Fin n), lift _ (hy.single ρ κ)
        ((-(q : R)) ^ inversions σ • (List.ofFn fun i => x R q n i (σ i)).prod) =
        single 0 ((-(q : R)) ^ inversions σ • (List.ofFn fun i => y i (σ i)).prod) := by
      intro σ
      rw [map_smul, map_list_prod, List.map_ofFn]
      simp only [Function.comp_def, lift_x]
      rw [prod_ofFn_single, Finset.sum_add_distrib, Equiv.sum_comp σ κ, hρ, hκ, add_zero,
        smul_single]
    rw [Finset.sum_congr rfl fun σ _ => h σ]
    exact (map_sum (AddMonoidAlgebra.singleAddHom (R := B) (0 : ℤ)) _ _).symm.trans (by
      change single 0 _ = _
      rw [← det_eq_sum_perm, hd, one_def]))

theorem weightedLift_slx {B : Type*} [Ring B] [Algebra R B] {y : Fin n → Fin n → B}
    {hy : IsFRT (R := R) (q := q) y} {hd : minor q y Finset.univ Finset.univ = 1}
    {ρ κ : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} {hκ : ∑ i, κ i = 0} (i j : Fin n) :
    weightedLift y hy hd ρ κ hρ hκ (slx R q n i j) = single (ρ i + κ j) (y i j) := by
  rw [weightedLift, slx, slLift_toSL, lift_x]

variable (R q) in
/-- The action of the circle `(ρ, κ)` on the left and on the right. -/
noncomputable def torusCoact (ρ κ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) (hκ : ∑ i, κ i = 0) :
    OqSL R q n →ₐ[R] AddMonoidAlgebra (OqSL R q n) ℤ :=
  weightedLift _ isFRT_slx det_slx ρ κ hρ hκ

variable {ρ κ : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} {hκ : ∑ i, κ i = 0}

theorem torusCoact_slx (i j : Fin n) :
    torusCoact R q ρ κ hρ hκ (slx R q n i j) = single (ρ i + κ j) (slx R q n i j) :=
  weightedLift_slx i j

variable (R q) in
/-- The grading of `O_q(SL_n)` by the weights of the circle `(ρ, κ)`. -/
noncomputable abbrev torusWeight (ρ κ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) (hκ : ∑ i, κ i = 0) :
    ℤ → Submodule R (OqSL R q n) :=
  GradingOfCoaction.weightSpace (torusCoact R q ρ κ hρ hκ)

theorem slx_mem (i j : Fin n) : slx R q n i j ∈ torusWeight R q ρ κ hρ hκ (ρ i + κ j) :=
  torusCoact_slx i j

/-- **The torus gradings.** -/
noncomputable instance torusGraded : GradedAlgebra (torusWeight R q ρ κ hρ hκ) :=
  GradingOfCoaction.gradedAlgebra _ (adjoin_slx R q n) (by
    rintro _ ⟨⟨i, j⟩, rfl⟩
    exact ⟨_, slx_mem i j⟩)

variable (R q) in
/-- Restriction to the circle `ρ` in the torus: `x_ij` goes to `T^{ρ_i}` if `i = j`, and to zero
otherwise. -/
noncomputable def torusRestrict (ρ : Fin n → ℤ) (hρ : ∑ i, ρ i = 0) :
    OqSL R q n →ₐ[R] AddMonoidAlgebra R ℤ :=
  weightedLift (fun i j => if i = j then 1 else 0) isFRT_one ((minor_one _ _).trans (if_pos rfl))
    ρ 0 hρ (by simp)

theorem torusRestrict_slx (i j : Fin n) :
    torusRestrict R q ρ hρ (slx R q n i j) = if i = j then single (ρ i) 1 else 0 := by
  rw [torusRestrict, weightedLift_slx, Pi.zero_apply, add_zero]
  split_ifs
  · rfl
  · rw [single_zero]

section StrandProduct

open Finset

variable {m : ℕ}

variable (R q) in
/-- The product of the matrix coefficients `x_{c(k), d(k)}` over the strands. -/
noncomputable def strandProd (c d : Fin m → Fin n) : OqSL R q n :=
  (List.ofFn fun k => slx R q n (c k) (d k)).prod

theorem strandProd_mem (c d : Fin m → Fin n) : strandProd R q c d ∈
    torusWeight R q ρ κ hρ hκ (∑ k, ρ (c k) + ∑ k, κ (d k)) := by
  have h := SetLike.list_prod_ofFn_mem_graded (A := torusWeight R q ρ κ hρ hκ) _
    (fun k => slx R q n (c k) (d k)) fun k => slx_mem (c k) (d k)
  rwa [List.sum_ofFn, sum_add_distrib] at h

theorem smul_strandProd_mem (a : R) (c d : Fin m → Fin n) : a • strandProd R q c d ∈
    torusWeight R q ρ κ hρ hκ (∑ k, ρ (c k) + ∑ k, κ (d k)) :=
  Submodule.smul_mem _ a (strandProd_mem c d)

theorem torusRestrict_strandProd (c d : Fin m → Fin n) :
    torusRestrict R q ρ hρ (strandProd R q c d) =
      if c = d then single (∑ k, ρ (c k)) 1 else 0 := by
  rw [strandProd, map_list_prod, List.map_ofFn]
  simp only [Function.comp_def, torusRestrict_slx]
  split_ifs with h
  · subst h
    simp only [if_true]
    rw [prod_ofFn_single]
    simp [List.ofFn_const]
  · obtain ⟨k, hk⟩ := Function.ne_iff.1 h
    exact List.prod_eq_zero (List.mem_ofFn.2 ⟨k, if_neg hk⟩)

end StrandProduct

end QOU.AlgebraicSubstrate.OqMat
