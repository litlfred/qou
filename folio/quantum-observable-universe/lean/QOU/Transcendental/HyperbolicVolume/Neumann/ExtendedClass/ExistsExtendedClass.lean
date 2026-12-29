import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ReComplexVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.CuspDependence
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumEdgeLogFormOfDep
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ClassOfLabels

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
  obtain ⟨E, X, k, hVX, hX, hcyc⟩ := M.exists_labelData hV
  obtain ⟨β, hβ, hr⟩ := E.exists_extendedClass (E.sum_edgeLog_form_of_dep (E.exists_dep_of_cyclic hcyc) exteriorPower.wedge exteriorPower.wedge_self)
  refine ⟨β, hβ, ?_⟩
  rw [hr, ← hX, ← map_neg]
  refine cls_eq k ?_
  rw [← hre, re_add_im, hVX]
  linear_combination (-X - k * (Real.pi : ℂ) ^ 2) * I_sq

end QOU.HyperbolicVolume.Neumann
