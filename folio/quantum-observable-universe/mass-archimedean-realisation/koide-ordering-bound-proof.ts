import { proof } from "../../schema/builders";

export default proof({
  label: "prf:koide-ordering-bound",
  of: "prop:koide-ordering-bound",
  title: "Proof of in an increasing positive triple satisfying Koide's balance, the largest entry exceeds three and a half times the middle one",
  lean: { ref: "qou:QOU.StandardModel.N18N26N5TraceExtensivityAndFGOrderingAttack.n5_koide_forces_tau_over_mu_gt_49_over_4" },
  uses: ["prop:koide-ordering-bound"],
});
