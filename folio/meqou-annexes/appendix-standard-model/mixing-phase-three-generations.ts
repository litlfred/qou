import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mixing-phase-three-generations",
  title: "A phase in the mixing matrix needs three generations",
  lean: { ref: "qou:QOU.MixingPhase.mixing_phase_three_generations" },
  uses: ["meqou-foundations:prop:unitary-rephasing-quartet-obstruction"],
  cites: ["kobayashi-maskawa1973"],
  tags: ["appendix", "standard-model", "ckm", "cp-violation", "rephasing", "unitary-matrix"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Issue #18325. Lean: `mixing_phase_three_generations` in `QOU/Transcendental/StandardModel/MixingPhase.lean` for all three items; the ring statements are in `MathlibExt/MixingRephasing.lean` (`quartet_rephase`, `quartet_selfAdjoint_of_card_le_two`, `exists_rephasing`, `exists_not_rephasable`)." },
  ],
});
