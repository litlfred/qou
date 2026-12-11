import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: QOU.PreTranscription.T2BraidingEigenvalue.braiding_eigenvalue_extraction proves items 1–4 over any commutative ring $R$ and $R$-algebra $E$; root_cases proves item 5 over a domain. The field step (two-dimensional $E$ gives the relation) is QOU.Core.BraidingQuadraticOfFinrankTwo.exists_quadratic_of_finrank_eq_two. The older archimedean specialisation QOU.BraidingHecke.braiding_hecke_extraction is kept." },
  ],
  label: "prop:braiding-eigenvalue-extraction",
  title:
    "Extraction of $q$ from the braiding eigenvalues",
  cites: ["kassel1995", "woronowicz1988"],
  tags: [
    "braiding",
    "eigenvalue",
    "substrate-parameter",
    "hecke-algebra",
    "categorical",
  ],
  proofs: ["prf:braiding-eigenvalue-extraction"],
  lean: { ref: "qou:QOU.PreTranscription.T2BraidingEigenvalue.braiding_eigenvalue_extraction",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter"],
});
