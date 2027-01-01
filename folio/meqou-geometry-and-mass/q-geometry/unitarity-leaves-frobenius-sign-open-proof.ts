import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unitarity-leaves-frobenius-sign-open",
  title: "Proof that categorical unitarity leaves the Frobenius pairing sign unconstrained",
  of: "prop:unitarity-leaves-frobenius-sign-open",
  uses: ["prop:unitarity-leaves-frobenius-sign-open"],
});
