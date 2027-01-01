import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-reflection-single-norm",
  renamedFrom: ["prop:left-right-one-coupling"],
  title: "One cross-block permutation with rank-$2$ reflection invariance collapses a full $R^5$ bilinear form to one norm",
  lean: {
    ref: "qou:QOU.StandardModel.LeftRightOneCoupling.left_right_one_coupling",
    validation: "not_checked",
  },
  uses: ["prop:split-bundle-cross-symmetry-single-norm"],
  proofs: ["prf:split-bundle-reflection-single-norm"],
  cites: ["pati-salam1974", "senjanovic-mohapatra1975", "mohapatra-senjanovic1980", "bertolini-diluzio-malinsky2009"],
  tags: ["split-bundle", "levi-grading", "bilinear-form", "reflection", "ring-first"],
});
