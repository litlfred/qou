import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.HasDerivAtLandenArg
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexDilogarithmLanden`, step 3 of 6: `arg_ne_pi_of_slitPlane`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 arg_ne_pi_of_slitPlane
-/

namespace QOU.MathlibExt
open Complex

/-- `arg (1−z) ≠ π` on the slit plane — the branch condition, isolated. -/
theorem arg_ne_pi_of_slitPlane {w : ℂ} (hw : w ∈ Complex.slitPlane) :
    Complex.arg w ≠ Real.pi := by
  intro h
  obtain ⟨hre, him⟩ := Complex.arg_eq_pi_iff.mp h
  rcases hw with h1 | h1
  · linarith
  · exact h1 him
end QOU.MathlibExt
