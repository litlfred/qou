import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-ideal-octahedra-volume",
  renamedFrom: ["prf:borromean-octahedral-tiling"],
  of: "prop:borromean-ideal-octahedra-volume",
  title: "Proof of the octahedral tiling of the Borromean rings",
  uses: [
    "prop:borromean-ideal-octahedra-volume",
    "prop:ideal-gluing-presentation",
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
  ],
  lean: { ref: "qou:QOU.Archimedean.KnotComplementPoincare.borromean_octahedral_tiling" },
  cites: ["ratcliffe"],
  citedSteps: [{ cite: "ratcliffe" }],
});
