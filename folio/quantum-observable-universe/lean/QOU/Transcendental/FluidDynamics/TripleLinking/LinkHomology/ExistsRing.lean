import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ExistsLocal

/-!
# Additive functions of loops in the complement of a two-component link: `exists_ring`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `exists_ring`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- **There is a knot in the complement that links `X` once and does not link `Y`.** -/
theorem exists_ring {X Y : ℝ → S3} (h : KnotPair X Y) : ∃ m : ℝ → S3, Knot m ∧ (∀ s, m s ∈ Off X Y) ∧ IsLink m X 1 ∧ IsLink m Y 0 := by
  obtain ⟨_, _, h1⟩ := exists_local h rfl 0
  obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, -⟩ := h1 univ univ_mem
  exact ⟨c, c1, fun s => by rw [eq_fract c1.periodic]; exact c2 ⟨_, fract_mem s⟩ ▸ (m _).2, c3, c4⟩

end QOU.TripleLinking
