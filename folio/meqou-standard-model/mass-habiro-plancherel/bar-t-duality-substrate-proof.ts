import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-t-duality-aether",
  renamedFrom: ["prf:bar-t-duality-substrate"],
  title: "Proof of Aether-level bar T-duality: $\\mathcal{E}_q \\leftrightarrow \\mathcal{E}_{1/q}$",
  uses: [
    "prop:bar-t-duality-aether",
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
    "meqou-foundations:prop:bar-dual-golden-node",
    "prop:bar-self-dual-confinement-band",
    "meqou-geometry-and-mass:rem:t-duality-elliptic",
  ],
});
