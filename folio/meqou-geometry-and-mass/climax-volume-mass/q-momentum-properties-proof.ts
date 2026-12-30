import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-momentum-properties",
  title: "Proof of additivity, Markov invariance, and parity of $q$-momentum",
  uses: ["prop:q-momentum-properties", "def:q-momentum"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `qMomentumP` sums (q^(2 eps) - 1)/(q^2 - 1) = q^(eps - 1)[eps]_q, which is 1 at eps = 1 but -q^(-2) at eps = -1, not [-1]_q = -1; its additivity theorem `qMomentumP_additive` (sorry-free) is list-fold additivity and holds for either summand. Its docstring attributes additivity to the trace; the narrative uses the exponent-sum homomorphism. The formaliser should align the summand with [eps]_q." },
  ],
  lean: { ref: "qou:QOU.Archimedean.qMomentumP_additive",
    validation: "not_checked",
  },
});
