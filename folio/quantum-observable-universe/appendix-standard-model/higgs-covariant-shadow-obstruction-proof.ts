import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-covariant-shadow-obstruction",
  of: "prop:higgs-covariant-shadow-obstruction",
  title: "Proof of the corpus covariant derivative acts on the Higgs vacuum by a scalar, so it cannot be the chiral gauge word",
  lean: { ref: "qou:QOU.StandardModel.HiggsCovariantShadowObstruction.covD_on_vacuum" },
  uses: ["prop:higgs-covariant-shadow-obstruction"],
});
