import { proposition } from "../../schema/builders";

/**
 * The exact n² of the hydrogen ladder, read off the Hecke algebra: the full
 * twist (the Murphy product) acts on the two-row seminormal module by q^{2c}, and 4c − k² + 4k + 1
 * = (a − b + 1)². Research for bean qou-ezhl.
 */
export default proposition({
  label: "prop:rydberg-content-ladder",
  title: "The principal number squared as the full-twist exponent of a two-row diagram",
  lean: {
    ref: "qou:QOU.Observations.RydbergContentLadder.content_ladder_every_item",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:hecke-jucys-murphy-central-spectrum",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "prop:shell-capacity-self-square",
  ],
  tags: ["hydrogen", "rydberg", "pauli", "jucys-murphy", "content", "two-row", "no-second-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Observations.RydbergContentLadder.content_ladder_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"are the self-square of one irreducible\": \", as in [the shell-capacity self-square](#prop:shell-capacity-self-square)\" (link to a later chapter). Reversed: that proposition now links back here." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Thread 'Derive the hydrogen 1/n2 ladder', bean qou-ezhl, owner card 'Prove the full-twist step in Lean'. Lean: `HeckeTemperleyLieb.MurphyProductTwist` (`seminormalRep_murphyProd`, `twoRow_content_sum`) and `QOU.Observations.RydbergContentLadder` (`four_contentSum_two_row`, `every_n_occurs`, `rydberg_of_pauli`). `#print axioms`: propext, Classical.choice, Quot.sound only. Full twist = Murphy product proved as `fullTwist_eq_murphyProd` (same file), after the owner's 'and murphy product'.",
    },
  ],
});
