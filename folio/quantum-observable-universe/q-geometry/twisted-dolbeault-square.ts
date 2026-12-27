import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-dolbeault-square",
  title: "The curvature term of a twisted Dolbeault operator on a surface",
  lean: { ref: "qou:MathlibExt.DolbeaultTwist.two_dolbeaultDirac_sq", validation: "leanok" },
  proofs: ["prf:twisted-dolbeault-square"],
  uses: ["prop:dolbeault-reading-square"],
  cites: ["huybrechts2005-complex-geometry", "lawson-michelsohn1989"],
  tags: ["lichnerowicz", "dolbeault", "spin-c", "kahler-identity", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-dbtw. Module lean/MathlibExt/DolbeaultTwist.lean, no sorry; axioms propext, Classical.choice, Quot.sound. Item 1: two_dolbeaultDirac_sq (two_dbarStar_dbar, two_dbar_dbarStar). Item 2: meanCurv_mul, meanCurv_canonical, two_dolbeaultDirac_sq_canonical. Item 3: spinc_terms, spin_terms. Item 4: dbarStar_adjoint, roughLap_adjoint, with metric_E and metric_EKbar for the two connections. Item 5: gaussCurv_halfPlane. The derivations are those of a commutative ring; that smooth functions on a chart are such a ring is the model, not a Lean statement." },
  ],
});
