import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symmetric-antisymmetric-weight-gap",
  of: "prop:symmetric-antisymmetric-weight-gap",
  title: "Proof: The weights of the symmetric and the antisymmetric block at every rank",
  uses: ["prop:symmetric-antisymmetric-weight-gap"],
  lean: { ref: "qou:QOU.QBeta.QuantumTraceFamilyCoth.qtrace_family_closed_form" },
});
