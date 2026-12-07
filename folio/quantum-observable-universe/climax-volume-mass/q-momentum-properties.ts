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
    { kind: "note", date: "2026-12-07", body: "Item 1 reason restated to the exponent-sum homomorphism and the parity-violation sentence of item 4 removed (owner card, group B statement fixes): [+-1]_q = +-1, so p_q is the exponent sum and p_q(beta^sigma) = -p_q(beta) for every q. Item 2's parenthetical still cites the cyclic property of the trace; the proof uses the homomorphism. Lean `qMomentumP` uses the summand (q^(2 eps)-1)/(q^2-1), which differs from [eps]_q at eps = -1." },
  ],
  tags: [
    "momentum",
    "q-deformed",
    "additivity",
    "markov-invariance",
    "parity",
  ],
});
