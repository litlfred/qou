import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ContinuousOffChart
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.GenericOff0
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.StereoMemOff0

/-!
# Additive functions of loops in the complement of a two-component link: `pathConnected_off`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `pathConnected_off`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **The complement of the two curves is path connected.** -/
theorem pathConnected_off {X Y : ℝ → S3} (h : KnotPair X Y) : PathConnectedSpace (Off X Y) := by
  have gen := generic_off0 h
  have ne : (Off0 X Y).Nonempty := by
    obtain ⟨p, p1, p2⟩ := S3.exists_off_curves (closedCurve_of_smooth h.hX.smooth h.hX.periodic) (closedCurve_of_smooth h.hY.smooth h.hY.periodic)
    exact ⟨_, stereo_mem_off0 ⟨p, fun s => by rw [eq_fract h.hX.periodic]; exact p1 _ (fract_mem s), fun s => by
      rw [eq_fract h.hY.periodic]; exact p2 _ (fract_mem s)⟩⟩
  obtain ⟨y, hy⟩ := ne
  refine ⟨⟨offChart X Y ⟨y, hy⟩⟩, fun a b => ?_⟩
  let a' : Off0 X Y := ⟨_, stereo_mem_off0 a⟩
  let b' : Off0 X Y := ⟨_, stereo_mem_off0 b⟩
  obtain ⟨m, hm, -⟩ := (gen {(a' : E3), (b' : E3)} (toFinite _) (by simp [insert_subset_iff])).exists_dist_lt 0 one_pos
  have h1 := hm a' (by simp)
  have h2 := hm b' (by simp)
  have ea : offChart X Y a' = a := Subtype.ext (unst_stereo (a.2.1 0).symm)
  have eb : offChart X Y b' = b := Subtype.ext (unst_stereo (b.2.1 0).symm)
  let m' : Off0 X Y := ⟨m, h1 (right_mem_segment ℝ _ _)⟩
  have p1 : Path a' m' := PathHom.segP h1
  have p2 : Path b' m' := PathHom.segP h2
  exact ⟨((p1.trans p2.symm).map (continuous_offChart X Y)).cast ea.symm eb.symm⟩

end QOU.TripleLinking
