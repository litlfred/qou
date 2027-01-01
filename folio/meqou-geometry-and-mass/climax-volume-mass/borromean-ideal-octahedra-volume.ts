import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-ideal-octahedra-volume",
  title: "Two-octahedron $\\mathrm{SL}(2, \\mathbb{Z}[i])$ tiling of the Borromean complement and volume $8G$",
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
  tags: ["borromean", "hyperbolic-volume", "ideal-tetrahedron", "octahedron", "bloch-wigner", "catalan"],
});
