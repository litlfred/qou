import { proof } from "../../schema/builders";

export default proof({
  label: "prf:a4-singlet-higgs-degenerate-yukawa",
  of: "prop:a4-singlet-higgs-degenerate-yukawa",
  title: "Proof of a Higgs in a one-dimensional A₄ character gives a Yukawa form with one common mass",
  lean: { ref: "qou:QOU.StandardModel.A4SingletHiggsDegenerateYukawa.yukawa_singlet_cubes_equal" },
  uses: ["prop:a4-singlet-higgs-degenerate-yukawa"],
});
