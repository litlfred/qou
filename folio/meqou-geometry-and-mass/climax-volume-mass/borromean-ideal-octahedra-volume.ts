import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-ideal-octahedra-volume",
  renamedFrom: ["prop:borromean-octahedral-tiling"],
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
  uses: [
    "meqou-foundations:prop:artin-faithful-action",
    "prop:ideal-gluing-presentation",
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
  ],
  proofs: ["prf:borromean-ideal-octahedra-volume"],
  cites: ["thurston1978"],
});
