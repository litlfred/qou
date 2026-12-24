import QOU.Transcendental.QCalculus.PhiBFibreExtension.OffAxisBridge

/-!
# `PhiBFibreExtension`, step 2 of 3: `extension_ne_zero_on_axis`

Split from `QOU.Transcendental.QCalculus.PhiBFibreExtension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBFibreExtension.lean`.

Archimedean step: T3 extension_ne_zero_on_axis
-/

namespace QOU.MathlibExt

open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.MathlibExt.FaddeevPhiBRealIntegral

variable {b : ℝ}
/-- **No zeros on the real axis (derived).**  The constructed `phiB` is a
    unimodular phase, so any extension is nonvanishing on `ℝ` — the zero
    lattice of a genuine Faddeev extension is strictly off-axis. -/
theorem extension_ne_zero_on_axis [hext : PhiBFibreExtension b] (x : ℝ) :
    hext.Φ (x : ℂ) ≠ 0 := by
  rw [hext.extends_phiB x]
  intro h0
  have h1 := norm_phiB b x
  rw [h0] at h1
  simp at h1

end QOU.MathlibExt
