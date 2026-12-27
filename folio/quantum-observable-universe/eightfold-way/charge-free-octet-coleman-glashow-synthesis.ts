import { remark } from "../../schema/builders";

export default remark({
  label: "rem:charge-free-octet-coleman-glashow-synthesis",
  title: "Pair-charge shifts on the whole octet need only equal down and strange charges",
  lean: {
    ref: "qou:QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis.charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing",
  },
  uses: ["rem:u-spin-coleman-glashow", "prop:baryon-octet-decomposition"],
  cites: ["colemanglashow1961"],
  tags: ["eightfold-way", "baryon", "coleman-glashow", "electromagnetic", "lambda-sigma"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers LambdaSigmaTwoChannelBracketAndUSpinSynthesis (section 3). Inputs flagged: the cleared shifts 12δ_B are defined as pair-charge sums weighted by fixed octet vectors; the squared mixing is defined as 3·(raw mixing)²; the only hypothesis is q_d = q_s; the charges (2/3, −1/3, −1/3) enter only in the rational specialization. Sorry-free; CommRing, and ℚ for the normalized specialization." },
  ],
});
