import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-octahedral-tiling",
  title: "Proof of the octahedral tiling of the Borromean rings",
  uses: [
    "prop:borromean-octahedral-tiling",
    "meqou-geometry-and-mass:prop:ideal-gluing-presentation",
    "meqou-geometry-and-mass:prop:thurston-volume-additivity",
    "meqou-geometry-and-mass:thm:kummer-bloch-wigner-identity",
  ],
  cites: ["ratcliffe"],
  citedSteps: [{ cite: "ratcliffe" }],
});
