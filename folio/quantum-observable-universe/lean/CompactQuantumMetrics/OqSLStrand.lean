import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL
import Mathlib.Algebra.Category.ModuleCat.EpiMono
import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.DualQuasiBialgebra.LinearTensor
import MathlibExt.DualQuasiBialgebra.OfBialgebra
import MathlibExt.KoszulPair.QuantumStrand

/-!
# The strand of degree `k` from `O_q(SL_k)`

Over every commutative ring `R` and for every unit `q`, the standard comodule `Y = R^k` of `O_q(SL_k)`, `k ≥ 2`, has a
volume form of degree `k` in the category of comodules.

* `sum_quantumForm_row`, `sum_quantumForm_col`: the `q`-antisymmetric tensor is invariant, in the rows and in the
  columns of an array with the FRT relations and determinant one.
* `strand`, `strandForm`: the standard comodule and its volume form `Y^{⊗k} ⟶ 𝟙`, with its coform. In degree two they
  satisfy the snake identities (`snakes_two`).
* `strandForm_coeff`: the coform has the coefficients of `quantumForm`.
* `strand_exact`: the chain of the form is exact (N2), and its ring grows like a power (N0), over every nonzero algebra.
* `state_weight`, `no_self_pairing`, `pair_state_two`: the torus acts trivially on a state, so for `k ≥ 3` the strand has
  no pairing with itself, and for `k = 2` a state of two strands uses two different letters.
* `strand_noetherAxioms`: N0 and N2 hold for every `k ≥ 2`.

No `q`-integer is inverted, `q = 1` and roots of unity are included, and no crossing is used.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqMat

open QExterior MathlibExt.RegularRank

section Array

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {B : Type*} [Ring B] [Algebra R B]

/-- A product of `n` generators is a multiple of the top one. -/
theorem prod_gen_top (v : Fin n → Fin n) : (List.ofFn fun i => gen R (-(q : R)) (v i)).prod =
    quantumForm (fun _ _ => q) (List.ofFn v) • basis (Fin n) R (-(q : R)) Finset.univ := by
  rw [prod_gen, quantumForm_ofFn]
  split_ifs with h
  · rw [Finset.image_univ_of_surjective (Finite.surjective_of_injective h)]; rfl
  · rw [zero_smul]

/-- **The `q`-antisymmetric tensor is invariant**, in the rows. -/
theorem sum_quantumForm_row {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (hd : minor q y Finset.univ Finset.univ = 1) (v : Fin n → Fin n) :
    ∑ w : Fin n → Fin n, quantumForm (fun _ _ => q) (List.ofFn w) • (List.ofFn fun i => y (v i) (w i)).prod =
      quantumForm (fun _ _ => q) (List.ofFn v) • (1 : B) := by
  have h1 : coact hy (List.ofFn fun i => gen R (-(q : R)) (v i)).prod =
      (List.ofFn fun i => coactArray q y (v i)).prod := by
    rw [map_list_prod, List.map_ofFn]
    congr 2
    funext i
    exact lift_gen _ (isQExterior_coactArray hy) (v i)
  have h2 : coact hy (basis (Fin n) R (-(q : R)) Finset.univ) = 1 ⊗ₜ[R] basis (Fin n) R (-(q : R)) Finset.univ := by
    rw [coact_basis, Finset.sum_eq_single Finset.univ, hd]
    · intro J _ hJ
      rw [minor_eq_zero hy, TensorProduct.zero_tmul]
      rw [Finset.card_univ]
      exact fun h => hJ (Finset.eq_univ_of_card J h.symm)
    · simp
  rw [prod_gen_top, map_smul, h2, prod_coactArray, TensorProduct.smul_tmul'] at h1
  simp only [prod_gen_top, TensorProduct.tmul_smul, TensorProduct.smul_tmul'] at h1
  rw [← TensorProduct.sum_tmul] at h1
  have h3 := congrFun (coeff_unique (q := q)
    (c := fun J => if J = Finset.univ then quantumForm (fun _ _ => q) (List.ofFn v) • (1 : B) else 0)
    (d := fun J => if J = Finset.univ then ∑ w : Fin n → Fin n, quantumForm (fun _ _ => q) (List.ofFn w) •
      (List.ofFn fun i => y (v i) (w i)).prod else 0) (by simpa [TensorProduct.ite_tmul] using h1)) Finset.univ
  simpa using h3.symm

/-- **The `q`-antisymmetric tensor is invariant**, in the columns. -/
theorem sum_quantumForm_col {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (hd : minor q y Finset.univ Finset.univ = 1) (v : Fin n → Fin n) :
    ∑ w : Fin n → Fin n, quantumForm (fun _ _ => q) (List.ofFn w) • (List.ofFn fun i => y (w i) (v i)).prod =
      quantumForm (fun _ _ => q) (List.ofFn v) • (1 : B) :=
  sum_quantumForm_row hy.transpose ((minor_transpose hy _ _).trans hd) v

end Array

open CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt MathlibExt.CriticalPoint Module

universe u

variable (R : Type u) [CommRing R] (q : Rˣ) (n : ℕ)

/-- The comodules of `O_q(SL_n)`. -/
abbrev SLCat := Comod (ofBialgebra R (OqSL R q n))

/-- `e_j ↦ ∑ e_i ⊗ x_ij`. -/
noncomputable def strandρ : (Fin n → R) →ₗ[R] (Fin n → R) ⊗[R] OqSL R q n :=
  (Pi.basisFun R (Fin n)).constr R fun j => ∑ i, Pi.basisFun R (Fin n) i ⊗ₜ[R] slx R q n i j

theorem strandρ_basis (j : Fin n) : strandρ R q n (Pi.basisFun R (Fin n) j) =
    ∑ i, Pi.basisFun R (Fin n) i ⊗ₜ[R] slx R q n i j := Basis.constr_basis _ _ _ _

/-- **The strand**: the standard comodule of `O_q(SL_n)`. -/
noncomputable def strand : SLCat R q n where
  carrier := Fin n → R
  coaction :=
    { ρ := strandρ R q n
      coassoc := LinearMap.congr_fun (f := (TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ
        TensorProduct.map (strandρ R q n) .id ∘ₗ strandρ R q n)
        (g := TensorProduct.map .id Coalgebra.comul ∘ₗ strandρ R q n) ((Pi.basisFun R (Fin n)).ext fun j => by
          simp only [LinearMap.comp_apply, strandρ_basis, map_sum, TensorProduct.map_tmul, sl_comul_x,
            TensorProduct.sum_tmul, TensorProduct.tmul_sum]
          exact Finset.sum_comm)
      rid_counit := LinearMap.congr_fun (f := (TensorProduct.rid R _).toLinearMap ∘ₗ
        TensorProduct.map .id Coalgebra.counit ∘ₗ strandρ R q n) (g := .id) ((Pi.basisFun R (Fin n)).ext fun j => by
          simp only [LinearMap.comp_apply, strandρ_basis, map_sum, TensorProduct.map_tmul, sl_counit_x]
          simp) }

/-- The basis of words of `Y^{⊗(m+1)}`. -/
noncomputable def words : ∀ m, Basis (Fin (m + 1) → Fin n) R (pow (strand R q n) m).carrier
  | 0 => (Pi.basisFun R (Fin n)).reindex (Equiv.funUnique (Fin 1) (Fin n)).symm
  | m + 1 => ((words m).tensorProduct (Pi.basisFun R (Fin n))).reindex
      ((Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => Fin n))

theorem words_zero (f : Fin 1 → Fin n) : words R q n 0 f = Pi.basisFun R (Fin n) (f 0) :=
  (Basis.reindex_apply (Pi.basisFun R (Fin n)) _ f).trans rfl

theorem words_succ (m : ℕ) (f : Fin (m + 2) → Fin n) : words R q n (m + 1) f =
    words R q n m (Fin.init f) ⊗ₜ[R] Pi.basisFun R (Fin n) (f (Fin.last _)) :=
  (Basis.reindex_apply ((words R q n m).tensorProduct (Pi.basisFun R (Fin n))) _ f).trans
    (Basis.tensorProduct_apply _ _ _ _)

theorem mul_sum_sum_comm {ι κ M N H : Type*} [Fintype ι] [Fintype κ] [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N] [Ring H] [Algebra R H] (x : ι → M) (a : ι → H) (y : κ → N) (b : κ → H) :
    TensorProduct.map (.id : M ⊗[R] N →ₗ[R] M ⊗[R] N) (LinearMap.mul' R H)
      (TensorProduct.tensorTensorTensorComm R M H N H ((∑ k, x k ⊗ₜ[R] a k) ⊗ₜ[R] ∑ l, y l ⊗ₜ[R] b l)) =
      ∑ l, ∑ k, (x k ⊗ₜ[R] y l) ⊗ₜ[R] (a k * b l) := by
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
  rfl

theorem prod_ofFn_last {M : Type*} [Monoid M] {m : ℕ} (f : Fin (m + 1) → M) :
    (List.ofFn f).prod = (List.ofFn fun i : Fin m => f i.castSucc).prod * f (Fin.last m) := by
  rw [List.ofFn_succ', List.concat_eq_append, List.prod_append, List.prod_singleton]

/-- **The coaction on words.** -/
theorem words_coaction : ∀ (m : ℕ) (f : Fin (m + 1) → Fin n), (pow (strand R q n) m).coaction.ρ (words R q n m f) =
    ∑ g, words R q n m g ⊗ₜ[R] (List.ofFn fun i => slx R q n (g i) (f i)).prod
  | 0, f => by
    rw [words_zero]
    refine (strandρ_basis R q n (f 0)).trans ?_
    rw [← (Equiv.funUnique (Fin 1) (Fin n)).symm.sum_comp]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [words_zero, List.ofFn_succ, List.ofFn_zero, List.prod_singleton]; rfl
  | m + 1, f => by
    rw [words_succ]
    refine (congrArg (fun z => TensorProduct.map .id (LinearMap.mul' R (OqSL R q n))
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ z)) (congrArg₂ (· ⊗ₜ[R] ·) (words_coaction m (Fin.init f))
        (strandρ_basis R q n (f (Fin.last _))))).trans ?_
    refine (mul_sum_sum_comm R _ _ _ _).trans (.trans ?_ ((Fintype.sum_prod_type _).symm.trans
      ((Fin.snocEquiv fun _ : Fin (m + 2) => Fin n).sum_comp _)))
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun g _ => ?_
    have h1 : Fin.init ((Fin.snocEquiv fun _ : Fin (m + 2) => Fin n) (a, g)) = g := Fin.init_snoc _ _
    have h2 : (Fin.snocEquiv fun _ : Fin (m + 2) => Fin n) (a, g) (Fin.last _) = a :=
      Fin.snoc_last (α := fun _ => Fin n) a g
    have h3 : ∀ i : Fin (m + 1), (Fin.snocEquiv fun _ : Fin (m + 2) => Fin n) (a, g) i.castSucc = g i :=
      fun i => Fin.snoc_castSucc (α := fun _ => Fin n) a g i
    have h4 : (List.ofFn fun i : Fin (m + 1) => slx R q n ((Fin.snocEquiv fun _ : Fin (m + 2) => Fin n) (a, g) i.castSucc)
        (f i.castSucc)).prod = (List.ofFn fun i => slx R q n (g i) (Fin.init f i)).prod := by simp only [h3]; rfl
    rw [words_succ, h1, h2]
    exact congrArg (fun z => (words R q n m g ⊗ₜ[R] Pi.basisFun R (Fin n) a) ⊗ₜ[R] z)
      (((prod_ofFn_last _).trans (by rw [h4, h2])).symm)

/-! ### The volume form -/

section Form

variable (i : ℕ)

local notation "𝒴" => strand R q (i + 2)
local notation "ψ" => quantumForm (K := R) (k := i + 2) fun _ _ => q

/-- The `q`-antisymmetric tensor of degree `i + 2`. -/
noncomputable def formTensor : (pow 𝒴 (i + 1)).carrier := ∑ w, ψ (List.ofFn w) • words R q (i + 2) (i + 1) w

/-- The coform `𝟙 ⟶ Y^{⊗(i+2)}`. -/
noncomputable def formC : 𝟙_ (SLCat R q (i + 2)) ⟶ pow 𝒴 (i + 1) :=
  Comod.homMk (LinearMap.toSpanSingleton R _ (formTensor R q i)) (LinearMap.ext_ring (by
    refine (congrArg (pow 𝒴 (i + 1)).coaction.ρ (one_smul R (formTensor R q i))).trans (.trans ?_
      (congrArg (· ⊗ₜ[R] (1 : OqSL R q (i + 2))) (one_smul R (formTensor R q i))).symm)
    simp only [formTensor, map_sum, map_smul, words_coaction, Finset.smul_sum]
    rw [Finset.sum_comm, TensorProduct.sum_tmul]
    refine Finset.sum_congr rfl fun v _ => ?_
    simp only [← TensorProduct.tmul_smul]
    rw [← TensorProduct.tmul_sum, sum_quantumForm_row isFRT_slx det_slx v, TensorProduct.tmul_smul,
      TensorProduct.smul_tmul']))

/-- The projection of `Y^{⊗(i+2)}` onto its top exterior power. -/
noncomputable def formP : pow 𝒴 (i + 1) ⟶ 𝟙_ (SLCat R q (i + 2)) :=
  Comod.homMk ((words R q (i + 2) (i + 1)).constr R fun w => ψ (List.ofFn w))
    ((words R q (i + 2) (i + 1)).ext fun v => by
      refine (congrArg (fun z : R => z ⊗ₜ[R] (1 : OqSL R q (i + 2)))
        ((words R q (i + 2) (i + 1)).constr_basis R (fun w => ψ (List.ofFn w)) v)).trans ?_
      refine .trans ?_ (congrArg (TensorProduct.map _ .id) (words_coaction R q (i + 2) (i + 1) v)).symm
      simp only [map_sum, TensorProduct.map_tmul, Basis.constr_basis, LinearMap.id_apply]
      have h := sum_quantumForm_col (isFRT_slx (R := R) (q := q) (n := i + 2)) det_slx v
      calc ψ (List.ofFn v) ⊗ₜ[R] (1 : OqSL R q (i + 2)) = (1 : R) ⊗ₜ[R] (ψ (List.ofFn v) • (1 : OqSL R q (i + 2))) := by
            rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]
        _ = _ := by
            rw [← h, TensorProduct.tmul_sum]
            refine Finset.sum_congr rfl fun w _ => ?_
            rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one])

theorem formP_words (w : Fin (i + 2) → Fin (i + 2)) :
    (formP R q i).lin (words R q (i + 2) (i + 1) w) = ψ (List.ofFn w) :=
  (words R q (i + 2) (i + 1)).constr_basis R (fun w => ψ (List.ofFn w)) w

theorem quantumForm_id : ψ (List.ofFn id) = 1 := by
  rw [quantumForm_ofFn, ite_eq_left Function.injective_id, Finset.filter_false_of_mem, Finset.card_empty, pow_zero]
  rintro ⟨a, b⟩ - ⟨h1, h2⟩
  exact lt_asymm h1 h2

instance : Epi (formP R q i) where
  left_cancellation {Z} g h hgh := Comod.Hom.ext (LinearMap.ext_ring (by
    have h1 := LinearMap.congr_fun (congrArg Comod.Hom.lin hgh) (words R q (i + 2) (i + 1) id)
    change g.lin ((formP R q i).lin _) = h.lin ((formP R q i).lin _) at h1
    rwa [formP_words, quantumForm_id] at h1))

end Form

/-! ### Characters of the torus, and no self-pairing -/

section Torus

variable {R q n} {B : Type*} [CommRing B] [Algebra R B]

theorem isFRT_diagonal (t : Fin n → B) : IsFRT (R := R) (q := q) fun i j => if i = j then t i else 0 where
  row {i j l} h := by
    by_cases h1 : i = j
    · subst h1; simp [h.ne]
    · simp [h1]
  col {i k j} h := by
    by_cases h1 : i = j
    · subst h1; simp [h.ne']
    · simp [h1]
  anti _ _ := mul_comm _ _
  diag {i k j l} h h' := by
    have : ¬ (i = l ∧ k = j) := by rintro ⟨rfl, rfl⟩; exact lt_asymm h h'
    by_cases h1 : i = l
    · have h2 : k ≠ j := fun e => this ⟨h1, e⟩
      simp [h2, mul_comm]
    · simp [h1, mul_comm]

/-- The point `t` of the torus, with values in a commutative algebra. -/
noncomputable def torusHom (t : Fin n → B) (ht : ∏ i, t i = 1) : OqSL R q n →ₐ[R] B :=
  slLift (lift _ (isFRT_diagonal t)) (by
    rw [qdet_eq_sum_perm, map_sum, Finset.sum_eq_single 1]
    · rw [map_smul, map_list_prod, List.map_ofFn, List.prod_ofFn]
      have h0 : inversions (1 : Equiv.Perm (Fin n)) = 0 := by
        rw [inversions, Finset.filter_false_of_mem, Finset.card_empty]
        rintro ⟨a, b⟩ - ⟨h1, h2⟩
        exact lt_asymm h1 h2
      rw [h0, pow_zero, one_smul]
      simp [lift_x, ht]
    · intro σ _ hσ
      obtain ⟨i, hi⟩ : ∃ i, σ i ≠ i := by
        by_contra hc; push Not at hc; exact hσ (Equiv.ext hc)
      rw [map_smul, map_list_prod, List.map_ofFn, List.prod_ofFn,
        Finset.prod_eq_zero (Finset.mem_univ i) (by simp [lift_x, hi.symm]), smul_zero]
    · simp)

theorem torusHom_slx (t : Fin n → B) (ht : ∏ i, t i = 1) (i j : Fin n) :
    torusHom (q := q) t ht (slx R q n i j) = if i = j then t i else 0 := by
  rw [torusHom, slx, slLift_toSL, lift_x]

/-- **The weight of a state**: a coefficient of a state of `Y^{⊗(m+1)}` is fixed by every point of the torus. -/
theorem state_weight (t : Fin n → B) (ht : ∏ i, t i = 1) {m : ℕ} (c : 𝟙_ (SLCat R q n) ⟶ pow (strand R q n) m)
    (f : Fin (m + 1) → Fin n) : (words R q n m).repr (c.lin (1 : R)) f • ∏ i, t (f i) =
      (words R q n m).repr (c.lin (1 : R)) f • (1 : B) := by
  have h : (pow (strand R q n) m).coaction.ρ (c.lin (1 : R)) = c.lin (1 : R) ⊗ₜ[R] (1 : OqSL R q n) :=
    LinearMap.congr_fun (Comod.hom_comm c) (1 : R)
  generalize c.lin (1 : R) = v at h ⊢
  have h1 := congrArg (fun z => TensorProduct.lid R B (TensorProduct.map ((words R q n m).coord f)
    (torusHom (q := q) t ht).toLinearMap z)) h
  have h2 : ∀ z, TensorProduct.lid R B (TensorProduct.map ((words R q n m).coord f) (torusHom (q := q) t ht).toLinearMap
      ((pow (strand R q n) m).coaction.ρ z)) = (words R q n m).repr z f • ∏ i, t (f i) := by
    intro z
    refine LinearMap.congr_fun (f := (TensorProduct.lid R B).toLinearMap ∘ₗ TensorProduct.map ((words R q n m).coord f)
      (torusHom (q := q) t ht).toLinearMap ∘ₗ (pow (strand R q n) m).coaction.ρ)
      (g := ((words R q n m).coord f).smulRight (∏ i, t (f i))) ((words R q n m).ext fun g => ?_) z
    simp only [LinearMap.comp_apply, words_coaction, map_sum, TensorProduct.map_tmul, LinearEquiv.coe_coe,
      TensorProduct.lid_tmul, Basis.coord_apply, Basis.repr_self, LinearMap.smulRight_apply, AlgHom.toLinearMap_apply,
      map_list_prod, List.map_ofFn, List.prod_ofFn, Function.comp_def, torusHom_slx, Finsupp.single_apply, ite_smul,
      one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    split_ifs with hg
    · subst hg; simp
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 hg
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [ite_eq_right (Ne.symm hi)])
  refine (h2 v).symm.trans (h1.trans ?_)
  simp

open LaurentPolynomial in
/-- A state of a pair of strands has no part at the word `f`, if some letter is not in `f`. -/
theorem pair_state_coord (c : 𝟙_ (SLCat R q n) ⟶ pow (strand R q n) 1) (f : Fin 2 → Fin n) {b : Fin n} (h0' : b ≠ f 0)
    (h1' : b ≠ f 1) : (words R q n 1).repr (c.lin (1 : R)) f = 0 := by
  let w : Fin n → ℤ := Pi.single (f 0) 1 - Pi.single b 1
  have h := state_weight (B := LaurentPolynomial R) (fun i => T (w i)) (by
    have : ∀ s : Finset (Fin n), ∏ i ∈ s, (T (w i) : LaurentPolynomial R) = T (∑ i ∈ s, w i) := fun s => by
      induction s using Finset.cons_induction with
      | empty => simp
      | cons a s ha ih => rw [Finset.prod_cons, Finset.sum_cons, ih, T_add]
    rw [this]
    simp [w]) c f
  rw [Fin.prod_univ_two, ← T_add] at h
  have hw : w (f 0) + w (f 1) ≠ 0 := by
    have h0 : w (f 0) = 1 := by simp [w, h0'.symm]
    have h1 : 0 ≤ w (f 1) := by
      simp only [w, Pi.sub_apply, Pi.single_eq_of_ne h1'.symm, sub_zero, Pi.single_apply]; split_ifs <;> simp
    omega
  have h2 := congrArg (fun p : LaurentPolynomial R => p.coeff 0) h
  simp only [AddMonoidAlgebra.coeff_smul_apply, T, AddMonoidAlgebra.one_def, AddMonoidAlgebra.coeff_single, Finsupp.single_apply,
    ite_eq_right hw, ite_true, smul_eq_mul, _root_.mul_one] at h2
  exact h2.symm.trans (MulZeroClass.mul_zero _)

/-- **No pair of strands has a state** if there are three letters or more. -/
theorem pair_state_eq_zero (hn : 3 ≤ n) (c : 𝟙_ (SLCat R q n) ⟶ pow (strand R q n) 1) : c = 0 := by
  have key : ∀ f, (words R q n 1).repr (c.lin (1 : R)) f = 0 := fun f => by
    obtain ⟨b, hb⟩ : (({f 0, f 1} : Finset (Fin n))ᶜ).Nonempty := by
      rw [← Finset.card_pos, Finset.card_compl, Fintype.card_fin]
      have := Finset.card_le_two (a := f 0) (b := f 1)
      omega
    have hb' : b ≠ f 0 ∧ b ≠ f 1 := by simpa [not_or] using hb
    exact pair_state_coord c f hb'.1 hb'.2
  refine Comod.Hom.ext (LinearMap.ext_ring ?_)
  exact (words R q n 1).repr.injective (Finsupp.ext fun f => (key f).trans (by
    rw [show (0 : 𝟙_ (SLCat R q n) ⟶ pow (strand R q n) 1).lin (1 : R) = 0 from rfl, map_zero]; rfl))

/-- **With two letters**, a state of a pair of strands is a combination of the two words with different letters. -/
theorem pair_state_two (c : 𝟙_ (SLCat R q 2) ⟶ pow (strand R q 2) 1) : ∃ u v : R, c.lin (1 : R) =
    u • (Pi.basisFun R (Fin 2) 0 ⊗ₜ[R] Pi.basisFun R (Fin 2) 1) +
      v • (Pi.basisFun R (Fin 2) 1 ⊗ₜ[R] Pi.basisFun R (Fin 2) 0) := by
  refine ⟨(words R q 2 1).repr (c.lin (1 : R)) ![0, 1], (words R q 2 1).repr (c.lin (1 : R)) ![1, 0], ?_⟩
  have hw : ∀ a b : Fin 2, words R q 2 1 ![a, b] = Pi.basisFun R (Fin 2) a ⊗ₜ[R] Pi.basisFun R (Fin 2) b := fun a b => by
    rw [words_succ, words_zero]; rfl
  refine ((words R q 2 1).sum_repr (c.lin (1 : R))).symm.trans ?_
  rw [← (finTwoArrowEquiv (Fin 2)).symm.sum_comp, Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, finTwoArrowEquiv_symm_apply]
  rw [pair_state_coord c ![0, 0] (b := 1) (by simp) (by simp), pair_state_coord c ![1, 1] (b := 0) (by simp) (by simp)]
  simp only [zero_smul, _root_.zero_add, _root_.add_zero]
  exact congrArg₂ (· + ·) (congrArg (_ • ·) (hw 0 1)) (congrArg (_ • ·) (hw 1 0))

/-- **The strand has no pairing with itself** if there are three letters or more. -/
theorem no_self_pairing [Nontrivial R] (hn : 3 ≤ n) (e : strand R q n ⊗ strand R q n ⟶ 𝟙_ (SLCat R q n))
    (c : 𝟙_ (SLCat R q n) ⟶ strand R q n ⊗ strand R q n) : ¬ Snakes e c := fun h => by
  obtain rfl : c = 0 := pair_state_eq_zero hn c
  have h1 := LinearMap.congr_fun (congrArg Comod.Hom.lin h.1) (Pi.basisFun R (Fin n) ⟨0, by omega⟩)
  have h2 : (0 : 𝟙_ (SLCat R q n) ⟶ strand R q n ⊗ strand R q n) ▷ strand R q n = 0 :=
    Comod.Hom.ext (TensorProduct.map_zero_left _)
  rw [h2, Limits.zero_comp, Limits.comp_zero] at h1
  have h3 : (0 : Fin n → R) = Pi.basisFun R (Fin n) ⟨0, by omega⟩ := h1
  exact (Pi.basisFun R (Fin n)).ne_zero _ h3.symm

end Torus

/-! ### The axioms N0 and N2 -/

section Axioms

variable {R} (i : ℕ)

local notation "𝒴" => strand R q (i + 2)
local notation "ψ" => quantumForm (K := R) (k := i + 2) fun _ _ => q

/-- A unit, as an isomorphism of the empty strand. -/
noncomputable def unitIso (n : ℕ) (c : Rˣ) : 𝟙_ (SLCat R q n) ≅ 𝟙_ (SLCat R q n) where
  hom := (c : R) • 𝟙 _
  inv := ((c⁻¹ : Rˣ) : R) • 𝟙 _
  hom_inv_id := by rw [Linear.smul_comp, Linear.comp_smul, smul_smul, Units.mul_inv, one_smul, Category.comp_id]
  inv_hom_id := by rw [Linear.smul_comp, Linear.comp_smul, smul_smul, Units.inv_mul, one_smul, Category.comp_id]

theorem quantumForm_two (a b : Fin 2) : quantumForm (K := R) (fun _ _ => q) [a, b] =
    if a = b then 0 else if a = 0 then 1 else -(q : R) := by
  have h1 : ((Finset.univ : Finset (Fin 2)).erase 0).erase 1 = ∅ := by decide
  have h2 : ((Finset.univ : Finset (Fin 2)).erase 1).erase 0 = ∅ := by decide
  have h3 : ((Finset.univ : Finset (Fin 2)).erase 0).filter (· = 0) = ∅ := by decide
  have h4 : ((Finset.univ : Finset (Fin 2)).filter (· = 0)).card = 1 := by decide
  fin_cases a <;> fin_cases b <;> simp [quantumForm, partialForm, frontUnit, h1, h2, h3, h4]

theorem formTensor_two : formTensor R q 0 = (∑ a, ∑ b, quantumForm (K := R) (fun _ _ => q) [a, b] •
    (Pi.basisFun R (Fin 2) a ⊗ₜ[R] Pi.basisFun R (Fin 2) b) : (Fin 2 → R) ⊗[R] (Fin 2 → R)) := by
  refine ((finTwoArrowEquiv (Fin 2)).symm.sum_comp _).symm.trans ((Fintype.sum_prod_type _).trans ?_)
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  refine congrArg (quantumForm (K := R) (fun _ _ => q) [a, b] • ·) ((words_succ R q 2 0 ![a, b]).trans ?_)
  rw [words_zero]; rfl

section Snake

variable {V : Type*} [AddCommGroup V] [Module R V] (e : Fin 2 → V) (f : V ⊗[R] V →ₗ[R] R)
  (hf : ∀ a b, f (e a ⊗ₜ e b) = (((-q)⁻¹ : Rˣ) : R) * quantumForm (K := R) (fun _ _ => q) [a, b])

include hf

theorem snake_left_aux (j : Fin 2) : TensorProduct.rid R _ (TensorProduct.map .id f (TensorProduct.assoc R V V V
    ((∑ a, ∑ b, quantumForm (K := R) (fun _ _ => q) [a, b] • (e a ⊗ₜ[R] e b)) ⊗ₜ[R] e j))) = e j := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  simp only [TensorProduct.sum_tmul, map_sum, ← TensorProduct.smul_tmul', map_smul, TensorProduct.assoc_tmul,
    TensorProduct.map_tmul, hf, TensorProduct.rid_tmul, LinearMap.id_apply, smul_smul, quantumForm_two, inv_neg,
    Units.val_neg]
  fin_cases j <;> simp [Fin.sum_univ_two, hq]

theorem snake_right_aux (j : Fin 2) : TensorProduct.lid R _ (TensorProduct.map f .id ((TensorProduct.assoc R V V V).symm
    (e j ⊗ₜ[R] ∑ a, ∑ b, quantumForm (K := R) (fun _ _ => q) [a, b] • (e a ⊗ₜ[R] e b)))) = e j := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  simp only [TensorProduct.tmul_sum, map_sum, TensorProduct.tmul_smul, map_smul, TensorProduct.assoc_symm_tmul,
    TensorProduct.map_tmul, hf, TensorProduct.lid_tmul, LinearMap.id_apply, smul_smul, quantumForm_two, inv_neg,
    Units.val_neg]
  fin_cases j <;> simp [Fin.sum_univ_two, hq]

end Snake

theorem closing_two (a b : Fin 2) : (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom).lin
    (Pi.basisFun R (Fin 2) a ⊗ₜ[R] Pi.basisFun R (Fin 2) b) =
      (((-q)⁻¹ : Rˣ) : R) * quantumForm (K := R) (fun _ _ => q) [a, b] := by
  have h : words R q 2 1 ![a, b] = Pi.basisFun R (Fin 2) a ⊗ₜ[R] Pi.basisFun R (Fin 2) b :=
    (words_succ R q 2 0 ![a, b]).trans (by rw [words_zero]; rfl)
  exact congrArg (fun z : R => (((-q)⁻¹ : Rˣ) : R) * z)
    ((congrArg (formP R q 0).lin h.symm).trans (formP_words R q 0 ![a, b]))

/-- **The snake identities in degree two.** -/
theorem snakes_two : Snakes (Y := strand R q 2) (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom) (formC R q 0) := by
  have h0 : (formC R q 0).lin (1 : R) = _ := (one_smul R _).trans (formTensor_two q)
  constructor
  · refine Comod.Hom.ext ((Pi.basisFun R (Fin 2)).ext fun j => ?_)
    change TensorProduct.rid R _ (TensorProduct.map .id (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom).lin
      ((α_ (strand R q 2) (strand R q 2) (strand R q 2)).hom.lin
        ((formC R q 0).lin (1 : R) ⊗ₜ[R] Pi.basisFun R (Fin 2) j))) = Pi.basisFun R (Fin 2) j
    rw [h0]
    refine (congrArg (fun z => TensorProduct.rid R _ (TensorProduct.map .id
      (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom).lin z)) (Comod.assocEquiv_ofBialgebra _ _ _ _)).trans ?_
    exact snake_left_aux q (Pi.basisFun R (Fin 2)) _ (closing_two q) j
  · refine Comod.Hom.ext ((Pi.basisFun R (Fin 2)).ext fun j => ?_)
    change TensorProduct.lid R _ (TensorProduct.map (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom).lin .id
      ((α_ (strand R q 2) (strand R q 2) (strand R q 2)).inv.lin
        (Pi.basisFun R (Fin 2) j ⊗ₜ[R] (formC R q 0).lin (1 : R)))) = Pi.basisFun R (Fin 2) j
    rw [h0]
    refine (congrArg (fun z => TensorProduct.lid R _ (TensorProduct.map
      (formP R q 0 ≫ (unitIso q 2 (-q)⁻¹).hom).lin .id z)) (Comod.assoc_inv_lin_apply _ _ _ _)).trans ?_
    exact snake_right_aux q (Pi.basisFun R (Fin 2)) _ (closing_two q) j

/-- **The volume form of the strand**, of degree `i + 2`. -/
noncomputable def strandForm : VolumeForm 𝒴 where
  index := i
  topPower := 𝟙_ _
  topProj := formP R q i
  topProj_epi := inferInstance
  volumeIso := unitIso q (i + 2) (-q)⁻¹
  coform := formC R q i
  snakes := match i with
    | 0 => snakes_two q
    | _ + 1 => trivial

/-- The basis of letters on the fibre. -/
noncomputable def letters (n : ℕ) : Basis (Fin n) R ((Comod.forget (ofBialgebra R (OqSL R q n))).obj (strand R q n)) :=
  Pi.basisFun R (Fin n)

theorem coeffRev_words (n : ℕ) : ∀ (m : ℕ) (l : List (Fin n)) (f : Fin (m + 1) → Fin n),
    Noether.coeffRev (Comod.forget (ofBialgebra R (OqSL R q n))) (strand R q n) (letters q n).coord m l
      (words R q n m f) = if l.reverse = List.ofFn f then 1 else 0
  | 0, [], f => by
    refine (ite_eq_right fun h => ?_).symm
    have := congrArg List.length h
    simp at this
  | 0, [a], f => by
    refine (congrArg ((letters (R := R) q n).coord a) (words_zero R q n f)).trans ?_
    refine ((Pi.basisFun R (Fin n)).repr_self_apply (f 0) a).trans ?_
    simp [eq_comm]
  | 0, a :: b :: l, f => by
    refine (ite_eq_right fun h => ?_).symm
    have := congrArg List.length h
    simp at this
  | m + 1, [], f => by
    refine (ite_eq_right fun h => ?_).symm
    have := congrArg List.length h
    simp at this
  | m + 1, a :: l, f => by
    have h1 : Noether.coeffRev (Comod.forget (ofBialgebra R (OqSL R q n))) (strand R q n) (letters q n).coord (m + 1)
        (a :: l) (words R q n (m + 1) f) = Noether.coeffRev (Comod.forget (ofBialgebra R (OqSL R q n))) (strand R q n)
          (letters q n).coord m l (words R q n m (Fin.init f)) * (Pi.basisFun R (Fin n)).coord a
            (Pi.basisFun R (Fin n) (f (Fin.last _))) :=
      congrArg (Noether.coeffRev (Comod.forget (ofBialgebra R (OqSL R q n))) (strand R q n) (letters q n).coord (m + 1)
        (a :: l)) (words_succ R q n m f)
    have h2 : (a :: l).reverse = List.ofFn f ↔ l.reverse = List.ofFn (Fin.init f) ∧ f (Fin.last _) = a := by
      rw [List.reverse_cons, List.ofFn_succ', List.concat_eq_append]
      exact ⟨fun h => ⟨(List.append_inj' h rfl).1, (List.singleton_inj.1 (List.append_inj' h rfl).2).symm⟩,
        fun h => by rw [h.1, h.2]; rfl⟩
    rw [h1, coeffRev_words n m l, Basis.coord_apply, Basis.repr_self_apply]
    simp only [h2, ite_and, ite_mul, _root_.one_mul, MulZeroClass.zero_mul]

theorem quantumForm_eq_zero {w : List (Fin (i + 2))} (h : w.length ≠ i + 2) : ψ w = 0 := by
  conv_lhs => rw [← List.ofFn_get w]
  rw [quantumForm, partialForm_ofFn, ite_eq_right]
  rintro ⟨h1, h2⟩
  have := Finset.card_image_of_injective Finset.univ h1
  rw [h2, Finset.card_univ, Finset.card_univ, Fintype.card_fin, Fintype.card_fin] at this
  exact h this.symm

/-- **The coform has the coefficients of the quantum form.** -/
theorem strandForm_coeff (w : List (Fin (i + 2))) :
    Noether.coeffRev (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) 𝒴 (letters q (i + 2)).coord _ w.reverse
      (transcribed (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) 𝒴 (strandForm q i).coform) = ψ w := by
  have h0 : transcribed (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) 𝒴 (strandForm q i).coform =
    formTensor R q i := one_smul R _
  rw [h0, formTensor]
  refine (map_sum _ _ _).trans ((Finset.sum_congr rfl fun f _ => (map_smul _ _ _).trans
    (congrArg (ψ (List.ofFn f) • ·) (coeffRev_words q (i + 2) (i + 1) w.reverse f))).trans ?_)
  simp only [List.reverse_reverse]
  by_cases h : w.length = i + 2
  · obtain ⟨f, rfl⟩ : ∃ f : Fin (i + 2) → Fin (i + 2), w = List.ofFn f :=
      ⟨fun a => w.get (a.cast h.symm), (List.ofFn_congr h.symm _).symm ▸ (List.ofFn_get w).symm⟩
    rw [Finset.sum_eq_single f (fun g _ hg => by rw [ite_eq_right fun e => hg (List.ofFn_inj.1 e).symm, smul_zero])
      (by simp), ite_eq_left rfl, smul_eq_mul, _root_.mul_one]
  · rw [quantumForm_eq_zero q i h]
    refine Finset.sum_eq_zero fun f _ => ?_
    rw [ite_eq_right fun e => h (by rw [e, List.length_ofFn]), smul_zero]

/-- **N2, and N0 for the ring of the volume form**, over every nonzero algebra and for every unit `q`. -/
theorem strand_exact (κ : Type u) [CommRing κ] [Nontrivial κ] [Algebra R κ] :
    (formChain (Noether.coefficients (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) 𝒴
      (Algebra.TensorProduct.basis κ (letters q (i + 2))) (strandForm q i).coform) (i + 2)).Exact (i + 2) ∧
    (formChain (Noether.coefficients (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) 𝒴
      (Algebra.TensorProduct.basis κ (letters q (i + 2))) (strandForm q i).coform) (i + 2)).Continuum :=
  Noether.exact_of_quantumForm _ (letters q (i + 2)) (strandForm q i) rfl (strandForm_coeff q i) κ

/-- **N0 and N2 hold for the strand of every degree `k ≥ 2` of `O_q(SL_k)`**, over every nonzero commutative ring and
for every unit `q`. -/
theorem strand_noetherAxioms [Nontrivial R] :
    Noether.NoetherAxioms (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) (strandForm (R := R) q i) := by
  rcases i with _ | i
  · exact Noether.noetherAxioms_of_two_letters _ (strandForm q 0) rfl (letters q 2) fun _ c _ => pair_state_two c
  · exact Noether.noetherAxioms_of_quantumForm _ (letters q (i + 3)) (strandForm q (i + 1)) rfl (strandForm_coeff q (i + 1))
      (no_self_pairing (by omega))

end Axioms

end QOU.AlgebraicSubstrate.OqMat
