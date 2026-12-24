import Mathlib.Algebra.Module.TransferInstance
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.LinearAlgebra.FreeModule.PID
import MathlibExt.LieCohomology.KunnethInvariants

/-!
# Dimensions of invariant forms from a count over a larger ring

A count over an `R`-algebra `S` is a statement about forms with values in `S`-modules. When `S` is
free of finite positive rank over a principal ideal domain `R`, it determines the ranks of the
modules of forms with values in all finite free `R`-modules (`HasCount.finrank_invAlt`). For
example, complex-valued forms determine the dimensions for real-valued forms.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] {P : Type u} [AddCommGroup P]
variable [Module R P] {D A : Set (P →ₗ[R] P)} {N : ℕ} {φ : PowerSeries ℕ}

/-- A count over `S` gives a count over every `S`-algebra. -/
theorem HasCount.of_algHom {S' : Type*} [CommRing S'] [Algebra R S'] (h : HasCount S D A N φ)
    (f : S →ₐ[R] S') : HasCount S' D A N φ := fun n hn M _ _ _ _ => by
  let _ : Module S M := Module.compHom M f.toRingHom
  have : IsScalarTower R S M := ⟨fun r s m => by
    change f (r • s) • m = r • f s • m
    rw [map_smul, smul_assoc]⟩
  obtain ⟨e⟩ := h n hn M
  exact ⟨LinearEquiv.trans
    { toFun := fun x => ⟨x.1, x.2⟩
      invFun := fun x => ⟨x.1, x.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl } e⟩

variable (S D A) in
/-- Invariant forms with values in a power are families of invariant forms. -/
def invAltPi {ι : Type*} (n : ℕ) (F : Type*) [AddCommGroup F] [Module R F] [Module S (ι → F)]
    [IsScalarTower R S (ι → F)] : invAlt S D A n (ι → F) ≃ₗ[R] (ι → invAlt R D A n F) where
  toFun f i := ⟨(LinearMap.proj i).compAlternatingMap f.1, fun d hd => by
      ext v
      have := congrFun (DFunLike.congr_fun (f.2.1 d hd) v) i
      rw [sumUpdate_apply, Finset.sum_apply] at this
      rw [sumUpdate_apply]; exact this,
    fun a ha => by ext v; exact congrFun (DFunLike.congr_fun (f.2.2 a ha) v) i⟩
  invFun f := ⟨AlternatingMap.pi fun i => (f i).1, fun d hd => by
      ext v i
      have := DFunLike.congr_fun ((f i).2.1 d hd) v
      rw [sumUpdate_apply] at this
      rw [sumUpdate_apply, Finset.sum_apply]; exact this,
    fun a ha => by ext v i; exact DFunLike.congr_fun ((f i).2.2 a ha) v⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- **Ranks of modules of invariant forms** with values in a finite free `R`-module, from a count
over a finite free extension `S`. -/
theorem HasCount.finrank_invAlt [IsDomain R] [IsPrincipalIdealRing R] [Module.Free R S]
    [Module.Finite R S] [Nontrivial S] (h : HasCount S D A N φ) {n : ℕ} (hn : n ≤ N) (F : Type u)
    [AddCommGroup F] [Module R F] [Module.Free R F] [Module.Finite R F] :
    Module.Free R (invAlt R D A n F) ∧ Module.Finite R (invAlt R D A n F) ∧
      Module.finrank R (invAlt R D A n F) = PowerSeries.coeff n φ * Module.finrank R F := by
  let d := Module.finrank R S
  have hd : 0 < d := Module.finrank_pos
  -- `F ^ d` is an `S`-module
  let f := Module.finrank R F
  let swap : (Fin d → Fin f → R) ≃ₗ[R] (Fin f → Fin d → R) :=
    { Equiv.piComm fun _ _ => R with
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let e : (Fin d → F) ≃ₗ[R] (Fin f → S) :=
    (LinearEquiv.piCongrRight fun _ => (Module.finBasis R F).equivFun) ≪≫ₗ swap ≪≫ₗ
      LinearEquiv.piCongrRight fun _ => (Module.finBasis R S).equivFun.symm
  let _ : Module S (Fin d → F) := e.toAddEquiv.module S
  have : IsScalarTower R S (Fin d → F) := e.isScalarTower S
  obtain ⟨g⟩ := h n hn (Fin d → F)
  let g' := (invAltPi S D A n F).symm.trans g
  have : Module.Free R (Fin d → invAlt R D A n F) := Module.Free.of_equiv g'.symm
  have : Module.Finite R (Fin d → invAlt R D A n F) := Module.Finite.equiv g'.symm
  let i := LinearMap.single R (fun _ : Fin d => invAlt R D A n F) ⟨0, hd⟩
  have hi : Function.Injective i := fun x y hxy => by
    simpa [i] using congrFun hxy ⟨0, hd⟩
  have : Module.Finite R (invAlt R D A n F) := Module.Finite.of_injective i hi
  have : NoZeroSMulDivisors R (invAlt R D A n F) :=
    hi.noZeroSMulDivisors i (map_zero i) (map_smul i)
  have : Module.Free R (invAlt R D A n F) := Module.free_of_finite_type_torsion_free'
  refine ⟨this, ‹_›, Nat.eq_of_mul_eq_mul_left hd ?_⟩
  have := g'.finrank_eq
  rw [Module.finrank_pi_fintype, Module.finrank_pi_fintype, Module.finrank_pi_fintype] at this
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at this
  rw [this]; exact Nat.mul_left_comm _ _ _

end LieCohomology
