import QOU.Transcendental.MathlibExt.PathGeneration.ContractibleSpace

/-!
# PathGeneration: `unitInterval.seg_zero_one`

* `unitInterval.seg_zero_one`
-/

open unitInterval Topology

universe u

theorem unitInterval.seg_zero_one (t : I) : seg 0 1 t = t := by
  ext
  change (1 - (t : ℝ)) * (0 : ℝ) + t * (1 : ℝ) = t
  ring
