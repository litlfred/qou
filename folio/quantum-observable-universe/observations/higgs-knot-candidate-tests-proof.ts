import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-knot-candidate-tests",
  of: "prop:higgs-knot-candidate-tests",
  title: "Proof that the two Higgs knot tests point in opposite directions",
  uses: ["prop:higgs-knot-candidate-tests"],
  lean: { ref: "qou:QOU.StandardModel.HiggsS5EquivarianceTest.fig8_monodromy_infinite" },
});
