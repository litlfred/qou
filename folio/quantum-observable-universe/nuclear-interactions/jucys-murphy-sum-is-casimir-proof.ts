import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jucys-murphy-sum-is-casimir",
  of: "prop:jucys-murphy-sum-is-casimir",
  title: "Proof: The sum of the Jucys–Murphy elements is the isospin Casimir",
  uses: ["prop:jucys-murphy-sum-is-casimir"],
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.jm_casimir_every_n" },
});
