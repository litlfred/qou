import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply
import MathlibExt.KZHolonomy.InnerPerm

/-!
# The spin-`j` braid representation commutes with the block symmetriser

Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

`kzBraidRepBlock ρ c κ` is the KZ braid representation on `m + 1` blocks of `bl` strands, with
the block residues of a cabled representation `ρ`. Over a `ℚ`-algebra the symmetric corner is the
image of `innerSym ρ`, which is `(bl!)^{m+1}` times an idempotent (`innerSym_mul_self`); for the
tensor-flip representation `ρ` of `S_{(m+1)·bl}` on `(ℂ²)^{⊗(m+1)bl}` that image is
`(Sym^{bl} ℂ²)^{⊗(m+1)}`, spin `j = bl/2` at each point. The symmetriser commutes with every
block residue and every block permutation (`innerSym_comm_blockSum`, `innerSym_comm_blockPerm`),
hence with the KZ form, hence (`IsFundSol.commute`, uniqueness for the transport equation) with
the transport along each generator path, hence with the whole representation
(`MonoidHom.commute_of_closure_eq_top`):
**every braid maps the image of `innerSym ρ` to itself.** This is the first half of the
restriction to the corner that `QOU.Core.KZClusterResidues` left open; the restricted
representation `g ↦ θ(g)·e` and the identification of the restricted residues are not proved
here.

Archimedean step: T1 kzBraidRepBlock_comm_innerSym
-/

set_option autoImplicit false

open Set

namespace KZHolonomy
open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- **The spin-`j` KZ braid representation commutes with the symmetriser of every block.** -/
theorem kzBraidRepBlock_comm_innerSym {bl : ℕ} (ρ : Equiv.Perm (Fin (m + 1) × Fin bl) →* A)
    (c κ : ℂ) (g : BraidGroup m) :
    Commute (General.innerSym ρ) (kzBraidRepBlock ρ c κ g : A) := by
  have hΩu : ∀ a b, Commute (General.innerSym ρ)
      (General.blockSum (fun x y => ρ (Equiv.swap x y) - algebraMap ℂ A c) a b) :=
    fun a b => General.innerSym_comm_blockSum (General.permResid_equivariant ρ c) a b
  refine MonoidHom.commute_of_closure_eq_top _ (PresentedGroup.closure_range_of _) ?_ g
  rintro _ ⟨j, rfl⟩
  show Commute _ (kzBraidRepBlock ρ c κ (σ j) : A)
  rw [kzBraidRepBlock, kzBraidRepOf_σ]
  refine Commute.mul_right (General.innerSym_comm_blockPerm ρ _).symm ?_
  have hΩ := General.blockSum_fourT (General.permResid_pairFourT ρ c)
  refine (genFundOf_spec hΩ κ j).commute (continuousOn_genCoeffOf hΩ κ j) (fun t _ => ?_) 1
    ⟨zero_le_one, le_rfl⟩
  rw [kzFormOf_apply]
  exact ((Commute.sum_right _ _ _ fun a _ =>
    Commute.sum_right _ _ _ fun b _ => (hΩu a b).smul_right _)).smul_right κ

end KZHolonomy
