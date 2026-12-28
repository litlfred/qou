import { proof } from "../../schema/builders";

export default proof({
  label: "prf:a4-singlet-higgs-gives-degenerate-yukawa",
  of: "prop:a4-singlet-higgs-gives-degenerate-yukawa",
  title: "Proof of a Yukawa form whose Higgs sits in a one dimensional character of the tetrahedral group is diagonal with entries equal up to a cube root of unity",
  lean: { ref: "qou:QOU.StandardModel.A4SingletHiggsDegenerateYukawa.yukawa_singlet_cubes_equal" },
  uses: ["prop:a4-singlet-higgs-gives-degenerate-yukawa"],
});
