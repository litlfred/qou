import { proof } from "../../schema/builders";

export default proof({
  label: "prf:molien-weight-probability",
  title: "Proof that the Molien weight is a probability measure",
  uses: ["prop:molien-weight-probability"],
});
