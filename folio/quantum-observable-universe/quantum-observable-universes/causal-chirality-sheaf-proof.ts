import { proof } from "../../schema/builders";

export default proof({
  label: "prf:causal-chirality-sheaf",
  title: "Proof: Chirality roots form a sheaf on the causal prefix site",
  lean: { ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.causal_chirality_sheaf" },
  uses: ["prop:causal-chirality-sheaf"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: glues uniquely along binary joins; this is `isJoinSheaf_iff` in `QOU.PreTranscription.T0PrefixCausalSite`." },
  ],
});
