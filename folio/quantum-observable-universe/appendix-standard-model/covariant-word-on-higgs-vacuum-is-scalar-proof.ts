import { proof } from "../../schema/builders";

export default proof({
  label: "prf:covariant-word-on-higgs-vacuum-is-scalar",
  of: "prop:covariant-word-on-higgs-vacuum-is-scalar",
  title: "Proof of on the Higgs vacuum the Jucys Murphy covariant word acts by a scalar, and on the quaternion shadow only the axial difference of the two gauge letters gives masses",
  lean: { ref: "qou:QOU.StandardModel.HiggsCovariantShadowObstruction.jmShadow_on_vacuum" },
  uses: ["prop:covariant-word-on-higgs-vacuum-is-scalar"],
});
