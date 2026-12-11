import { remark } from "../../schema/builders";

export default remark({
  label: "rem:canonical-closure-torus-chain-sketch",
  renamedFrom: ["prf:canonical-closure-torus-chain"],
  interprets: "conj:canonical-closure-torus-chain",
  title: "Argument sketch: the canonical closure as a chain of $(2,\\mathrm{odd})$-torus knots",
  uses: [
    "conj:canonical-closure-torus-chain",
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:closed-braid-connected-sum",
    "prop:milnor-total-curvature-bridge",
  ],
  cites: ["birman1974", "milnor1950"],
});
