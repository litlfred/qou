import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-momentum-properties",
  title: "Additivity, Markov invariance, and parity of $q$-momentum",
  lean: { ref: "qou:QOU.Archimedean.qMomentumP_additive",
    validation: "not_checked",
  },
  uses: ["def:q-momentum"],
  proofs: ["prf:q-momentum-properties"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Item 2's parenthetical cites the cyclic property of the trace; the proof uses the exponent-sum homomorphism. Lean `qMomentumP` uses the summand (q^(2 eps)-1)/(q^2-1), which differs from [eps]_q at eps = -1." },
  ],
  tags: [
    "momentum",
    "q-deformed",
    "additivity",
    "markov-invariance",
    "parity",
  ],
});
