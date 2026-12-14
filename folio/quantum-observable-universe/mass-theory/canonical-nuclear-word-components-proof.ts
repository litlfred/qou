import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-nuclear-word-components",
  title: "Proof that every branch closure of the canonical nuclear word has $A+1$ components",
  uses: ["prop:canonical-nuclear-word-components", "def:canonical-braid-interface-composition"],
});
