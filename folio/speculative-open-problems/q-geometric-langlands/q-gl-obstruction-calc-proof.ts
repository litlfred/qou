import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-obstruction-calc-sketch",
  sketch: true,
  of: "conj:q-gl-obstruction-calc",
  renamedFrom: ["prf:q-gl-obstruction-calc", "rem:q-gl-obstruction-calc-sketch"],
  title: "Obstruction to $q$-flatness",
  uses: ["conj:q-gl-obstruction-calc"],
  tags: ["geometric-langlands", "proof-sketch"],
});
