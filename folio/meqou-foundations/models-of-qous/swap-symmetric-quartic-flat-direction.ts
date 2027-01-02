import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:swap-symmetric-quartic-flat-direction",
  renamedFrom: ["prop:swap-pair-flat-direction"],
  title: "Exchange-symmetric degree-two forms and elimination of the quadratic term",
  lean: { ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.swap_flat", validation: "not_checked" },
  uses: ["prop:split-bundle-ladder-pair-operators"],
  tags: ["algebra", "quadratic-form", "commutative-ring", "flat-direction"],
  cites: ["hall-harigaya2018"],
});
