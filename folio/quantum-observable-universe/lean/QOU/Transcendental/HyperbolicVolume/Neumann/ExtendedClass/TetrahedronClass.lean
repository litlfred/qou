import QOU.Core.AngledGluingAlternating
import QOU.Core.AngledGluingDual
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.TetrahedronValue
import QOU.Transcendental.QCalculus.ExtendedBloch.ExtendedDehn

/-!
# The class of a surgery in the extended Bloch group, step 4 of 9: `Surgery.extendedClass_mem`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.extendedClass_mem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing ExtendedBloch

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The class of the triangulation is in the extended Bloch group** if all cusps are complete. The logarithms `log zᵢ − pᵢ πi`, `−log (1 − zᵢ) + qᵢ πi` are a
tangent direction of the gluing equations without periods. -/
theorem Surgery.extendedClass_mem (M : Surgery B) (hM : ∀ j, M.lam j = 0) {p q : Fin n → ℤ}
    (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ)) : extendedClass M.tiling.shape M.mem.1 p q ∈ extendedBloch := by
  have ht : IsTangent G fun k => logParam M.tiling.shape k - (Real.pi * I) * logTriple 1 (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) k := hc.isTangent M.mem.2
  have h0 : ∀ j, (B.m j).eval (linkCochain (logParam M.tiling.shape)) = 0 ∧ (B.l j).eval (linkCochain (logParam M.tiling.shape)) = 0 := fun j => by
    obtain ⟨-, h2 | h2⟩ := M.filling j
    · exact ⟨h2.1, h2.2.1⟩
    · rw [hM, zero_re] at h2
      exact absurd h2 (lt_irrefl 0)
  haveI : IsAddTorsionFree ℂ := IsAddTorsionFree.of_noZeroSMulDivisors_int inferInstance
  have key := sum_alternating_eq_zero h B.basis.int exteriorPower.wedge exteriorPower.wedge_self ht (fun j => by rw [eval_sub_mul, hc.l, (h0 j).2]; ring)
    fun j => by rw [eval_sub_mul, hc.m, (h0 j).1]; ring
  refine AddMonoidHom.mem_ker.2 (Eq.trans ?_ key)
  rw [extendedClass, map_sum]
  refine sum_congr rfl fun i _ => ?_
  refine (PreBloch.dehn_of _ _ _ _ _).trans (congrArg₂ (fun a b => exteriorPower.wedge a b) ?_ ?_)
  · show log (M.tiling.shape i) + ((-p i : ℤ) : ℂ) * (Real.pi * I) = log (M.tiling.shape i) - Real.pi * I * p i
    push_cast
    ring
  · show -log (1 - M.tiling.shape i) + (q i : ℂ) * (Real.pi * I) = -log (1 - M.tiling.shape i) - Real.pi * I * -(q i : ℂ)
    ring

end QOU.HyperbolicVolume.Neumann
