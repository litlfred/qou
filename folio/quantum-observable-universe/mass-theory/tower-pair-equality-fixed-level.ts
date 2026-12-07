import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:tower-pair-equality-fixed-level",
  title:
    "Pair-contribution equality at a fixed jet level: $z^2 \\sum_{(i,j) \\in \\mathcal{P}_n} \\Phi_q(|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$ is an exact identity",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.TowerPairEqualityFixedLevel.tower_pair_equality_fixed_level",
    validation: "not_checked",
  },
  uses: ["lem:vhat-pair-commutation-trace", "prop:markov-pair-z2"],
  cites: [
    "kassel1995",
    "geckpfeiffer2000",
  ],
  tags: [
    "pair-contribution",
    "markov-trace",
    "jet-tower",
    "sharpness",
    "equality",
    "narrative-replacement",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration TowerPairEqualityFixedLevel proves the identity for pairContribTotal, which is defined as $z^2$ times the sum of pair contributions, so the equality holds by construction; that the pair contribution at level $n$ is this sum of $\\Phi_q(|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$ is not formalised." },
    {
      kind: "status",
      body: "**Status: conditional on (I).** Given the pair-term identification (I) and the finite bound $N_n$ on the centres, the lemma follows from\n[`prop:markov-pair-z2`](#prop\\:markov-pair-z2), pair commutativity\n([`lem:vhat-pair-commutation-trace`](#lem\\:vhat-pair-commutation-trace))\nand Markov-trace factorization\n([`thm:markov-trace-factorization`](#thm\\:markov-trace-factorization)).\nThe Lean declaration TowerPairEqualityFixedLevel holds by the definition of pairContribTotal and states neither (I) nor the bound $N_n$.\n\nThe remaining open piece is the uniform $\\Delta_{\\max}$ bound for\nthe truncation-error formula\n([`prop:jet-tower-convergence`](#prop\\:jet-tower-convergence)).",
    },
  ],
});
