import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavour-colour-object-gates-blind",
  title: "Proof: no object-level gate separates the colour triple from the flavour triple",
  uses: ["prop:flavour-colour-object-gates-blind"],
});
