import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.IsOpenDeltaSet

/-!
# `PLDeltaMove`, step 3 of 12: `gauge_apex_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauge_apex_lt
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

lemma gauge_apex_lt (hρ : 0 < ρ) : gauge (deltaSet a b c ρ) (c - midpoint ℝ a b) < 1 :=
  gauge_lt_one_of_mem_of_isOpen isOpen_deltaSet (by
    show midpoint ℝ a b + (c - midpoint ℝ a b) ∈ interior (deltaBody a b c ρ)
    rw [add_sub_cancel]; exact mem_interior_deltaBody hρ)
end QOU.MathlibExt.PL
