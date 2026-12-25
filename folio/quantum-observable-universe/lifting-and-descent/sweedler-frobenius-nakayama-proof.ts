import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sweedler-frobenius-nakayama",
  title: "Proof: Sweedler's algebra is Frobenius, symmetric only up to its Nakayama automorphism",
  uses: ["prop:sweedler-frobenius-nakayama"],
});
