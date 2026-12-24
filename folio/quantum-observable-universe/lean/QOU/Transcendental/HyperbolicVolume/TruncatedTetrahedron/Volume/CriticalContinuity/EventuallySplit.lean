import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoAOf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoBOf

/-!
# The critical point depends continuously on the colours: `eventually_split`

A step of `CriticalContinuity.lean`.

Archimedean step: T3 eventually_split
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem eventually_split {ι : Type*} {l : Filter ι} {η : ι → Fin 6 → ℝ} {θ : Fin 6 → ℝ} {y : ℝ}
    (hη : Tendsto η l (𝓝 θ)) (h : Split (aOf θ y) (bOf θ y)) :
    ∀ᶠ n in l, Split (aOf (η n) y) (bOf (η n) y) := by
  have ha := fun i => tendsto_aOf hη (tendsto_const_nhds (x := y)) i
  have hb := fun j => tendsto_bOf hη (tendsto_const_nhds (x := y)) j
  have e1 := eventually_all.2 fun i => (ha i).eventually_const_lt (h.1 i)
  have e2 := eventually_all.2 fun j => (hb j).eventually_const_lt (h.2.1 j)
  have e3 := eventually_all.2 fun i => eventually_all.2 fun j =>
    ((ha i).add (hb j)).eventually_lt_const (h.2.2.1 i j)
  filter_upwards [e1, e2, e3] with n h1 h2 h3
  exact ⟨h1, h2, h3, sum_aOf_add_bOf _ _⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
