import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:tower-pair-equality-fixed-level",
  title:
    "Pair-contribution equality at a fixed jet level: $z^2 \\sum_{(i,j) \\in \\mathcal{P}_n} \\Phi_q(|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$ is an exact identity",
  lean: {
    ref: "qou:QOU.BraidKnot.TowerPairEqualityFixedLevel",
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
    { kind: "note", date: "2026-12-07", body: "Statement restated (owner-approved) to name its hidden hypotheses: (I) the pair-term identification, and a finite upper bound $N_n$ on the centres, so that $\\mathcal{P}_n$ is finite. The \"Status: provable\" note below predates this: the lemma is conditional on (I). Lean TowerPairEqualityFixedLevel holds by the definition of pairContribTotal and does not state (I) or the bound $N_n$." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration TowerPairEqualityFixedLevel proves the identity for pairContribTotal, which is defined as $z^2$ times the sum of pair contributions, so the equality holds by construction; that the pair contribution at level $n$ is this sum of $\\Phi_q(|\\hat V_i^{(n)} \\hat V_j^{(n)}|)$ is not formalised." },
    {
      kind: "status",
      body: "**Status: provable** — the lemma's content is `prop:markov-pair-z2`\nplus pair commutativity\n([`lem:vhat-pair-commutation-trace`](#lem\\:vhat-pair-commutation-trace))\nplus Markov-trace factorization\n([`thm:markov-trace-factorization`](#thm\\:markov-trace-factorization)),\nall of which are themselves provable. The corresponding Lean stub\n[qou:QOU.BraidKnot.TowerPairEqualityFixedLevel](tower-pair-equality-fixed-level.lean)\nstates the lemma in the abstract form `tr_M(prod over P_n) = z^2 * (sum\nof dilogs)` and reduces to those upstream lemmas.\n\nThis block closes audit GAP 17b\n([line 114 of `derivation-audit-.md`](../../../docs/audits/derivation-audit-.md))\nand the corresponding \":refterm[Descent]{#descent} involution on pairs / pentagon\nsharpness\" subconjecture: the level-$n$ pair formula is an exact\nequality. The empirical residual to CODATA at light atoms reflects\nincomplete tower truncation (level $\\ge 1$ contributions), not a\nsharpness gap in the level-$n$ formula.\n\nThe remaining open piece is the uniform $\\Delta_{\\max}$ bound for\nthe truncation-error formula\n([`prop:jet-tower-convergence`](#prop\\:jet-tower-convergence)),\ntracked as workplan task **P3.4**.",
    },
  ],
});
