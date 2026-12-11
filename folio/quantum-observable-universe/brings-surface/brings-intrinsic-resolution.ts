import { remark } from "../../schema/builders";

/**
 * The branch points of the colour projection are resolved intrinsically: the
 * colour difference is a local coordinate. The algebraic core is in Lean
 * (intrinsic_resolution); the analytic steps are not.
 */
export default remark({
  label: "rem:brings-intrinsic-resolution",
  title: "Intrinsic resolution of the branch points of the colour projection",
  interprets: "prop:brings-smoothness-resolution",
  lean: { ref: "qou:QOU.BringsSurface.SmoothnessResolution.intrinsic_resolution", validation: "not_checked" },
  uses: ["prop:brings-smoothness-resolution", "prop:color-elliptic", "rem:color-bundles"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Updated (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md): the sentence \"it is not in Lean\" is replaced. The algebraic core is proved in `QOU/BringsSurface/BringSmoothnessResolution.lean`, sorry-free, over an integral domain of characteristic zero: `intrinsic_resolution` ($(r_1-r_2)^2((r_1-r_3)(r_2-r_3))^2 = -(z-z_c)Q(z,z_c)$, $Q(z_c,z_c) \\ne 0$, and the second factor non-zero at a collision over $z_c$), `branch_point_simple` (each branch point is a simple zero of $D$, Bézout certificate) and `no_triple_root` (Vieta conditions for a triple root give $90 = 0$). lean.ref added: `intrinsic_resolution`, which uses the other two. Not formalised: the implicit function theorem, the holomorphic local coordinate and the square-root expansion. The 2026-12-11 status note below (the old `bring_intrinsic_resolution` is a ring identity only) concerns a different, older declaration." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:brings-smoothness-resolution` (item 2 and its proof) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The Lean `bring_intrinsic_resolution` is only a ring identity and does not prove it.",
    },
  ],
  tags: ["brings-surface", "branch-point", "resolution", "color"],
});
