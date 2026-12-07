import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strangelet-crossing-energy",
  title: "Proof that the crossing energy of strange quark matter is purely antisymmetric",
  uses: ["prop:strangelet-crossing-energy", "prop:crossing-energy-decomposition"],
});
