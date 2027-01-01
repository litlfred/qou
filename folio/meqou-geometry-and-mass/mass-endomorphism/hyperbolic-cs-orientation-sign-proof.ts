import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-cs-orientation-sign",
  title: "Proof that orientation reversal negates the hyperbolic Chern--Simons invariant",
  of: "prop:hyperbolic-cs-orientation-sign",
  uses: ["prop:hyperbolic-cs-orientation-sign"],
});
