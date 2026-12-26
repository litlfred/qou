import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binary-quadratic-copositivity",
  of: "prop:binary-quadratic-copositivity",
  title: "Proof of a binary quadratic form with positive last coefficient is positive definite when its discriminant is negative, fails strict copositivity when the discriminant is not negative and the middle coefficient is negative, and is strictly copositive when the other two coefficients are positive",
  lean: { ref: "qou:QOU.StandardModel.F2F4F6TwoLoopUnificationAndPortalClosure.f4_f6_portal_copositivity_dichotomy" },
  uses: ["prop:binary-quadratic-copositivity"],
});
