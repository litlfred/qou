import { proof } from "../../schema/builders";

export default proof({
  of: "prop:koszul-dirac",
  label: "prf:koszul-dirac",
  title: "Proof that the Dirac operator of the Koszul pair counts strands",
  lean: { ref: "qou:MathlibExt.KoszulPair.koszul_dirac", validation: "leanok" },
  uses: ["prop:koszul-dirac", "def:koszul-pair"],
});
