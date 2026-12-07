import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordering-jet-compatibility",
  title: "Proof of the admissible ordering extends through the jet tower",
  uses: ["prop:ordering-jet-compatibility", "prop:jet-prolongation"],
});
