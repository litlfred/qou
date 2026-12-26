import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-braid-statistics",
  of: "prop:nucleon-braid-statistics",
  title: "Proof of in the spin-isospin doublet block, only opposite braiding with a fixed state and equal braiding with a sign-changing state have solutions",
  lean: { ref: "qou:QOU.StandardModel.NucleonBraidStatistics.mirror_sign_eq_zero" },
  uses: ["prop:nucleon-braid-statistics"],
});
