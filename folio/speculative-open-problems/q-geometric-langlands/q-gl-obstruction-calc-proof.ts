import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-obstruction-calc",
  renamedFrom: ["prf:q-gl-obstruction-calc-sketch", "rem:q-gl-obstruction-calc-sketch"],
  title: "Proof that a nonzero degree blocks almost every level",
  uses: ["prop:q-gl-obstruction-calc", "prop:q-gl-kummer-filtration"],
  tags: ["geometric-langlands", "kummer"],
});
