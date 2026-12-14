import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-torus-chain",
  title: "Argument that the canonical closure is a chain of $A$ three-bridge nucleon links",
  uses: [
    "conj:canonical-closure-torus-chain",
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-nuclear-word-components",
    "prop:closed-braid-connected-sum",
    "prop:milnor-total-curvature-bridge",
  ],
  cites: ["birman1974", "milnor1950"],
});
