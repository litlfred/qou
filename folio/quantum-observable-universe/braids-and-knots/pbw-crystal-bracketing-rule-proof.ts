import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pbw-crystal-bracketing-rule",
  title: "Proof: The bracketing rule for $\\tilde f_i$ on PBW monomials of a simply braided word",
  uses: ["thm:pbw-crystal-bracketing-rule"],
  lean: { ref: "qou:QuantumWeight.PBWCrystal.Bracketing.theorem_4_5" },
});
