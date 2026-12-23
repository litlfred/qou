import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-beta-over-e0-classical-vanishing",
  title: "Proof of $S(q) = \\mathfrak{Q}_\\beta(q)/E_0(q)$ vanishes at the classical point $q = 1$",
  uses: ["prop:q-beta-over-e0-classical-vanishing"],
});
