import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-octahedral-tiling",
  title: "Proof of the octahedral tiling of the Borromean rings",
  uses: [
    "prop:borromean-octahedral-tiling",
    "prop:ideal-gluing-presentation",
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
  ],
  cites: ["ratcliffe"],
  citedSteps: [{ cite: "ratcliffe" }],
});
