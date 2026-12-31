import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:left-right-one-coupling",
  title: "One symmetry between a colour and an isospin strand leaves one coupling in the left--right stage",
  lean: { ref: "qou:QOU.StandardModel.LeftRightOneCoupling.left_right_one_coupling", validation: "not_checked" },
  uses: ["meqou-foundations:prop:split-bundle-reflection-single-norm", "prop:one-more-strand-symmetry"],
  cites: ["pati-salam1974", "senjanovic-mohapatra1975", "mohapatra-senjanovic1980", "bertolini-diluzio-malinsky2009"],
  tags: ["electroweak", "weinberg-angle", "unification", "left-right"],
});
