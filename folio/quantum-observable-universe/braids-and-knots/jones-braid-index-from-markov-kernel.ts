import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-braid-index-from-markov-kernel",
  title:
    "Jones's braid-index theorem: a braid in the kernel of $r_t$ has the fewest strands in its Markov class",
  lean: {
    ref: "qou:QOU.LinkCarrier.jones_theorem_8",
    validation: "not_checked",
  },
  uses: ["prop:markov-theorem"],
  cites: ["jones1985"],
  proofs: ["prf:jones-braid-index-from-markov-kernel"],
  tags: [
    "braid-index",
    "temperley-lieb",
    "markov-trace",
    "jones-representation",
    "positive-trace",
    "classical",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Transcendental/BraidsAndKnots/JonesBraidIndex/TheoremEight.lean (namespace QOU.LinkCarrier), no sorry and no axiom " +
        "(lexical scan, comments stripped, of its 113-module import closure; no admit or native_decide either). " +
        "The whole statement is jones_theorem_8 (the lean.ref). It rests on QOU.LinkCarrier.strands_le_of_mem_ker and strands_le_of_scalar " +
        "(lean/QOU/BraidsAndKnots/JonesTraceKernel.lean: the statement for every positive Markov trace over an ordered commutative ring with involution and 1 < δ²), " +
        "on traceInvariant_close (the invariant (−δ)^m τ(b)), and on positiveRoot_rootS (lean/QOU/Transcendental/BraidsAndKnots/JonesBraidIndex.lean: " +
        "δ = 2cos(π/k) and positivity of every Markov trace at s = e^{iπ/k}, k ≥ 3, from the path graph through QOU.BraidsAndKnots.JonesPositivityBaseChange.positive_of_graph). " +
        "Closure in the Lean is the quotient of braids by the Markov moves (QOU.LinkCarrier.BraidClosure), so the statement is about Markov classes; " +
        "the reading as link type uses Proposition prop:markov-theorem and is marked as such in the block. " +
        "Core modules covered (triage W2): QOU.Core.LagrangeSpectralWeight, QOU.Core.QCltMarkovLevelOne, QOU.Core.QCltMarkovJonesSymmetric and QOU.Core.MatrixPolynomialConj. " +
        "They are in the import closure only through QOU.Transcendental.Observations.QCltMarkovJonesRoot.OneLtTwoCos " +
        "(via QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe and QCltMarkovJonesSymmetric), which supplies 1 < 2cos(π/k); " +
        "their own content is q-CLT spectral algebra of the Temperley–Lieb generator sum, and they should be re-homed if the q-CLT group gets a block. " +
        "Jones's Theorem 10 (QOU.LinkCarrier.jones_theorem_10) and Corollaries 9 and 11 (QOU.LinkCarrier.jones_corollary_9, jones_corollary_11, in lean/QOU/BraidsAndKnots/JonesBraidIndexCorollaries.lean) are formalised too and are not stated here.",
    },
  ],
});
