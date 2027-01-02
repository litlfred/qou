import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-averaged-crossing-is-charge-symmetric",
  title: "The colour-averaged crossing squares to a scalar and is charge symmetric",
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.cleared_colour_avg_hecke_and_line_collapse" },
  proofs: ["prf:colour-averaged-crossing-is-charge-symmetric"],
  uses: ["meqou-foundations:prop:hecke-relations-from-braiding", "prop:chiral-holonomy-charge-symmetry"],
  tags: ["nuclear", "gluon-exchange", "hecke-algebra", "charge-symmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 1 of ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog (qou-q6lw). Item 3 is colour_sector_charge_conjugation_and_zero_nucleon_charm. Sorry-free; CommRing." },
  ],
});
