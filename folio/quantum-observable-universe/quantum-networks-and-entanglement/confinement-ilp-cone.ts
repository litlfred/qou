import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-ilp-cone",
  lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.confinement_ilp_cone" },
  title: "The confinement ILP is a cone; star-triangle breaks integrality",
  uses: ["def:confinement-ilp", "def:electrical-network"],
  proofs: ["prf:confinement-ilp-cone"],
  tags: ["ilp", "dual-cone", "lattice-points", "laplacian", "star-triangle", "pre-transcription"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Lean, sorry-free over ℤ: `QOU/PreTranscription/ConfinementConeILP.lean` (`confinement_ilp_cone` bundles `feasible_zero`, `feasible_lincomb`, `feasible_of_rows`, `lapForm_nonneg`, `lapForm_add`, `ydelta_not_integral`). Companion invariances (row rescaling, relabelling) in `T2ConeInvariance.lean`. Owner tap 2026-12-18 \"Braid interactions, after networks\".",
    },
  ],
});
