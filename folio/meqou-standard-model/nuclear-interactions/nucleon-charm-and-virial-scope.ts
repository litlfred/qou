import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nucleon-charm-and-virial-scope",
  title: "No charm in the nucleon and no zero of the two-body term",
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.boyle_virial_and_cyclotomic_resonance_diagnostic" },
  uses: ["prop:colour-averaged-crossing-is-charge-symmetric"],
  tags: ["nuclear", "charge-conjugation", "virial-expansion", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 1 of ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog (qou-q6lw, qou-tekm). The bond factor is an argument of the theorem; that the paper's two-body trace has f < 1 is not proved there. Sorry-free." },
  ],
});
