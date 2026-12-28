import { proof } from "../../schema/builders";

export default proof({
  label: "prf:casimir-polynomial-n-strands",
  of: "prop:casimir-polynomial-n-strands",
  title: "Proof: The polynomial equation of the Casimir on n strands",
  uses: ["prop:casimir-polynomial-n-strands"],
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.casimir_polynomial_every_item" },
});
