import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:swap-symmetric-quartic-flat-direction",
  title: "Exchange-symmetric degree-two forms and elimination of the quadratic term",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.swap_flat" },
  uses: ["prop:split-bundle-ladder-pair-operators"],
  tags: ["algebra", "quadratic-form", "commutative-ring", "flat-direction"],
});
