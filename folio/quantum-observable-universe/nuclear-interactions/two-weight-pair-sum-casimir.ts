import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-weight-pair-sum-casimir",
  title: "A contact force with different $(1,0)$ and $(0,1)$ strengths sums to an SU(4) Casimir and one spin–isospin term",
  lean: { ref: "qou:QOU.Nuclear.TwoWeightPairSum.two_weight_pair_sum_every_item" },
  proofs: ["prf:two-weight-pair-sum-casimir"],
  uses: ["prop:spin-isospin-edge-channel-split"],
  cites: ["wigner1937"],
  tags: ["su4", "supermultiplet", "spin-isospin", "casimir"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.TwoWeightPairSum.two_weight_pair_sum_every_item. Axioms propext, Classical.choice, Quot.sound at most. That C is the quadratic Casimir of SU(4) is `QOU.Nuclear.TwoWeightPairSum.su4_casimir`, and the check on the deuteron state is `deuteron` (`QOU/Nuclear/TwoWeightSu4Casimir.lean`). Issue #21300." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free, an identity over the integers with s = 2S and t = 2T (the operator form of the statement is proved here and not in Lean): `NucleonSU4TwoCoupling.pairSum32` (the sum rules for A, B and X are hypotheses there and are derived in the proof here), `pair_irreps` (the projections), `su4_limit` (equal strengths)." },
  ],
});
