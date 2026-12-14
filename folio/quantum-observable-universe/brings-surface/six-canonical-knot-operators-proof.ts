import { proof } from "../../schema/builders";

export default proof({
  label: "prf:six-canonical-knot-operators",
  title: "Proof of the $S_3$ realisation by the six canonical knot operators",
  uses: [
    "prop:six-canonical-knot-operators",
    "def:q-reeb-flow-on-color-coords",
    "rem:six-canonical-knot-operators-context",
  ],
});
