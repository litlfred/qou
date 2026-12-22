import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-t-duality-aether",
  renamedFrom: ["prf:bar-t-duality-substrate"],
  title: "Proof of Aether-level bar T-duality: $\\mathcal{E}_q \\leftrightarrow \\mathcal{E}_{1/q}$",
  uses: [
    "prop:bar-t-duality-aether",
    "prop:descartes-elliptic-curve",
    "prop:golden-skew-dual-node",
    "prop:bar-self-dual-confinement-band",
    "rem:t-duality-elliptic",
  ],
});
