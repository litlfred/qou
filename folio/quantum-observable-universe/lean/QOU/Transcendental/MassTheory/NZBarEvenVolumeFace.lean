import QOU.Transcendental.MassTheory.NZBarEvenVolumeFace.NzReVolumePhaseOdd

/-
# The bar-EVEN (Volume) face of the NZ meridian deformation — corrected quadrature
(cos → −sin): the Volume-deviation VANISHES on the real substrate ray

**CONVENTION CORRECTION (2026-07-27, bean `qou-u14x`).** This file's original
version assigned `cos(2φ)` to the Volume face and its companion
(`QOU/QBeta/ArgUPhaseBranchSelection.lean`) assigned `sin(2φ)` to the CS face.
The A-polynomial ground truth
([`docs/audits/2026-07-27-nzImVolume-sincos-convention-bug.md`]) shows the two
quadratures were SWAPPED: from `𝔙(u) = Vol + i·κ·u²`,

  `Im 𝔙 = (√3/2)·r²·cos(2φ)`   (CS face — even, maximal-and-stationary at φ=0),
  `Re 𝔙 − Vol = −(√3/2)·r²·sin(2φ)`   (Volume-DEVIATION face — odd, zero at φ=0).

So on the real substrate ray it is the **CS face** that is maximal and doubly
anchor-smooth, and the **Volume-deviation** that vanishes with maximal phase
slope — the opposite of this file's original narrative. The physical reading
this file used to carry ("g₂ lives where c₃ freezes": g₂ maximal / CS frozen at
φ=0) does NOT survive the correction as stated; what replaces it is: at φ = 0
the total Volume face is the undeformed `Vol` exactly (deviation = 0), and the
CS face is the maximal `(√3/2)r²`. The g₂ narrative must be re-derived against
the corrected quadratures — tracked in bean `qou-u14x`; no g₂ claim is asserted
here.

§7c: archimedean (`Real.sin`, ordering) ⇒ base ring `ℝ`.

-- Ref: [neumann-zagier1985] https://doi.org/10.1016/0040-9383(85)90004-7 (§4, Lemma 4.1(a)–(b))
-- Ref: [dimofte-garoufalidis-2013] https://doi.org/10.2140/gt.2013.17.1253 (Defns. 1.1–1.2, NZ-datum 1-loop layer)
-- Ref: [leitner2026] docs/audits/2026-07-27-nzImVolume-sincos-convention-bug.md

The earlier steps of this file are a chain of modules under `NZBarEvenVolumeFace/`, one
archimedean step each (issue #12834).

Archimedean step: T1 nzReVolume_add_phase_neg
-/

namespace QOU.MassTheory

open Real

/-- Phase-reflection cancellation (`kl2o`): the Volume-deviation face `nzReVolume r φ`
cancels its reflected partner `nzReVolume r (-φ)` at every radius `r` and phase `φ`,
isolating the bar-even Volume anchor on the real substrate ray. -/
theorem nzReVolume_add_phase_neg (r φ : ℝ) :
    nzReVolume r φ + nzReVolume r (-φ) = 0 := by
  rw [nzReVolume_phase_odd, add_neg_cancel]

end QOU.MassTheory
