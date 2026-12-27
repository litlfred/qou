import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-frobenius-from-antipode",
  title: "Proof: the two forms of the Frobenius relation are exchanged by an involution",
  uses: ["lem:mirror-frobenius-from-antipode"],
});
