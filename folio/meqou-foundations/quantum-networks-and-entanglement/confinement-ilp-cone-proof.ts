import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-ilp-cone",
  of: "prop:confinement-ilp-cone",
  title: "Proof that the confinement ILP is a cone",
  uses: ["prop:confinement-ilp-cone"],
  lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.confinement_ilp_cone" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: `confinement_ilp_cone` and the six lemmas it bundles; each closes by distributing the finite sum, `positivity`/`sq_nonneg`, or `omega`." },
  ],
});
