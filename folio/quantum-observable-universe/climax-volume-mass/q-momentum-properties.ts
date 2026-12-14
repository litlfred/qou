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
    { kind: "note", date: "2026-12-07", body: "Item 2's parenthetical cites the cyclic property of the trace; the proof uses the exponent-sum homomorphism. Lean `qMomentumP` sums the q-integers $[\\varepsilon]_q = (q^\\varepsilon - q^{-\\varepsilon})/(q - q^{-1})$, and `q-momentum-properties.lean` proves all four items on crossing-sign lists: additivity (`qMomentumP_additive`), the exponent sum on $\\pm 1$ signs (`qMomentumP_eq_expSum`), conjugation by a generator (`qMomentumP_conj`), the Markov II shift (`qMomentumP_stabilise`) and the parity (`qMomentumP_mirror`). The definition block's `qMomentum` in `q-momentum.lean` still uses the summand $(q^{2\\varepsilon}-1)/(q^2-1)$, which gives $-q^{-2}$ at $\\varepsilon = -1$." },
  ],
  tags: [
    "momentum",
    "q-deformed",
    "additivity",
    "markov-invariance",
    "parity",
  ],
});
