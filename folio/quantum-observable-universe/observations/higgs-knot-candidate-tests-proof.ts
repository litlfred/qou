import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-knot-candidate-tests",
  of: "prop:higgs-knot-candidate-tests",
  title: "Proof of the Higgs knot word tests",
  uses: ["prop:higgs-knot-candidate-tests"],
  lean: { ref: "qou:QOU.StandardModel.HiggsS5EquivarianceTest.fig8_monodromy_infinite" },
});
