import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-braid-genus",
  title: "The degree of the Conway polynomial, and the genus of closed positive braids and torus links",
  uses: ["def:polygonal-link-type", "prop:alexander-theorem"],
  proofs: ["prf:positive-braid-genus"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.genus_of_positive_braids_and_torus_links", validation: "leanok" },
  tags: ["genus", "seifert-surface", "conway-polynomial", "torus-link", "positive-braid"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean (bean qou-t0no): `QOU.MathlibExt.PL.GeomBraid.genus_of_positive_braids_and_torus_links` (`QOU/BraidsAndKnots/GenBraid/GenusFormula.lean`) proves the whole statement for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence. Item 1 is `SeifertSurface.exists_conway` with `HasConway.unique`, item 2 `braidSurface_minimal_of_positive` and `two_mul_seifertGenus_positive`, item 3 `components_torus` and `seifertGenus_torus`. The count of colourings (`Star.finrank_le`) holds over every commutative domain; the dimension of the solutions of the colouring equations (`LaurentSystem.sub_le_finrank`) is taken over a field, since it fails over $\\mathbb{Z}$: the determinant $2T - 1$ has span $1$, but $2y(k+1) = y(k)$ has only the solution $0$ in functions $\\mathbb{Z} \\to \\mathbb{Z}$. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
