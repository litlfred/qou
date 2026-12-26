import { proof } from "../../schema/builders";

export default proof({
  label: "prf:division-free-cayley-so3",
  of: "prop:division-free-cayley-so3",
  title: "Proof of the Cayley transform of a real skew three-by-three matrix, cleared of denominators, is an orthogonal matrix of determinant one times its scale",
  lean: { ref: "qou:QOU.StandardModel.F9F10SkewCayleyCKMAndBringA4PMNSAttack.f9_real_3x3_cayley_orthogonality_and_det_one" },
  uses: ["prop:division-free-cayley-so3"],
});
