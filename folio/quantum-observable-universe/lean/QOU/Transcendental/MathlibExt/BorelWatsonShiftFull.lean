/-
  Watson-uniqueness brick 4b-ii (assembly) — the shifted uniqueness lemma
  (bean el8w tranche 5).

  Final assembly of the Watson boundary argument: apply brick 3's
  `watson_uniqueness_rhp` to the SHIFTED functions `w ↦ f(w + ε)` on `{re > 0}`
  to obtain uniqueness on the shifted half-plane `{re ≥ ε}`, then feed the
  family `(EqOn f g {re ≥ ε})_{ε>0}` to the ε-reduction
  `eqOn_rhp_of_eqOn_shifted` (brick 4b-ii boundary) to conclude on the open
  half-plane `{re > 0}` — dodging the `w = 0` puncture that blocked a direct
  application.

  Building blocks proved here, sorry-free:
    * `tendsto_addRight_cobounded` — translation preserves coboundedness
      (`‖w+ε‖ ≥ ‖w‖ − ‖ε‖ → ∞`);
    * `tendsto_addRight_shifted` — translation maps the filter of brick 3's
      growth hypothesis, `cobounded ⊓ 𝓟{re>0}`, to `cobounded ⊓ 𝓟{re>ε}`.

  With the merged `diffContOnCl_comp_add_const` (DiffContOnCl transport) and the
  growth transport below, the six hypotheses of `watson_uniqueness_rhp` all move
  across the shift. Archimedean (ℂ).

  -- Ref: [sokal1980] https://doi.org/10.1063/1.524408
  -- Ref: [leitner2026] bean el8w tranche 5 — Watson uniqueness brick 4b-ii assembly
-/

import QOU.Transcendental.MathlibExt.BorelWatsonUniqueness
import MathlibExt.BorelWatsonBoundary
import QOU.Transcendental.MathlibExt.BorelWatsonShift

namespace Borel

/-! Archimedean step: T3 `tendsto_addRight_cobounded`. The remaining 4 statement(s) of this file are one per module in the `BorelWatsonShiftFull/` chain; import `QOU.Transcendental.MathlibExt.BorelWatsonShiftFull.WatsonUniquenessRhpOpen` for all of them. -/

open Filter Bornology Topology Complex Set Asymptotics
open scoped Topology

/-- Translation `w ↦ w + ε` preserves coboundedness: `Tendsto (·+ε) cobounded
    cobounded`. Via `‖w + ε‖ ≥ ‖w‖ − ‖ε‖ → ∞` on `cobounded`. -/
theorem tendsto_addRight_cobounded (ε : ℂ) :
    Tendsto (fun w : ℂ => w + ε) (cobounded ℂ) (cobounded ℂ) := by
  rw [← comap_norm_atTop (E := ℂ), tendsto_comap_iff, comap_norm_atTop (E := ℂ)]
  refine tendsto_atTop_mono (fun w => ?_)
    (tendsto_norm_cobounded_atTop.atTop_add (tendsto_const_nhds (x := -‖ε‖)))
  have h := norm_sub_norm_le w (-ε)
  simp only [sub_neg_eq_add, norm_neg] at h
  simpa [Function.comp] using h


end Borel
