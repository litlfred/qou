import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.BlockMovers
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzFormOfPath
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The coefficient of the block exchange at cluster size `0`

Archimedean step: T3 `outer_coef_zero`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

/-- At cluster size `0` the KZ coefficient along the exchange of two blocks is the KZ form of the block
residues along the half-turn. -/
theorem outer_coef_zero (κ : ℂ) (j : Fin m) (t : ℝ) :
    (outerMover (k := k) j).coef (strands Ω) κ t 0 =
      kzFormOf (General.blockSum Ω) κ (genPath j t) (genPath' j t) := by
  have hd : ∀ x y, (outerMover (k := k) j).dlog 0 t x y =
      dlogPair (genPath j t) (genPath' j t) (bk x) (bk y) := fun x y => by
    unfold Mover.dlog dlogPair
    split_ifs with h
    · simp [outerMover, h]
    · simp [Mover.path, Mover.path', outerMover]
  rw [kzFormOf_apply, Mover.coef]
  congr 1
  simp only [General.kzOpOf, hd, General.blockSum, Finset.smul_sum]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun P _ => ?_
  rw [Finset.sum_comm]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun Q _ => ?_
  rw [Finset.sum_comm]
  simp only [bk_mk, strands, Equiv.symm_apply_apply]

end KZHolonomy.Cabling
