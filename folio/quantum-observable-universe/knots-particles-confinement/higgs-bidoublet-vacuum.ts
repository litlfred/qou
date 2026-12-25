import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-bidoublet-vacuum",
  title: "Higgs bidoublet vacuum $X_H = A^{(H)} \\otimes A^{(H)*}$",
  tags: ["categorical-higgs", "bidoublet", "custodial", "vacuum", "rigid-monoidal"],
  defines: ["higgs-bidoublet-vacuum"],
  lean: { ref: "qou:QOU.Gravity.HiggsBidoublet.bidoubletVacuum", validation: "not_checked" },
  cites: [
    "sikivie-susskind-voloshin-zakharov1980",
    "logan2014-tasi-higgs",
    "plantey-solberg2024-custodial",
    "etingof-gelaki-nikshych-ostrik2015-tensor-categories",
  ],
  uses: ["prop:higgs-vacuum-residual-idempotent", "conj:g-action-on-aether", "sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Added the paragraph naming the gauge action on X_H as named choice N71 (new paragraph after fact 2; no earlier wording replaced). Owner card tap 2026-12-25 21:45:33Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8M7ThWkYgUXxCnMfsjNigf), option \"PR plus a named-choice row\". Lean: QOU.StandardModel.HiggsGaugeEmbeddingPremise (HiggsRealifiedDoubletEmbedding); audit docs/audits/2026-12-25-gauge-embedding-premise.md." },
    { kind: "status", date: "2026-12-25", body: "Fact 1 now names C as the custodial category (diagonal SU(2)_V); former wording: the vacuum point is a morphism of C, with C unspecified. Owner card tap 2026-12-25 17:28:51Z, option \"Reword both\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBDCdzfpzsJ2Sf2ZG2vnTrq). Basis: QOU.StandardModel.HiggsGaugeEmbeddingPremise / HiggsCovariantShadowObstruction (a vacuum invariant under SU(2)_L x U(1)_Y gives zero W and Z mass)." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.Gravity.HiggsBidoublet. Former wording: is forced by two facts, both checked in Lean. | (Schur's lemma, `no_vacuum_point_on_simple`) | (the zig-zag identity, `coevaluation_ne_zero`)" },
  ],
});
