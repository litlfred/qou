import { proof } from "../../schema/builders";

export default proof({
  label: "prf:optimal-normal-form-valley",
  title: "Proof that a prefix-closed normal-form support collapses to exactly $A$ terms",
  uses: ["thm:optimal-normal-form-valley", "meqou-standard-model:def:gs-quotient-ideals-I8-I9"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): optimal_from_prefix_closed, standardBasis_not_absorbable" },
  ],
});
