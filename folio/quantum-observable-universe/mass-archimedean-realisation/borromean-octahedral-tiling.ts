import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-octahedral-tiling",
  title: "The Borromean rings: two ideal octahedra over $\\mathbb{Z}[i]$ and volume $8G$",
  tags: [
    "borromean",
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "octahedron",
    "bloch-wigner",
    "catalan",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.KnotComplementPoincare.borromean_octahedral_tiling",
    validation: "leanok",
  },
  uses: ["prop:artin-faithful-action", "prop:ideal-gluing-presentation", "prop:thurston-volume-additivity", "thm:kummer-bloch-wigner-identity"],
  proofs: ["prf:borromean-octahedral-tiling"],
  cites: ["thurston1978", "birman1974"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean: `QOU.Core.BorromeanGluing` (Artin action, holonomy over $\\mathbb{Z}[i]$, gluing, edge, cusp and generation checks), `QOU.Archimedean.KnotComplementPoincare.borromeanTiling`, `quotientVolume_borromean`, `borromeanHolonomyOver_injective_free` and `borromean_octahedral_tiling`. Cited, not formalised: Artin's theorem on the group of a closed braid, and the homeomorphism of the quotient with the complement. Tracking: bean qou-7y3g.",
    },
  ],
});
