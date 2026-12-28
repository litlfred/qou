import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-exponential-unique",
  title: "Proof of uniqueness of the $q$-exponential grouplike",
  lean: { ref: "qou:QOU.QCalculus.QExponentialUnique.q_exponential_unique_every_item" },
  uses: ["prop:q-exponential-unique"],
});
