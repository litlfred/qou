import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-framed-braids",
  title: "The Markov trace for framed braids",
  lean: { ref: "qou:YokonumaMarkov.chlouveraki_theorem_6_20" },
  proofs: ["prf:markov-trace-framed-braids"],
  uses: ["thm:markov-trace-ring-level-unique", "prop:markov-traces-solid-torus"],
  cites: ["jones1987", "juyumaya2004", "chlouveraki2016-hdr"],
  tags: ["markov-trace", "yokonuma-hecke-algebra", "framed-braid", "framing"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 6). Lean: BraidKnotOctonion/YokonumaMarkov. The result is chlouveraki_theorem_6_20 (Union.lean), with exists_markovTrace and IsMarkovTrace.unique. The action on the free module is in Induced.lean, the maps E_n are in Expectation.lean, the formula (2) is E_conj and the trace property tau_mul_comm (Trace.lean). Lean numbers the strands from 0, so its g n is g_{n+1} here. Lean writes the inverse powers t^(-s) as t^(d-s). Not in Lean: the examples, the remark on traces without the third condition, the comparison with the usual form for b = q, and that the algebra describes framed braids. A script checks existence and uniqueness modulo a prime for (d, n) = (1,3), (2,2), (3,2), (4,2), (2,3)." },
  ],
});
