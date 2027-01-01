import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-trace-real-parameter",
  title: "A strictly positive Markov trace exists exactly when the deformation parameter is real",
  proofs: ["prf:positive-trace-real-parameter"],
  lean: { ref: "qou:QOU.MathlibExt.TemperleyLiebMarkov.positive_trace_and_real_parameter",
    validation: "not_checked",
  },
  uses: [
    "thm:jones-markov-trace",
    "def:quantum-observable-universe",
    "thm:universe-with-given-loop-value",
  ],
  cites: ["jones1983"],
  tags: ["markov-trace", "temperley-lieb", "positivity", "aether-parameter", "index"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Proved in Lean over commutative rings. Items 1 and 2 are positive_trace_and_real_parameter (HeckeTemperleyLieb/TLPositiveTraceRealParameter.lean); the case K = C is positive_trace_and_real_q (HeckeTemperleyLieb/TLPositiveTraceComplex.lean). The estimate for the numbers t_k is four_mul_le_one and its converse normInt_pos; the squares in the spin chain are positive_spin. Bean qou-imr3. Literature: the two cases for the loop value are the necessity half of Jones, Index for subfactors (jones1983); the proof here uses only the traces of the Jones-Wenzl projectors.",
    },
  ],
});
