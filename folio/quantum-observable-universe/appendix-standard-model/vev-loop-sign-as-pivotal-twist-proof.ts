import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vev-loop-sign-as-pivotal-twist",
  of: "prop:vev-loop-sign-as-pivotal-twist",
  title: "Proof of twisting the pivotal element of the doublet by minus one gives the antisymmetric loop value with hypercharge invariance, flips every odd strand trace, and cannot separate the Higgs from the quark strand",
  lean: { ref: "qou:QOU.StandardModel.VevPivotalTwist.higgs_twist_eq_quark_cube_of_map" },
  uses: ["prop:vev-loop-sign-as-pivotal-twist"],
});
