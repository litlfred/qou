import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brings-smoothness-resolution",
  title: "Smoothness of Bring's surface",
  tags: ["brings-surface", "smooth", "resolution", "branch-point", "color"],
  lean: { ref: "qou:QOU.BringsSurface.bring_transverse_in_P4",
    validation: "not_checked",
  },
  uses: [
    "rem:color-bundles",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Supporting module (owner ruling 2026-12-11, \"Formalise now\"; not the lean.ref): `QOU/BringsSurface/BringSmoothnessResolution.lean`, namespace `QOU.BringsSurface.SmoothnessResolution`, sorry-free. It repeats the smoothness proof of the lean.ref (`bring_transverse_in_P4`, the same Vandermonde and two-value argument) and proves additionally the algebraic core of `rem:brings-intrinsic-resolution`, which is not part of this statement: for the three colour values $r_1,r_2,r_3$ over $z$ and a branch point $z_c$, `intrinsic_resolution` gives the exact identity $(r_1-r_2)^2\,W = -(z-z_c)\,Q(z,z_c)$ with $W = ((r_1-r_3)(r_2-r_3))^2$, $Q(z_c,z_c) = D'(z_c) \neq 0$ (Bézout certificate, `branch_point_simple`), and $W \neq 0$ at the branch point (`no_triple_root`), so $z - z_c$ is a unit times $\delta^2$. Its bundle `brings_smoothness_resolution` (smoothness and this identity) is therefore stronger than the statement; the remark still says the resolution is not in Lean (2026-12-11 merge review: offered to the owner).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rule 3): the statement keeps smoothness, which the Lean proves (`bring_transverse_in_P4`: on the cone $p_1 = p_2 = p_3 = 0$ every non-zero point has a non-vanishing $3\\times3$ Jacobian minor). Item 2, the intrinsic resolution of the branch points, is analytic and not in Lean; it moves with its proof to `rem:brings-intrinsic-resolution`. lean.ref moves from the bundle `brings_smoothness_resolution` (whose item 2 was a ring identity and which added a $C_5$ conjunct) to `bring_transverse_in_P4`.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-23-free-prop-field-triviality-probe.lean` records that bare `Prop`-valued fields on `BringSurfaceSmoothness` were trivially inhabited by `⟨True, True, True⟩`.",
      see: "docs/audits/2026-08-23-free-prop-field-triviality-probe.lean",
    },
  ],
});
