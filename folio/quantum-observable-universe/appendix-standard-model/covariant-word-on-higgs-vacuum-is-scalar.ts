import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:covariant-word-on-higgs-vacuum-is-scalar",
  title: "On the Higgs vacuum the Jucys Murphy covariant word acts by a scalar, and on the quaternion shadow only the axial difference of the two gauge letters gives masses",
  lean: { ref: "qou:QOU.StandardModel.HiggsCovariantShadowObstruction.covD_on_vacuum" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["higgs", "covariant-derivative", "jucys-murphy", "custodial"],
  proofs: ["prf:covariant-word-on-higgs-vacuum-is-scalar"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers HiggsCovariantShadowObstruction. Any ring with a central q and q^{-1}; quaternions over a commutative ring for the shadow. Sorry-free, no measured value." },
  ],
});
