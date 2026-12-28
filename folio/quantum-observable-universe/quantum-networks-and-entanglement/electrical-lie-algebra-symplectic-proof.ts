import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-lie-algebra-symplectic",
  title: "Proof: the electrical Lie algebra is symplectic exactly when 2 is a unit",
  uses: ["thm:electrical-lie-algebra-symplectic"],
  lean: { ref: "qou:MathlibExt.Electrical.ElectricalLie.nonempty_equiv_symplectic_iff" },
});
