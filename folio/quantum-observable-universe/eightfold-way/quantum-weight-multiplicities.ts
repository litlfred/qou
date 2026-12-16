import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weight-multiplicities",
  title: "Highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have the weight multiplicities of $\\mathfrak{g}$",
  cites: ["rosso1988", "chari1994guide"],
  provedIn: { cite: "chari1994guide", locator: "Ch. 10, §10.1 (generic q; after Lusztig and Rosso 1988, Thm 2)" },
  tags: ["drinfeld-jimbo", "highest-weight", "weight-multiplicity", "classical", "quantum-group"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_lattice_statmech_bring_weierstrass_probe.py",
    witness:
      "computations/eightfold_way/eightfold-lattice-statmech-bring-weierstrass.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Added `provedIn`: Chari--Pressley Ch. 10 (§10.1) states and proves the whole result for $q$ not a root of unity, crediting Lusztig and Rosso. Rosso 1988 Thm 2 (checked in library/rosso-1988-cmp-117-581) proves classification by highest weight and complete reducibility but not the equality of weight multiplicities with the classical ones, so it is not used as the single `provedIn` source; Lusztig 1988 (Adv. Math. 70) is not in references.bib." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs highest-weight module types for $\\mathcal{U}_q(\\mathfrak{g})$ (Verma modules and their integrable quotients); no front yet. Tracked in bean 07pq." },
  ],
});
