import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "caveat", date: "2026-12-23", body: "The Lean theorem `exists_axiom_1_full` proves the whole statement. The general part (`exists_axiom_1_holds`) is over a commutative ring; only the perfect pairing on a finite-dimensional $*$-closed subspace assumes a field, and the example $h(a) = 2a$ on $\\mathbb{Z}$ shows why. The instance for the Haar state (`haar_pairing_perfect`, from `CompactQuantumMetrics/OqSU2PeterWeylPerfect.lean`) is over any commutative ring in which every $q^k - 1$, $k > 0$, is a unit. In Lean $A_{\\le J}$ is `spinTrunc q (2J + 1)`, and the star is the $R$-linear one (`compactStar`); for real $q$ it agrees with the conjugate-linear star on the matrix coefficients." },
  ],
  label: "lem:qou-exists-axiom-1",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Axiom1.exists_axiom_1_full",
    validation: "not_checked",
  },
  title: "Axiom W1 — Haar state gives a non-degenerate Frobenius pairing",
  tags: ["haar-state", "frobenius-pairing", "non-degenerate", "woronowicz"],
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:qou-exists-axiom-1"],
  cites: ["woronowicz1987", "woronowicz1988"],
});
