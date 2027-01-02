import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-torus-case",
  of: "prop:q-gl-torus-case",
  title: "Proof of the $q$-Langlands statement for a torus",
  uses: ["thm:q-gl-betti-torus", "prop:dq-module-support"],
  tags: ["geometric-langlands", "quantum-torus"],
});
