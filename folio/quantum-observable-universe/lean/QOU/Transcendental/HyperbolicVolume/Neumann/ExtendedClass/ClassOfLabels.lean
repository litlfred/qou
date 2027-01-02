import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumFlagsForm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.ExistsCover
import QOU.Transcendental.QCalculus.ExtendedBloch.ExtendedDehn
import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25

/-!
# The class of labelled simplices in the extended Bloch group

Archimedean step: T3 LabelData.exists_extendedClass
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing QOU.Core.GluingFlags Equiv TilePt ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing _root_.MathlibExt.AlternatingQuad

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The labels give a class in the extended Bloch group** if the Dehn invariant of the logarithms of the cross ratios vanishes. Its Rogers dilogarithm is
the sum over the flags, with the sign `-1`. -/
theorem LabelData.exists_extendedClass (E : LabelData h Γ z) (h0 : ∑ i, exteriorPower.wedge (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0) :
    ∃ β ∈ extendedBloch, PreBloch.rogers β = -∑ i, ∑ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • rogQuad (labelP (E.L.x i)) (E.L.c i) (.v (σ 0)) (.e s(σ 0, σ 1)) (.f (σ 3)) .o := by
  have hs : ∀ (i : Fin n) (σ : Perm (Fin 4)), ∃ s : Cover, s.dev =
      quadLift (labelP (E.L.x i)) (E.L.c i) (.v (σ 0)) (.e s(σ 0, σ 1)) (.f (σ 3)) .o := fun i σ => by
    have n01 : σ 0 ≠ σ 1 := fun e => absurd (σ.injective e) (by decide)
    have n03 : σ 0 ≠ σ 3 := fun e => absurd (σ.injective e) (by decide)
    have n13 : σ 1 ≠ σ 3 := fun e => absurd (σ.injective e) (by decide)
    have hd : ¬ (s(σ 0, σ 1) : Sym2 (Fin 4)).IsDiag := by simp [n01]
    exact exists_cover_quadLift (E.L.log i _ _ ⟨by simp, hd⟩) (E.L.log i _ _ n03) (E.L.log i _ _ trivial)
      (E.L.log i _ _ ⟨by simp [n03.symm, n13.symm], hd⟩) (E.L.log i _ _ hd) (E.L.log i _ _ trivial) (labelP_plucker _ _ _ _ _)
  choose s hs using hs
  refine ⟨-∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • PreBloch.of (s i σ), neg_mem ?_, ?_⟩
  · refine AddMonoidHom.mem_ker.2 ?_
    have h1 : ∀ c : Cover, PreBloch.dehn exteriorPower.wedge exteriorPower.wedge_self (PreBloch.of c) = exteriorPower.wedge c.dev.2.1 c.dev.2.2 :=
      fun c => FreeAbelianGroup.lift_apply_of _ _
    simp only [map_sum, map_zsmul, h1, hs]
    refine (E.L.sum_flags_form h exteriorPower.wedge exteriorPower.wedge_self).trans ?_
    refine Eq.trans ?_ (neg_eq_zero.2 h0)
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    have e1 : E.L.c i (.v 0) (.v 3) + E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 3) = -E.L.edgeLog (i, 0) := by
      show _ = -(E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3))
      ring
    have e2 : -(E.L.c i (.v 0) (.v 1) + E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 3)) = E.L.edgeLog (i, 1) + E.L.edgeLog (i, 0) := by
      show _ = (E.L.c i (.v 1) (.v 2) + E.L.c i (.v 0) (.v 3) - E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 1)) +
        (E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3))
      ring
    rw [quad, e1, e2, map_neg, AddMonoidHom.neg_apply, map_add, exteriorPower.wedge_self, add_zero]
  · have h1 : ∀ c : Cover, PreBloch.rogers (PreBloch.of c) = rog c.dev := fun c => (FreeAbelianGroup.lift_apply_of _ _).trans (Cover.rogers_eq c)
    simp only [map_neg, map_sum, map_zsmul, h1, hs]
    rfl

end QOU.HyperbolicVolume.Neumann
