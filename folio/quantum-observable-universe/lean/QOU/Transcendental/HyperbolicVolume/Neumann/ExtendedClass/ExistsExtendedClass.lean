import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ReComplexVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumEdgeLogForm
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumFlagsForm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.ExistsCover
import QOU.Transcendental.QCalculus.ExtendedBloch.ExtendedDehn
import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25

/-!
# The class of a surgery in the extended Bloch group, step 8 of 9: `Surgery.exists_extendedClass`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.exists_extendedClass
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing QOU.Core.GluingFlags Equiv TilePt ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume _root_.MathlibExt.AlternatingQuad

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The complex volume is a value of the Rogers dilogarithm on the extended Bloch group**, exactly, modulo `π²`. This holds for the complete manifold
and for every hyperbolic Dehn filling. -/
theorem Surgery.exists_extendedClass (M : Surgery B) {x : ℝ} (hx : IsChernSimons M.Γ x) :
    ∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * (M.vol + x * I)) := by
  obtain ⟨V, hV, rfl⟩ := hx
  have hre := M.re_complexVolume hV
  obtain ⟨E, X, k, hVX, hX⟩ := M.exists_labelData hV
  have hs : ∀ (i : Fin n) (σ : Perm (Fin 4)), ∃ s : Cover, s.dev =
      quadLift (labelP (E.L.x i)) (E.L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o := fun i σ => by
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
    refine Eq.trans ?_ (neg_eq_zero.2 (E.sum_edgeLog_form B.basis.int M.filling exteriorPower.wedge exteriorPower.wedge_self))
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    have e1 : E.L.c i (v 0) (v 3) + E.L.c i (v 1) (v 2) - E.L.c i (v 0) (v 2) - E.L.c i (v 1) (v 3) = -E.L.edgeLog (i, 0) := by
      show _ = -(E.L.c i (v 1) (v 3) + E.L.c i (v 0) (v 2) - E.L.c i (v 1) (v 2) - E.L.c i (v 0) (v 3))
      ring
    have e2 : -(E.L.c i (v 0) (v 1) + E.L.c i (v 2) (v 3) - E.L.c i (v 0) (v 2) - E.L.c i (v 1) (v 3)) = E.L.edgeLog (i, 1) + E.L.edgeLog (i, 0) := by
      show _ = (E.L.c i (v 1) (v 2) + E.L.c i (v 0) (v 3) - E.L.c i (v 2) (v 3) - E.L.c i (v 0) (v 1)) +
        (E.L.c i (v 1) (v 3) + E.L.c i (v 0) (v 2) - E.L.c i (v 1) (v 2) - E.L.c i (v 0) (v 3))
      ring
    rw [quad, e1, e2, map_neg, AddMonoidHom.neg_apply, map_add, exteriorPower.wedge_self, add_zero]
  · have h1 : ∀ c : Cover, PreBloch.rogers (PreBloch.of c) = rog c.dev := fun c => (FreeAbelianGroup.lift_apply_of _ _).trans (Cover.rogers_eq c)
    simp only [map_neg, map_sum, map_zsmul, h1, hs]
    have h2 : cls X = ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rog (quadLift (labelP (E.L.x i)) (E.L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o) := hX
    rw [← h2, ← map_neg]
    refine cls_eq k ?_
    rw [← hre, re_add_im, hVX]
    linear_combination (-X - k * (Real.pi : ℂ) ^ 2) * I_sq

end QOU.HyperbolicVolume.Neumann
