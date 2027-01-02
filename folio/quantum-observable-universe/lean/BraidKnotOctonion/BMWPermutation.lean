import BraidKnotOctonion.BMWVectorGenerators
import QOU.Core.KZHolonomyBraidRep
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Permutations of the tensor factors

The symmetric group acts on `(K^N)^{⊗n}` by permuting the factors (`permOp`), on basis vectors by
`e_f ↦ e_{f ∘ π⁻¹}` for `f : Fin n → Fin N`. The transposition of the factors `i`, `i + 1` is the
flip on these factors (`permOp_adjSwap`).
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

/-- Multi-indices as functions. -/
def idxEquiv (N : ℕ) : ∀ n, Idx N n ≃ (Fin n → Fin N)
  | 0 => letI : Unique (Idx N 0) := inferInstanceAs (Unique Unit); Equiv.ofUnique _ _
  | n + 1 => ((idxEquiv N n).prodCongr (Equiv.refl _)).trans
      ((Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => Fin N))

variable {K : Type u} [CommRing K] {N : ℕ}

variable (K N) in
/-- The standard basis of `(K^N)^{⊗n}`, indexed by functions. -/
noncomputable def funBasis (n : ℕ) : Module.Basis (Fin n → Fin N) K (TPow K (Fin N → K) n) :=
  (powBasis K N n).reindex (idxEquiv N n)

lemma funBasis_succ (n : ℕ) (f : Fin (n + 1) → Fin N) :
    funBasis K N (n + 1) f = funBasis K N n (Fin.init f) ⊗ₜ[K] e (f (Fin.last n)) := by
  have h : (idxEquiv N (n + 1)).symm f = ((idxEquiv N n).symm (Fin.init f), f (Fin.last n)) := by
    refine (Equiv.symm_apply_eq _).2 ?_
    refine (Fin.snoc_init_self f).symm.trans ?_
    change _ = Fin.snoc (α := fun _ => Fin N) (idxEquiv N n ((idxEquiv N n).symm (Fin.init f)))
      (f (Fin.last n))
    rw [Equiv.apply_symm_apply]
  rw [funBasis, funBasis, Module.Basis.reindex_apply, Module.Basis.reindex_apply, h]
  exact Module.Basis.tensorProduct_apply _ _ _ _

/-- The action of the symmetric group on the tensor factors. -/
noncomputable def permOp (n : ℕ) : Perm (Fin n) →* Module.End K (TPow K (Fin N → K) n) where
  toFun π := ((funBasis K N n).constr K) fun f => funBasis K N n (f ∘ (π⁻¹ : Perm (Fin n)))
  map_one' := (funBasis K N n).ext fun f => by
    rw [Module.Basis.constr_basis, inv_one]; rfl
  map_mul' π τ := (funBasis K N n).ext fun f => by
    rw [Module.End.mul_apply, Module.Basis.constr_basis, Module.Basis.constr_basis,
      Module.Basis.constr_basis, mul_inv_rev]
    rfl

lemma permOp_apply (n : ℕ) (π : Perm (Fin n)) (f : Fin n → Fin N) :
    permOp n π (funBasis K N n f) = funBasis K N n (f ∘ (π⁻¹ : Perm (Fin n))) :=
  Module.Basis.constr_basis _ _ _ _

/-- The flip of two factors. -/
lemma strand_comm_apply (n : ℕ) : ∀ (i : Fin (n + 1)) (f : Fin (n + 2) → Fin N),
    strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n i (funBasis K N (n + 2) f) =
      funBasis K N (n + 2) (f ∘ swap i.castSucc i.succ) := by
  have top (n : ℕ) (f : Fin (n + 2) → Fin N) :
      last (TPow K (Fin N → K) n) (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap
        (funBasis K N (n + 2) f) =
      funBasis K N (n + 2) (f ∘ swap (Fin.last n).castSucc (Fin.last n).succ) := by
    rw [funBasis_succ, funBasis_succ, funBasis_succ, funBasis_succ]
    have e1 : Fin.init (Fin.init (f ∘ swap (Fin.last n).castSucc (Fin.last n).succ)) =
        Fin.init (Fin.init f) := funext fun x => by
      simp only [Fin.init, Function.comp_apply]
      rw [swap_apply_of_ne_of_ne (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)]
    have e2 : (f ∘ swap (Fin.last n).castSucc (Fin.last n).succ) (Fin.last (n + 1)) =
        Fin.init f (Fin.last n) := congrArg f (swap_apply_right _ _)
    have e3 : Fin.init (f ∘ swap (Fin.last n).castSucc (Fin.last n).succ) (Fin.last n) =
        f (Fin.last (n + 1)) := congrArg f (swap_apply_left _ _)
    rw [e1, e2, e3]
    rfl
  induction n with
  | zero => intro i f; rw [Fin.fin_one_eq_zero i]; exact top 0 f
  | succ n ih =>
    intro i f
    refine Fin.lastCases ?_ (fun i => ?_) i
    · rw [Fin.val_last, strand_top]; exact top (n + 1) f
    · rw [Fin.coe_castSucc, strand_succ _ (Nat.lt_succ_iff.1 i.isLt), funBasis_succ]
      refine (congrArg (· ⊗ₜ[K] e (f (Fin.last (n + 2)))) (ih i (Fin.init f))).trans ?_
      rw [funBasis_succ (n + 2)]
      have e1 : Fin.init (f ∘ swap i.castSucc.castSucc i.castSucc.succ) =
          Fin.init f ∘ swap i.castSucc i.succ := funext fun x => congrArg f (by
        rw [← Fin.castSucc_succ, swap_apply_def, swap_apply_def]
        simp only [Fin.castSucc_inj]
        split_ifs <;> rfl)
      have e2 : (f ∘ swap i.castSucc.castSucc i.castSucc.succ) (Fin.last (n + 2)) =
          f (Fin.last (n + 2)) := congrArg f (swap_apply_of_ne_of_ne
            (Fin.castSucc_lt_last _).ne' (by
              rw [← Fin.castSucc_succ]; exact (Fin.castSucc_lt_last _).ne'))
      rw [e1, e2]

/-- **The transposition of the factors `i`, `i + 1` is the flip.** -/
theorem permOp_adjSwap (n : ℕ) (i : Fin (n + 1)) :
    permOp (K := K) (N := N) (n + 2) (KZHolonomy.adjSwap i) =
      strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n i :=
  (funBasis K N (n + 2)).ext fun f => by
    rw [permOp_apply, strand_comm_apply, KZHolonomy.adjSwap, swap_inv]

end QOU.KohnoBCD.BMWTensor
