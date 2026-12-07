import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yekutieli-lifting",
  title: "Proof of categorical lifting condition in the brane tower",
  uses: ["prop:yekutieli-lifting", "prop:jet-prolongation", "def:yekutieli-lifting-condition", "def:quantum-characteristic-classes"],
});
