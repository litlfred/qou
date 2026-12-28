import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-lie-algebra-finite-type",
  title: "Proof: electrical Lie algebras of finite type have at most one dimension per positive root",
  uses: ["prop:electrical-lie-algebra-finite-type"],
  lean: { ref: "qou:MathlibExt.Electrical.finrank_electricalLieCartan_le_of_finite" },
});
