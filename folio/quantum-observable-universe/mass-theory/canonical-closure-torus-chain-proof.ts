import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-torus-chain",
  title: "Argument that the canonical closure is a chain of $(2,\\mathrm{odd})$-torus knots",
  uses: [
    "conj:canonical-closure-torus-chain",
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:closed-braid-connected-sum",
    "prop:milnor-total-curvature-bridge",
    "prop:torus-knot-seifert-alexander",
  ],
  cites: ["birman1974", "milnor1950"],
});
