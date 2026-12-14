import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t-beta-markov-frobenius-collapse",
  title: "Proof of Minimum-Frobenius-norm collapse $T_\\beta = S \\cdot 1$ on $H_n(R, q)$",
  uses: ["prop:t-beta-markov-frobenius-collapse"],
});
