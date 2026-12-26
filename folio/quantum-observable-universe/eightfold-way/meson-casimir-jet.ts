import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-casimir-jet",
  title: "The first jet of [a]_q[b]_q carries (a² − 1) + (b² − 1), which equals 2ab − 1 only for adjacent pairs",
  lean: { ref: "qou:QOU.EightfoldWay.MesonCasimirJet.thirtysix_qn_mul_jet" },
  uses: ["thm:strange-fusion-pair-selection-and-dashen-shift", "prop:strange-ratio-from-kaon-pion-core"],
  tags: ["eightfold-way", "meson", "kaon", "casimir", "gmor", "scope"],
  proofs: ["prf:meson-casimir-jet"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 3). Covers MesonCasimirJet (`six_qn_jet`, `thirtysix_qn_mul_jet`, `casimir_sum_sub_gmor`, `casimir_sum_eq_gmor_iff`, `kaon_pair_casimir_eq_gmor`). Inputs flagged: the name 'Casimir' for (n²−1)/4 and the reading of 2ab − 1 as the leading-order GMOR strange ratio are interpretations (the latter conditional on N40 and leading-order GMOR); the jets are congruences mod s² with an unspecified remainder. Sorry-free; any commutative ring (jets), ℤ (Casimir identities)." },
  ],
});
