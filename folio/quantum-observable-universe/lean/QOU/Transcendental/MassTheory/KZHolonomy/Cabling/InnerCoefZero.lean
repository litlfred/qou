import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.BlockMovers
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzFormOfPath
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The coefficient of the exchange inside a block at cluster size `0`

Archimedean step: T3 `inner_coef_zero`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

/-- At cluster size `0` the KZ coefficient along the exchange of two strands of block `a` is the KZ form of
the residues of that block along the half-turn. -/
theorem inner_coef_zero (κ : ℂ) (a : Fin (m + 1)) (i : Fin k) (t : ℝ) :
    (innerMover a i).coef (strands Ω) κ t 0 =
      kzFormOf (innerRes Ω a) κ (genPath i t) (genPath' i t) := by
  have hd : ∀ x y, (innerMover a i).dlog 0 t x y = if bk x = a then if bk y = a then
      dlogPair (genPath i t) (genPath' i t) (ps x) (ps y) else 0 else 0 := fun x y => by
    unfold Mover.dlog dlogPair
    split_ifs with h1 h2 h3 h4 h5 <;>
      simp_all [Mover.path', innerMover]
  rw [kzFormOf_apply, Mover.coef]
  congr 1
  simp only [General.kzOpOf, hd]
  rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type, Finset.sum_eq_single a ?_ (by simp)]
  · refine Finset.sum_congr rfl fun s _ => ?_
    rw [← finProdFinEquiv.sum_comp, Fintype.sum_prod_type, Finset.sum_eq_single a ?_ (by simp)]
    · simp [strands, innerRes]
    · intro b _ hb
      simp [hb]
  · intro b _ hb
    simp [hb]

end KZHolonomy.Cabling
