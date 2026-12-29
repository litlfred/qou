import BraidKnotOctonion.GhostArrays
import BraidKnotOctonion.GhostCasimir
import BraidKnotOctonion.WordContent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The number of letters `l`

`tot n l l` multiplies a word by the number of its letters `l` (`tot_self_apply`). It commutes with the permutations, with the
residues of the strands (`commute_tot_pairRes`), with operators that preserve contents (`commute_tot_of_content`), and with
`diag X` when it commutes with every `X r ι` (`diag_commute_tot`).

Base ring: any commutative ring.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.GhostStrands

open QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.CasimirSites QOU.HeckeTemperleyLieb.CableBraid KZHolonomy.Cabling KZHolonomy.General

variable {R : Type*} [CommRing R] {d n m k : ℕ}

theorem tot_self_apply (l : Fin d) (ψ : Tensor R d n) (a : Fin n → Fin d) : tot n l l ψ a = (content a l : R) * ψ a := by
  rw [tot, LinearMap.sum_apply, Finset.sum_apply, content, Nat.cast_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [mv_apply]
  by_cases h : a x = l
  · rw [if_pos h, if_pos h, Nat.cast_one, one_mul, ← h, Function.update_eq_self]
  · rw [if_neg h, if_neg h, Nat.cast_zero, zero_mul]

theorem tot_commute_realE (l : Fin (d + 1)) (x : Fin n) :
    Commute (tot n l l : Module.End R (Tensor R (d + 1) n)) (realE R d x) := LinearMap.ext fun ψ => funext fun a => by
  rw [Module.End.mul_apply, Module.End.mul_apply, tot_self_apply, realE_apply, realE_apply, tot_self_apply, mul_ite, mul_zero]

/-- An operator that preserves contents commutes with the number of letters `l`. -/
theorem commute_tot_of_content {X : MatW R d (m + 1)} (hX : X ∈ contentAlg R d m) (l : Fin d) :
    Commute (endOf R d (m + 1) X) (tot (m + 1) l l) := LinearMap.ext fun ψ => funext fun a => by
  rw [Module.End.mul_apply, Module.End.mul_apply, tot_self_apply, endOf_apply, endOf_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [tot_self_apply]
  by_cases h : content a = content b
  · rw [h]; ring
  · rw [hX a b h]; ring

/-- The residues of the strands preserve the number of letters `l`. -/
theorem commute_tot_pairRes (c : R) (l : Fin (d + 1)) (x y : Fin (m + 1) × Fin (k + 1)) :
    Commute ((endOf R (d + 1) (len m k + 1)).symm (tot (len m k + 1) l l)) (pairRes d m k c x y) := by
  have hinj := (endOf R (d + 1) (len m k + 1)).injective
  have hp : ∀ z, Commute ((endOf R (d + 1) (len m k + 1)).symm (tot (len m k + 1) l l)) (realPair R d m k z) := fun z => hinj (by
    rw [map_mul, map_mul, AlgEquiv.apply_symm_apply, realPair, endOf_realN]
    exact tot_commute_realE l _)
  have hP : ∀ π, Commute ((endOf R (d + 1) (len m k + 1)).symm (tot (len m k + 1) l l)) (blockPermRep R (d + 1) m k π) := fun π => hinj (by
    rw [map_mul, map_mul, AlgEquiv.apply_symm_apply]
    obtain ⟨π', hπ⟩ : ∃ π', endOf R (d + 1) (len m k + 1) (blockPermRep R (d + 1) m k π) = permE R (d + 1) π' := ⟨_, endOf_perm _⟩
    rw [hπ]
    exact (permE_commute_tot π' l l).symm.eq)
  exact ((hP _).mul_right ((hp x).mul_right (hp y))).sub_right (((hp x).mul_right (hp y)).smul_right c)

theorem diag_commute_tot (X : ∀ r : ℕ, (Fin r ↪ Fin n) → Module.End R (Tensor R d r)) (u v : Fin d)
    (h : ∀ r ι, Commute (X r ι) (tot r u v)) :
    Commute (diag X) (tot n u.castSucc v.castSucc) := by
  change diag X * _ = _ * diag X
  rw [diag, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => LinearMap.ext fun ψ => ?_
  have h1 := LinearMap.congr_fun (out_tot (R := R) (enum S) u v) ψ
  have h2 := LinearMap.congr_fun (h _ (enum S)).eq (out R (enum S) ψ)
  have h3 := LinearMap.congr_fun (inn_tot (R := R) (enum S) u v) (X _ (enum S) (out R (enum S) ψ))
  change inn R (enum S) (X _ _ (out R (enum S) (tot n _ _ ψ))) = tot n _ _ (inn R (enum S) (X _ _ (out R (enum S) ψ)))
  exact (congrArg (fun φ => inn R (enum S) (X _ (enum S) φ)) h1).trans ((congrArg (inn R (enum S)) h2).trans h3)

end QOU.SchurWeyl.GhostStrands
