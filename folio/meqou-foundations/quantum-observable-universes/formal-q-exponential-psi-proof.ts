import { proof } from "../../schema/builders";

export default proof({
  label: "prf:formal-q-exponential-psi",
  lean: { ref: "qou:QCalculus.QExponential.formal_q_exponential_psi" },
  title: "Proof: the formal $q$-exponential $\\Psi_q$",
  uses: ["prop:formal-q-exponential-psi"],
});
