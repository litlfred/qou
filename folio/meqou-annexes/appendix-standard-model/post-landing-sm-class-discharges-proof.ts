import { proof } from "../../schema/builders";

export default proof({
  label: "prf:post-landing-sm-class-discharges",
  of: "thm:post-landing-sm-class-discharges",
  title:
    "Proof of the pre-fibre Standard Model hypothesis reductions and generic-parameter exclusions",
  uses: [
    "thm:post-landing-sm-class-discharges",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-empirics:ident:borromean-diquark-quadrupole-split",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.PostLandingSmClassDischarges.post_landing_sm_class_discharges_package",
    validation: "leanok",
  },
});
