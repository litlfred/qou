import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lambda-sigma-diquark-commutant-and-borromean-ratio",
  title: "The diquark projectors span the commutant of σ₁, and the Borromean splitting is a fixed multiple of the one-crossing splitting",
  lean: {
    ref: "qou:QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis.diquark_commutant_and_borromean_ratio",
  },
  uses: ["prop:baryon-octet-decomposition", "prop:hook-block-of-three-strands", "prf:baryon-octet-decomposition"],
  cites: ["jimbo1986"],
  tags: ["eightfold-way", "baryon", "hecke-algebra", "lambda-sigma"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis.diquark_commutant_and_borromean_ratio. Axioms propext, Classical.choice, Quot.sound at most. Issue #21174." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers LambdaSigmaTwoChannelBracketAndUSpinSynthesis (sections 1 and 2). Inputs flagged: the 2×2 model of σ₁ and V on S^(2,1) is an explicit upper-triangular model (HyperbolicMesonClaspAndDiquarkSplit.op21Sigma0), not the diagonal basis of prf:baryon-octet-decomposition; the commutant iff and the unique coordinates need u·[2]_q = 1, without it only the cleared forward direction is proved; the two-channel operator ασ₁ + βV³ has free coefficients α, β; no identification of a trace with a mass. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for positivity." },
  ],
});
