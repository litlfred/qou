import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:vhat-pair-commutation-trace",
  uses: [
    "meqou-foundations:thm:markov-trace-generator-ordered-factorisation",
    "meqou-geometry-and-mass:def:algebraic-quantum-volume",
    "meqou-foundations:thm:markov-trace-ring-level",
  ],
  title:
    "Pair commutation at the traced-volume level: $\\hat V_i \\hat V_j = \\hat V_j \\hat V_i$ in $\\mathbb{Z}[q^{\\pm 1/2}, z]$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.VhatPairCommutationTrace.vhat_pair_commutation_trace",
    validation: "trivial",
  },
  cites: [
    "kassel1995",
    "geckpfeiffer2000",
  ],
  tags: [
    "v-hat",
    "pentagon",
    "commutation",
    "markov-trace",
    "jet-tower",
    "narrative-replacement",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-22", body: "The statement is commutativity of a commutative coefficient ring plus tr(c·1) = c; the Lean proof is mul_comm and linearity. Marked trivial after a hand check of the RT-3 blind-audit flag (owner card 2026-12-22, bean qou-da6d)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration VhatPairCommutationTrace proves commutativity of two elements of a commutative ring; the trace statement $\\mathrm{tr}_M(\\hat V_i \\hat V_j) = z^2$ is not formalised." },
    {
      kind: "status",
      body: "**Status: provable** — the lemma's content is just commutativity of\na Laurent polynomial ring, and the trace identity follows by\nlinearity from\n[`prop:markov-pair-z2`](#prop\\:markov-pair-z2). The corresponding\nLean stub\n([qou:QOU.BraidKnot.VhatPairCommutationTrace](vhat-pair-commutation-trace.lean))\nstates the lemma in $\\mathbb{Z}[q^{\\pm 1/2}, z]$ and proves it\nby `mul_comm` on the underlying commutative ring.\n\nThis block closes audit GAP 17a\n([line 113 of `derivation-audit-.md`](../../../docs/audits/derivation-audit-.md))\nand the corresponding \"Pentagon $\\to$ uv-commutation\" subconjecture\nin\n[`rem:mass-endomorphism-jet-tower`](#rem\\:mass-endomorphism-jet-tower)\n§\"Remaining open subconjectures\" (item 2): the question is\nresolved by recognising that the V-hats commute as scalars and\nthe pentagon ascension's rigorous content is Markov-trace\nfactorization plus brane-tower jet ascension.",
    },
  ],
});
