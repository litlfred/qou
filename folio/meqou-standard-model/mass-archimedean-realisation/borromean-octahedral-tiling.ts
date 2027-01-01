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
  uses: ["meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume", "meqou-foundations:prop:artin-faithful-action", "meqou-geometry-and-mass:prop:ideal-gluing-presentation", "meqou-geometry-and-mass:prop:thurston-volume-additivity", "meqou-geometry-and-mass:thm:kummer-bloch-wigner-identity"],
  proofs: ["prf:borromean-octahedral-tiling"],
  cites: ["thurston1978"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean: `QOU.Core.BorromeanGluing` (Artin action, holonomy over $\\mathbb{Z}[i]$, gluing, edge, cusp and generation checks), `QOU.Archimedean.KnotComplementPoincare.borromeanTiling`, `quotientVolume_borromean`, `borromeanHolonomyOver_injective_free` and `borromean_octahedral_tiling`. The homeomorphism of the quotient with the complement is thm:borromean-complement (bean qou-brcp). Tracking: bean qou-7y3g.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Artin's theorem on the group of a closed braid is now proved in Lean: `BraidKnotOctonion.ClosedBraidPlane.nonempty_fundamentalGroup_equiv_borromean` identifies `BorromeanGroup` with the fundamental group of the complement of the polygonal closure of the word (issue #20107).",
    },
  ],
});
