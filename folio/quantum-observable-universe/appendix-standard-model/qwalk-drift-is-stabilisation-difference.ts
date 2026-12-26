import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qwalk-drift-is-stabilisation-difference",
  title: "The drift of the q-weighted walk is the difference of the two framed stabilisations of the unknot under any Markov parameter",
  lean: { ref: "qou:QOU.StandardModel.QWalkNeutrinoStabilisation.firstMoment_eq_stab_diff" },
  uses: ["def:mass-identity"],
  tags: ["neutrino", "markov-trace", "stabilisation", "chirality"],
  proofs: ["prf:qwalk-drift-is-stabilisation-difference"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers QWalkNeutrinoStabilisation (bean qou-l4t2). Commutative ring with q a unit (and q^2 + 1 a unit for part 2). Reading the drift as the chirality bit is an owner-card conjecture (2026-12-04), not proved. Sorry-free, no measured value." },
  ],
});
