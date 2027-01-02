import { proof } from "../../schema/builders";

export default proof({
  label: "prf:total-hook-length-near-the-staircase",
  of: "prop:total-hook-length-near-the-staircase",
  title: "Proof: The total hook length near the staircase",
  uses: ["prop:total-hook-length-near-the-staircase"],
  lean: { ref: "qou:QOU.BraidKnot.HookSum.two_mul_sum_hookZ_sub_hminClosed_ge" },
});
