import QOU.Transcendental.MassTheory.DilogPartBAEFinal.TsumVolumeResWindowNeTop
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoBoundaryMajorant
import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure

/-!
# `DilogPartBAEFinal`, step 4 of 4: `ae_bdry_tendsto_zero`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEFinal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ae_bdry_tendsto_zero
-/


namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology MeasureTheory
open scoped ENNReal


/-- **A.e. Borel–Cantelli assembly — the dilog Part-B W-P1 a.e. positive.**  For a.e.
    `x ∈ (0,1)`, along the Faddeev schedule `q_m = 1 + 1/(m+1)` the branch-index boundary term
    `(q_m − 1)·(−log(1 − x·q_m^{⌊s_m⌋})) → 0`.  Borel–Cantelli (`ae_eventually_notMem` +
    `tsum_volume_resWindow_ne_top`) gives a.e. eventual no-resonance
    (`ε_m ≤ frac(s_m)`), which the squeeze `bdry_tendsto_of_eventually_no_resonance` turns into
    convergence.  This is the measure-theoretic positive complementing the proved-false
    unconditional pointwise limit (`not_tendsto_boundary_zero`, #4434). -/
theorem ae_bdry_tendsto_zero :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ => (qSeqBC m - 1) *
        (-Real.log (1 - x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m))))) atTop (𝓝 0) := by
  filter_upwards [ae_eventually_notMem tsum_volume_resWindow_ne_top] with x hx hxmem
  refine bdry_tendsto_of_eventually_no_resonance hxmem.1 ?_
  filter_upwards [hx] with m hm
  by_contra hlt
  push_neg at hlt
  exact hm ⟨hxmem, hlt⟩


end QOU.Archimedean
