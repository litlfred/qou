import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:tower-pair-equality-fixed-level",
  title:
    "Pair-contribution equality at a fixed jet level: $-z^2 \\sum_{(i,j) \\in \\mathcal{P}_n} \\mathrm{Li}_2^q(-|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$ is an exact identity",
  lean: {
    ref: "qou:QOU.BraidKnot.TowerPairEqualityFixedLevel",
    validation: "not_checked",
  },
  uses: ["lem:vhat-pair-commutation-trace", "prop:markov-pair-z2", "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation"],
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
    { kind: "note", date: "2026-12-07", body: "Lean matches the statement: TowerPairEqualityFixedLevel takes the number of centres $N_n$ as a natural number (so $\\mathcal{P}_n$ = pairCentres $N_n$ is finite) and the pair-term identification (I) as the hypothesis hI, and proves $\\mathrm{pairs}_n = z^2 \\sum_{\\mathcal{P}_n} \\Phi$, for any function $\\Phi$ on the pairs (here $\\Phi(i,j) = -\\mathrm{Li}_2^q(-|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$), by distributing $z^2$ over the finite sum." },
    {
      kind: "status",
      body: "**Status: conditional on (I).** Given the pair-term identification (I) and the finite bound $N_n$ on the centres, the lemma follows from\n[`prop:markov-pair-z2`](#prop\\:markov-pair-z2), pair commutativity\n([`lem:vhat-pair-commutation-trace`](#lem\\:vhat-pair-commutation-trace))\nand Markov-trace factorization\n([`thm:markov-trace-factorization`](#thm\\:markov-trace-factorization)).\nThe Lean declaration TowerPairEqualityFixedLevel states (I) and the finite $N_n$ as hypotheses.\n\nThe remaining open piece is the uniform $\\Delta_{\\max}$ bound for\nthe truncation-error formula\n([`prop:jet-tower-convergence`](#prop\\:jet-tower-convergence)).",
    },
  ],
});
