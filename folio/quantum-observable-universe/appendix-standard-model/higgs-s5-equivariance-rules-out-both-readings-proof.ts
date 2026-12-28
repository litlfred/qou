import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-s5-equivariance-rules-out-both-readings",
  of: "prop:higgs-s5-equivariance-rules-out-both-readings",
  title: "Proof of the symmetric group on five letters has no element of order eight and the figure eight monodromy has infinite order, so neither Higgs monodromy maps injectively into Bring's symmetry",
  lean: { ref: "qou:QOU.StandardModel.HiggsS5EquivarianceTest.fig8_monodromy_infinite" },
  uses: ["prop:higgs-s5-equivariance-rules-out-both-readings"],
});
