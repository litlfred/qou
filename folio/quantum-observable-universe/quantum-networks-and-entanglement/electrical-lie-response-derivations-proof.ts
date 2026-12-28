import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-lie-response-derivations",
  title: "Proof: the electrical Lie algebra acts by derivations on symmetric matrices",
  uses: ["prop:electrical-lie-response-derivations", "thm:electrical-lie-algebra-symplectic"],
  lean: { ref: "qou:MathlibExt.Electrical.proposition_4_9" },
});
