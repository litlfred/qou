import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fl-lie-derivative-formula",
  title: "Theorem 6.1 (Lie derivative along an infinitesimal action)",
  proofs: ["prf:fl-lie-derivative-formula"],
  lean: { ref: "fothleitner2003:FothLeitner2003.QuatrissonAction.theorem_6_1_smooth", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in full for a differentiable action of a real Lie group, so provedIn is removed. lean.ref points at theorem_6_1_smooth (lean/FothLeitner2003/QuatrissonActionSmooth.lean): H a finite- or infinite-dimensional (Banach) Hausdorff Lie group without boundary, of class C^3 at least; P any manifold; the action differentiable, on the left or on the right (Side). It gives the one-parameter subgroup with velocity X (exists_oneParameterSubgroup, OneParameterSubgroup.lean), shows that its orbits are the integral curves of gamma(X), and proves both formulas for the derivative at t = 0 along this flow. A curve in the exterior algebra of a tangent space is differentiated by testing it on linear functionals. The intrinsic derivative is a hypothesis IsIntrinsicDeriv; exists_isIntrinsicDeriv gives it when H is finite-dimensional and mu is differentiable at e in this sense. The earlier lean.ref, theorem_6_1_bracket, took the chain rules of the tangent maps as input; pushforwards now proves them. Axioms: propext, Classical.choice, Quot.sound." },
  ],
  uses: ["fl-intrinsic-derivative-setup", "def:fl-mult-act"],
  cites: ["fothleitner2003", "luweinstein1990"],
});
