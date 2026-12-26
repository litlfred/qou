import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binary-quadratic-copositivity",
  title: "A binary quadratic form with positive last coefficient is positive definite when its discriminant is negative, fails strict copositivity when the discriminant is not negative and the middle coefficient is negative, and is strictly copositive when the other two coefficients are positive",
  lean: { ref: "qou:QOU.StandardModel.F2F4F6TwoLoopUnificationAndPortalClosure.f4_f6_portal_copositivity_dichotomy" },
  uses: ["thm:higgs-plancherel-and-spectral-quartic"],
  tags: ["quadratic-forms", "copositivity", "scalar-potential"],
  proofs: ["prf:binary-quadratic-copositivity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers F2F4F6TwoLoopUnificationAndPortalClosure (only the statement cited; the module's other readings are not part of this block). Strictly ordered commutative ring. Sorry-free, no measured value." },
  ],
});
