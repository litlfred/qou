import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Geometry.Manifold.Instances.Sphere
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.FinrankC2
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.HomeoOne
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.TransportContMDiff
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.TransportContMDiffSymm

/-!
# `SU(2)` is a Lie group

Archimedean step: T3 SU2Sphere.lieGroup
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- The charts of the 3-sphere, read on `SU(2)`. -/
noncomputable instance : ChartedSpace (EuclideanSpace ℝ (Fin 3)) SU₂ := homeo.transportCharts

/-- **`SU(2)` is a Lie group.** -/
instance lieGroup : LieGroup (𝓡 3) ∞ SU₂ := by
  have hm : IsManifold (𝓡 3) ∞ SU₂ := homeo.transport_isManifold (𝓡 3) ∞
  have sh : ContMDiff (𝓡 3) (𝓡 3) ∞ homeo := homeo.transport_contMDiff (𝓡 3) ∞
  have ss : ContMDiff (𝓡 3) (𝓡 3) ∞ homeo.symm := homeo.transport_contMDiff_symm (𝓡 3) ∞
  have sc : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ∞ fun u : SU₂ => (homeo u : ℂ²) :=
    contMDiff_coe_sphere.comp sh
  have hp : ∀ i, ContDiff ℝ ∞ fun z : ℂ² => z i := fun i =>
    ((EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ).contDiff
  have hc : ContDiff ℝ ∞ fun z : ℂ => star z := Complex.conjCLE.contDiff
  have hE : ∀ {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {f : V → Fin 2 → ℂ},
      ContDiff ℝ ∞ f → ContDiff ℝ ∞ fun v => (WithLp.toLp 2 (f v) : ℂ²) := fun hf =>
    ((PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 2 => ℂ).symm.contDiff).comp hf
  have hmul : ContMDiff ((𝓡 3).prod (𝓡 3)) (𝓡 3) ∞ fun p : SU₂ × SU₂ => p.1 * p.2 := by
    have key : ContDiff ℝ ∞ fun p : ℂ² × ℂ² =>
        (!₂[p.1 0 * p.2 0 - p.1 1 * star (p.2 1), p.1 0 * p.2 1 + p.1 1 * star (p.2 0)] : ℂ²) := by
      have a : ∀ i, ContDiff ℝ ∞ fun p : ℂ² × ℂ² => p.1 i := fun i => (hp i).comp contDiff_fst
      have b : ∀ i, ContDiff ℝ ∞ fun p : ℂ² × ℂ² => p.2 i := fun i => (hp i).comp contDiff_snd
      refine hE (contDiff_pi.2 fun i => ?_)
      fin_cases i
      · exact ((a 0).mul (b 0)).sub ((a 1).mul (hc.comp (b 1)))
      · exact ((a 0).mul (b 1)).add ((a 1).mul (hc.comp (b 0)))
    have h1 : ContMDiff ((𝓡 3).prod (𝓡 3)) 𝓘(ℝ, ℂ²) ∞
        fun p : SU₂ × SU₂ => (homeo (p.1 * p.2) : ℂ²) := by
      refine (key.contMDiff.comp ((sc.comp contMDiff_fst).prodMk_space (sc.comp contMDiff_snd))).congr
        fun p => ?_
      have hm := map_mul toSL2 p.1 p.2
      ext i
      fin_cases i
      · change (toSL2 (p.1 * p.2)).a = (toSL2 p.1).a * (toSL2 p.2).a -
          (toSL2 p.1).b * star (toSL2 p.2).b
        rw [hm, SL2.mul_a, (isSU2.mem p.2).2]; ring
      · change (toSL2 (p.1 * p.2)).b = (toSL2 p.1).a * (toSL2 p.2).b +
          (toSL2 p.1).b * star (toSL2 p.2).a
        rw [hm, SL2.mul_b, (isSU2.mem p.2).1]
    refine (ss.comp (h1.codRestrict_sphere fun p => (homeo (p.1 * p.2)).2)).congr fun p => ?_
    exact (homeo.symm_apply_apply _).symm
  have hinv : ContMDiff (𝓡 3) (𝓡 3) ∞ fun u : SU₂ => u⁻¹ := by
    have key : ContDiff ℝ ∞ fun p : ℂ² => (!₂[star (p 0), -p 1] : ℂ²) := by
      refine hE (contDiff_pi.2 fun i => ?_)
      fin_cases i
      · exact hc.comp (hp 0)
      · exact (hp 1).neg
    have h1 : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ∞ fun u : SU₂ => (homeo u⁻¹ : ℂ²) := by
      refine (key.contMDiff.comp sc).congr fun u => ?_
      have hm := map_inv toSL2 u
      ext i
      fin_cases i
      · change (toSL2 u⁻¹).a = star (toSL2 u).a
        rw [hm, SL2.inv_a, (isSU2.mem u).1]
      · change (toSL2 u⁻¹).b = -(toSL2 u).b
        rw [hm, SL2.inv_b]
    refine (ss.comp (h1.codRestrict_sphere fun u => (homeo u⁻¹).2)).congr fun p => ?_
    exact (homeo.symm_apply_apply _).symm
  exact { hm with contMDiff_mul := hmul, contMDiff_inv := hinv }

end SU2Sphere
