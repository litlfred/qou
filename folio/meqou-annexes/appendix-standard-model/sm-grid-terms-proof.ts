import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-grid-terms",
  label: "prf:sm-grid-terms",
  title: "Proof of the labels, weak currents and one-loop sums from the grid",
  lean: { ref: "qou:QOU.StandardModel.TermAddresses.terms_from_the_grid", validation: "leanok" },
  uses: ["prop:sm-grid-terms", "meqou-standard-model:prop:sm-constituents-complete", "meqou-foundations:def:exterior-states"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: \"now we can also use this to prove completeness on terms for things like mass, binding, alpha, beta etc according to the newly defined Std Model?\" Builds on prop:sm-constituents-complete; the per-formula comparison is docs/audits/2026-12-29-term-completeness-by-sector.md. Epic qou-x2v3." },
  ],
});
