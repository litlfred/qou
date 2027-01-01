import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-many-body-terms",
  label: "prf:sm-many-body-terms",
  title: "Proof of the terms of many bodies",
  lean: { ref: "qou:QOU.StandardModel.TermAddresses.terms_of_many_bodies", validation: "leanok" },
  uses: ["prop:sm-many-body-terms", "meqou-standard-model:def:cell-term", "meqou-standard-model:thm:cell-expansion-exhaustive", "meqou-standard-model:thm:cell-expansion-connected", "prop:sm-pair-terms"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: \"now we can also use this to prove completeness on terms for things like mass, binding, alpha, beta etc according to the newly defined Std Model?\" Builds on prop:sm-constituents-complete; the per-formula comparison is docs/audits/2026-12-29-term-completeness-by-sector.md. Epic qou-x2v3." },
  ],
});
