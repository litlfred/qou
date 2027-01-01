import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-pair-terms",
  label: "prf:sm-pair-terms",
  title: "Proof of the terms of a pair of bodies",
  lean: { ref: "qou:QOU.StandardModel.TermAddresses.terms_of_a_pair", validation: "leanok" },
  uses: ["prop:sm-pair-terms", "meqou-standard-model:def:standard-model", "meqou-foundations:prop:sector-independence", "meqou-standard-model:prop:sm-constituents-complete", "meqou-foundations:def:strand-force"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: \"now we can also use this to prove completeness on terms for things like mass, binding, alpha, beta etc according to the newly defined Std Model?\" Builds on prop:sm-constituents-complete; the per-formula comparison is docs/audits/2026-12-29-term-completeness-by-sector.md. Epic qou-x2v3." },
  ],
});
