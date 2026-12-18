import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-normalised-markov-invariance",
  title: "The writhe-normalised Markov trace is unchanged by the Markov moves",
  proofs: ["prf:writhe-normalised-markov-invariance"],
  uses: ["prop:markov-trace-hecke-functional"],
  cites: ["markov1936", "birman1974", "jones1987"],
  lean: {
    ref: "qou:QOU.BraidKnot.HeckeFunctional.WritheNormalised.normTr_stab_pos",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "New block: the braid side of item 2 of conj:transfer-matrix-level-independence (bean qou-8nrb). Lean, sorry-free, axioms propext, Classical.choice, Quot.sound: normTr_conj, normTr_stab_pos, normTr_stab_neg, towerTr_mul_twGenInv in the sibling .lean. Markov's theorem is cited, not formalised.",
    },
  ],
  tags: ["markov-trace", "markov-theorem", "writhe", "link-invariant", "hecke-algebra"],
});
