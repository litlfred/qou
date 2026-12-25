import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tangent-torsor-lifting",
  lean: { ref: "qou:QOU.LiftingDescent.tower_torsor_lifting", validation: "leanok" },
  title: "Torsors lift through the brane tower",
  tags: ["lifting", "brane-tower", "torsor", "jet-bundle"],
  uses: ["def:recursive-brane-tower", "prop:jet-prolongation"],
  proofs: ["prf:tangent-torsor-lifting"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "New (bean qou-plof). It replaces the assumption of `prop:yekutieli-lifting` that the stacks of Hopf lifts of the brane tower are gerbes forming central extensions with an abelian band. The kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, so that assumption fails for nonabelian $G$. Lean: `MathlibExt/TangentGroupFunctorial.lean` (points, kernel, averages of tangent vectors), `QOU/Core/Cech/SplitExtension.lean` (first cohomology of a split extension, no commutativity assumed), `QOU/LiftingDescent/TangentTorsors.lean`, and `QOU/Transcendental/LiftingDescent/SmoothTangentTorsors.lean` for smooth functions. Torsors are treated through their Čech cocycles." },
  ],
});
