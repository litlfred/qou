import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip
import QOU.Core.MinAbsLeHalf
import BraidKnotOctonion.Topology.PL.PolygonSample
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel
import BraidKnotOctonion.PLInscribed

/-!
# `PLParamBiLip`, step 2 of 2: `IsSimple.exists_param_sep`

Split from `QOU.Transcendental.BraidKnotOctonion.PLParamBiLip` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsSimple.exists_param_sep
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace Polygon

variable {Q : Polygon ℝ E}


/-- **Separation in time gives separation in space.** Two times whose difference lies in
`[γ, 1 - γ]` (with `0 ≤ γ`) are sent at least `c * γ` apart. -/
theorem IsSimple.exists_param_sep (hQ : Q.IsSimple) :
    ∃ c > 0, ∀ γ s t : ℝ, 0 ≤ γ → γ ≤ t - s → t - s ≤ 1 - γ → c * γ ≤ ‖Q.param s - Q.param t‖ := by
  obtain ⟨c, hc0, hc⟩ := hQ.exists_param_lower
  refine ⟨c, hc0, fun γ s t hγ h1 h2 => ?_⟩
  have key : ∀ z : ℝ, γ ≤ z → z ≤ 1 - γ → γ ≤ min |z| (1 - |z|) := by
    intro z hz1 hz2
    rcases le_total 0 z with hz | hz
    · rw [abs_of_nonneg hz]; exact le_min hz1 (by linarith)
    · rw [abs_of_nonpos hz]; exact le_min (by linarith) (by linarith)
  set s' := Int.fract s
  set t' := t - ⌊s⌋
  have hs0 : 0 ≤ s' := Int.fract_nonneg s
  have hs1 : s' < 1 := Int.fract_lt_one s
  have hts : t' - s' = t - s := by simp only [t', s', Int.fract]; ring
  have hps : Q.param s = Q.param s' := (Q.param_fract s).symm
  have hpt : Q.param t = Q.param t' := (Q.param_sub_int t ⌊s⌋).symm
  rw [hps, hpt]
  rcases lt_or_ge t' 1 with ht | ht
  · have h := hc s' t' hs0 hs1.le (by linarith) ht.le
    refine le_trans ?_ h
    refine mul_le_mul_of_nonneg_left ?_ hc0.le
    rw [abs_sub_comm]; exact key _ (by linarith) (by linarith)
  · have hpt' : Q.param t' = Q.param (t' - 1) := by
      have := Q.param_sub_int t' 1; push_cast at this; exact this.symm
    rw [hpt']
    have h := hc s' (t' - 1) hs0 hs1.le (by linarith) (by linarith)
    refine le_trans ?_ h
    refine mul_le_mul_of_nonneg_left ?_ hc0.le
    exact key _ (by linarith) (by linarith)


end Polygon
end QOU.MathlibExt.PL
