import QOU.Transcendental.MathlibExt.StokesLie.Germ.HoloOnMono

/-!
# Germs of solutions extend to the full preimage of the horizon: `HoloOn.congr`

A step of `Germ`.

Archimedean step: T2 HoloOn.congr
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem HoloOn.congr {U : Set ℂˣ} (hU : IsOpen U) {X X' : ℂˣ → E} (h : HoloOn U X)
    (he : Set.EqOn X' X U) : HoloOn U X' := by
  intro z hz
  obtain ⟨Y, h1, h2⟩ := h z hz
  refine ⟨Y, h1, ?_⟩
  filter_upwards [h2, hU.mem_nhds hz] with w hw hwU
  rw [he hwU, hw]

end MathlibExt.StokesLie
