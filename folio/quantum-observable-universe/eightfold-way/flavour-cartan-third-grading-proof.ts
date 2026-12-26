import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavour-cartan-third-grading",
  of: "prop:flavour-cartan-third-grading",
  title: "Proof that baryon number and isospin do not fix strangeness and charm",
  uses: ["prop:flavour-cartan-third-grading"],
  lean: { ref: "qou:QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover.flavour_cartan_gmn_linearity_and_conjugation" },
});
