import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-roots-torsor",
  title: "Chirality roots as a torsor",
  tags: ["chirality", "causal-filtration", "sheaf", "torsor", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.roots_torsor",
    validation: "leanok",
  },
  uses: ["prop:causal-chirality-sheaf"],
  proofs: ["prf:chirality-roots-torsor"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Approved by owner card tap 2027-01-01, \"A Approve (Recommended)\". Proved in Lean with standard axioms (QOU/PreTranscription/T2ChiralityTorsor.lean)." },
  ],
});
