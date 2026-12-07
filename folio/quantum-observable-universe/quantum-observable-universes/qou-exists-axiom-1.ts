import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: exists_axiom_1_holds now proves trivial radical and perfect pairing on *-closed truncations from a faithful functional.) The Lean declaration `exists_axiom_1_frobenius` returns the Frobenius–Hopf data already carried by a given quantum observable universe; that the Haar state on $\\mathcal{O}_q(\\mathrm{SU}(2))$ provides a faithful integration is not formalised." },
  ],
  label: "lem:qou-exists-axiom-1",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Axiom1.exists_axiom_1_holds",
    validation: "not_checked",
  },
  title: "Axiom 1 — Haar state gives a non-degenerate Frobenius pairing",
  tags: ["haar-state", "frobenius-pairing", "non-degenerate", "woronowicz"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-1"],
  cites: ["woronowicz1987"],
});
