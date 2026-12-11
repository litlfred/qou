import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The Lean theorem `exists_axiom_1_holds` proves all three claims (trivial left radical, non-degeneracy on $*$-closed subspaces, perfect pairing on finite-dimensional $*$-closed subspaces) for any faithful functional on a $*$-algebra over a field. That the Haar state of $\\mathcal{O}_q(\\mathrm{SU}(2))$ is faithful and that its Peter–Weyl truncations are $*$-closed are cited in the remark, not formalised." },
  ],
  label: "lem:qou-exists-axiom-1",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Axiom1.exists_axiom_1_holds",
    validation: "not_checked",
  },
  title: "Axiom 1 — Haar state gives a non-degenerate Frobenius pairing",
  tags: ["haar-state", "frobenius-pairing", "non-degenerate", "woronowicz"],
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:qou-exists-axiom-1"],
  cites: ["woronowicz1987", "woronowicz1988"],
});
