import BraidKnotOctonion.BMWPermutation
import Mathlib.GroupTheory.Perm.Sign

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Operators on single factors of a tensor power

`tens A` is `A_0 ⊗ A_1 ⊗ ⋯ ⊗ A_{n-1}` on `V^{⊗n}`, and `site i X` is `X` on the factor `i`.

* `exists_pair`: for fixed operators on the other factors, operators `M` on `V ⊗ V` placed on the
  factors `j`, `j + 1` form a bimodule over the strand operators at `j`. So an identity on `V ⊗ V`
  gives the identity on `V^{⊗n}`.
* `permOp_tens`: the symmetric group permutes the factors, `π (⊗ A_i) = (⊗ A_{π⁻¹ i}) π`.
* `permOp_pair`: an operator `Σ X_a ⊗ Y_a` on the factors `i ≠ j`, in this order, is conjugate to
  the strand operator at `0` by any permutation with `0 ↦ i`, `1 ↦ j`.

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

section General

variable {K V : Type u} [CommRing K] [AddCommGroup V] [Module K V]

/-- `A_0 ⊗ ⋯ ⊗ A_{n-1}` on `V^{⊗n}`. -/
noncomputable def tens : (n : ℕ) → (Fin n → Module.End K V) → Module.End K (TPow K V n)
  | 0, _ => 1
  | n + 1, A => TensorProduct.map (tens n (Fin.init A)) (A (Fin.last n))

lemma tens_succ (n : ℕ) (A : Fin (n + 1) → Module.End K V) :
    tens (n + 1) A = TensorProduct.map (tens n (Fin.init A)) (A (Fin.last n)) := rfl

lemma tens_one : ∀ n, tens n (1 : Fin n → Module.End K V) = 1
  | 0 => rfl
  | n + 1 => by
    rw [tens_succ]
    exact (congrArg (TensorProduct.map · _) (tens_one n)).trans TensorProduct.map_id

lemma tens_mul : ∀ (n : ℕ) (A B : Fin n → Module.End K V), tens n A * tens n B = tens n (A * B)
  | 0, _, _ => one_mul _
  | n + 1, A, B => by
    rw [tens_succ, tens_succ, tens_succ]
    exact (TensorProduct.map_mul _ _ _ _).symm.trans
      (congrArg (TensorProduct.map · _) (tens_mul n _ _))

/-- The operator `X` on the factor `i`. -/
noncomputable def site (n : ℕ) (i : Fin n) (X : Module.End K V) : Module.End K (TPow K V n) :=
  tens n (Function.update 1 i X)

lemma site_mul_site {n : ℕ} {i j : Fin n} (h : i ≠ j) (X Y : Module.End K V) :
    site n i X * site n j Y =
      tens n (Function.update (Function.update 1 i X) j Y) := by
  rw [site, site, tens_mul]
  congr 1
  funext k
  rw [Pi.mul_apply]
  by_cases hj : k = j
  · subst hj
    rw [Function.update_self, Function.update_self, Function.update_of_ne h.symm, Pi.one_apply,
      one_mul]
  · rw [Function.update_of_ne hj, Function.update_of_ne hj, Pi.one_apply, mul_one]

/-- **Operators on two neighbouring factors.** -/
theorem exists_pair : ∀ (n : ℕ) (A : Fin (n + 2) → Module.End K V) (j : Fin (n + 1)),
    ∃ φ : Module.End K (V ⊗[K] V) →ₗ[K] Module.End K (TPow K V (n + 2)),
      (∀ X Y, φ (TensorProduct.map X Y) =
        tens (n + 2) (Function.update (Function.update A j.castSucc X) j.succ Y)) ∧
      ∀ c M, strand c n j * φ M = φ (c * M) ∧ φ M * strand c n j = φ (M * c) := by
  have top (n : ℕ) (A : Fin (n + 2) → Module.End K V) :
      ∃ φ : Module.End K (V ⊗[K] V) →ₗ[K] Module.End K (TPow K V (n + 2)),
      (∀ X Y, φ (TensorProduct.map X Y) = tens (n + 2) (Function.update
        (Function.update A (Fin.last n).castSucc X) (Fin.last n).succ Y)) ∧
      ∀ c M, strand c n n * φ M = φ (c * M) ∧ φ M * strand c n n = φ (M * c) := by
    let a := tens n (Fin.init (Fin.init A))
    let ψ := conjHom (TensorProduct.assoc K (TPow K V n) V V).symm
    refine ⟨ψ.toLinearMap ∘ₗ TensorProduct.mapBilinear (RingHom.id K) _ _ _ _ a, fun X Y => ?_, fun c M => ?_⟩
    · have e0 : Fin.init (Fin.init (Function.update (Function.update A (Fin.last n).castSucc X)
          (Fin.last n).succ Y)) = Fin.init (Fin.init A) := funext fun x => by
        simp only [Fin.init]
        rw [Function.update_of_ne (by simp [Fin.ext_iff]; omega),
          Function.update_of_ne (by simp [Fin.ext_iff]; omega)]
      have e1 : Function.update (Function.update A (Fin.last n).castSucc X)
          (Fin.last n).succ Y (Fin.last (n + 1)) = Y := Function.update_self _ _ _
      have e2 : Fin.init (Function.update (Function.update A (Fin.last n).castSucc X)
          (Fin.last n).succ Y) (Fin.last n) = X := by
        simp only [Fin.init]
        rw [Function.update_of_ne (by simp [Fin.ext_iff]), Function.update_self]
      rw [tens_succ, tens_succ, e0, e1, e2]
      exact TensorProduct.ext_threefold fun u v w => rfl
    · rw [strand_top]
      have h1 : ψ (TensorProduct.map 1 c) * ψ (TensorProduct.map a M) =
          ψ (TensorProduct.map a (c * M)) := by
        rw [← map_mul, ← TensorProduct.map_mul, one_mul]
      have h2 : ψ (TensorProduct.map a M) * ψ (TensorProduct.map 1 c) =
          ψ (TensorProduct.map a (M * c)) := by
        rw [← map_mul, ← TensorProduct.map_mul, mul_one]
      exact ⟨h1, h2⟩
  intro n
  induction n with
  | zero => intro A j; rw [Fin.fin_one_eq_zero j]; exact top 0 A
  | succ n ih =>
    intro A j
    refine Fin.lastCases ?_ (fun j => ?_) j
    · rw [Fin.val_last]; exact top (n + 1) A
    · obtain ⟨φ, h1, h2⟩ := ih (Fin.init A) j
      simp only [Fin.coe_castSucc, strand_succ _ (Nat.lt_succ_iff.1 j.isLt)]
      refine ⟨(TensorProduct.mapBilinear (RingHom.id K) _ _ _ _).flip (A (Fin.last _)) ∘ₗ φ,
        fun X Y => ?_, fun c M => ?_⟩
      · have e1 : Fin.init (Function.update (Function.update A j.castSucc.castSucc X)
            j.castSucc.succ Y) = Function.update (Function.update (Fin.init A) j.castSucc X)
              j.succ Y := by
          rw [← Fin.castSucc_succ, Fin.init_update_castSucc, Fin.init_update_castSucc]
        have e2 : Function.update (Function.update A j.castSucc.castSucc X)
            j.castSucc.succ Y (Fin.last (n + 2)) = A (Fin.last (n + 2)) := by
          rw [← Fin.castSucc_succ, Function.update_of_ne (Fin.castSucc_lt_last _).ne',
            Function.update_of_ne (Fin.castSucc_lt_last _).ne']
        rw [tens_succ, e1, e2, ← h1]
        rfl
      · have e1 : ext1 V (TPow K V (n + 2)) (strand c n j) *
            TensorProduct.map (φ M) (A (Fin.last _)) =
              TensorProduct.map (φ (c * M)) (A (Fin.last _)) := by
          rw [← (h2 c M).1]
          exact (TensorProduct.map_mul _ _ _ _).symm.trans
            (congrArg (TensorProduct.map _) (one_mul _))
        have e2 : TensorProduct.map (φ M) (A (Fin.last _)) *
            ext1 V (TPow K V (n + 2)) (strand c n j) =
              TensorProduct.map (φ (M * c)) (A (Fin.last _)) := by
          rw [← (h2 c M).2]
          exact (TensorProduct.map_mul _ _ _ _).symm.trans
            (congrArg (TensorProduct.map _) (mul_one _))
        exact ⟨e1, e2⟩

/-- An operator `Σ X_a ⊗ Y_a` on the first two factors. -/
lemma sum_site_zero_one {ι : Type*} [Fintype ι] (n : ℕ) (X Y : ι → Module.End K V) :
    ∑ a, site (n + 2) 0 (X a) * site (n + 2) 1 (Y a) =
      strand (∑ a, TensorProduct.map (X a) (Y a)) n 0 := by
  obtain ⟨φ, h1, h2⟩ := exists_pair (K := K) (V := V) n 1 0
  have h0 : φ 1 = 1 := by
    have h := h1 1 1
    rw [TensorProduct.map_one] at h
    rw [h, ← tens_one (n + 2)]
    congr 1
    funext k
    simp only [Function.update_apply, Pi.one_apply, ite_self]
  have h3 := (h2 (∑ a, TensorProduct.map (X a) (Y a)) 1).1
  rw [h0, mul_one, mul_one, map_sum] at h3
  refine Eq.trans ?_ h3.symm
  exact Finset.sum_congr rfl fun a _ => by
    rw [h1, site_mul_site (by simp)]; rfl

end General

section Permutation

variable {K : Type u} [CommRing K] {N : ℕ}

/-- **The symmetric group permutes the factors.** -/
theorem permOp_tens (n : ℕ) (π : Perm (Fin n)) (A : Fin n → Module.End K (Fin N → K)) :
    permOp n π * tens n A = tens n (A ∘ (π⁻¹ : Perm (Fin n))) * permOp n π := by
  obtain _ | _ | n := n
  · rw [Subsingleton.elim π 1, map_one, one_mul, mul_one]; rfl
  · rw [show π = 1 from Equiv.ext fun x => Subsingleton.elim (α := Fin 1) _ _, map_one, one_mul,
      mul_one]
    rfl
  have hπ : π ∈ Submonoid.closure
      (Set.range fun i : Fin (n + 1) => swap i.castSucc i.succ) := by
    rw [Perm.mclosure_swap_castSucc_succ]; exact Submonoid.mem_top π
  revert A
  induction hπ using Submonoid.closure_induction with
  | one => intro A; rw [map_one, one_mul, mul_one]; rfl
  | mul x y _ _ hx hy =>
    intro A
    rw [map_mul, mul_assoc, hy, ← mul_assoc, hx, mul_assoc, mul_inv_rev]; rfl
  | mem x hx =>
    obtain ⟨j, rfl⟩ := hx
    intro A
    obtain ⟨φ, h1, h2⟩ := exists_pair (K := K) (V := Fin N → K) (n) A j
    have hP := permOp_adjSwap (K := K) (N := N) n j
    rw [KZHolonomy.adjSwap] at hP
    have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
    have e1 : tens (n + 2) A = φ (TensorProduct.map (A j.castSucc) (A j.succ)) := by
      rw [h1, Function.update_eq_self, Function.update_eq_self]
    have e2 : tens (n + 2) (A ∘ ((swap j.castSucc j.succ)⁻¹ : Perm (Fin (n + 2)))) =
        φ (TensorProduct.map (A j.succ) (A j.castSucc)) := by
      rw [h1, swap_inv]
      congr 1
      funext k
      rw [Function.comp_apply, swap_apply_def]
      by_cases h : k = j.succ
      · subst h; rw [if_neg hne.symm, if_pos rfl, Function.update_self]
      · by_cases h' : k = j.castSucc
        · subst h'
          rw [if_pos rfl, Function.update_of_ne h, Function.update_self]
        · rw [if_neg h', if_neg h, Function.update_of_ne h, Function.update_of_ne h']
    rw [hP, e2, e1, (h2 _ _).1, (h2 _ _).2]
    exact congrArg φ (TensorProduct.ext' fun x y => rfl)

/-- `π X^{(i)} = X^{(π i)} π`. -/
lemma permOp_site (n : ℕ) (π : Perm (Fin n)) (i : Fin n) (X : Module.End K (Fin N → K)) :
    permOp n π * site n i X = site n (π i) X * permOp n π := by
  rw [site, permOp_tens, site]
  congr 2
  funext k
  simp only [Function.comp_apply, Function.update_apply, Pi.one_apply, Perm.inv_eq_iff_eq]

/-- **An operator `Σ X_a ⊗ Y_a` on the factors `i`, `j`** is the strand operator at `0`,
conjugated by a permutation with `0 ↦ i`, `1 ↦ j`. -/
theorem permOp_pair {ι : Type*} [Fintype ι] (n : ℕ) (π : Perm (Fin (n + 2)))
    (X Y : ι → Module.End K (Fin N → K)) :
    ∑ a, site (n + 2) (π 0) (X a) * site (n + 2) (π 1) (Y a) =
      permOp (n + 2) π * strand (∑ a, TensorProduct.map (X a) (Y a)) n 0 *
        permOp (n + 2) π⁻¹ := by
  rw [← sum_site_zero_one, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← mul_assoc, permOp_site, mul_assoc, mul_assoc, ← mul_assoc _ (site _ 1 _), permOp_site,
    mul_assoc, ← map_mul, mul_inv_cancel, map_one (permOp (n + 2)), mul_one]

end Permutation

end QOU.KohnoBCD.BMWTensor
