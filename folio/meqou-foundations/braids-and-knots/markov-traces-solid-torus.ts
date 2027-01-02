import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-traces-solid-torus",
  title: "All Markov traces for braids in a solid torus",
  lean: { ref: "qou:TypeBMarkov.geck_lambropoulou_theorem_4_3" },
  proofs: ["prf:markov-traces-solid-torus"],
  uses: ["thm:markov-trace-ring-level-unique"],
  cites: ["geck-lambropoulou-2004", "jones1987", "lambropoulou1994"],
  tags: ["markov-trace", "hecke-algebra-type-b", "solid-torus", "braid-closure"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 6). Lean: BraidKnotOctonion/TypeBMarkov. The result is geck_lambropoulou_theorem_4_3 (Unique.lean), uniqueness is IsMarkovTrace.ext. The trace with y_k = y^k is in Trace.lean and Expectation.lean, the change to R[X] in Union.lean (exists_markovTrace). The action on the free module is in Induced.lean. That the maps H_n to H_{n+1} are injective follows from their left inverse, expect_incl in Expectation.lean; it is not stated as a theorem. Definition.lean shows that the Markov condition is the one of the source. Not in Lean: the example (a script checks it, and it checks existence, uniqueness and the number of free values for n up to 3 modulo a prime), the sentence on the restriction to the g_i, and that closures of these braids are the links in a solid torus." },
  ],
});
