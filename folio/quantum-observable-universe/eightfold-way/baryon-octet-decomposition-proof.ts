import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-octet-decomposition",
  lean: { ref: "qou:QOU.Eightfold.OctetWeightDegeneracy.octet_degeneracy_only_at_origin" },
  title: "Proof of the baryon octet decomposition and its weight degeneracy",
  uses: ["prop:baryon-octet-decomposition", "prop:schur-weyl-eightfold"],
});
