import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-lie-stabilizer-of-zero",
  title: "Proof: the stabilizer of the zero matrix in the electrical Lie algebra",
  uses: ["prop:electrical-lie-stabilizer-of-zero", "prop:electrical-lie-response-derivations", "thm:electrical-lie-algebra-symplectic"],
  lean: { ref: "qou:MathlibExt.Electrical.lieSpan_eq_stabilizer" },
});
