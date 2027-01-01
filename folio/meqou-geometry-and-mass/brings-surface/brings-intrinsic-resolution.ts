import { remark } from "../../schema/builders";

/**
 * The branch points of the colour projection are resolved intrinsically: the
 * colour difference is a local coordinate. Analytic argument, not in Lean.
 */
export default remark({
  label: "rem:brings-intrinsic-resolution",
  title: "Intrinsic resolution of the branch points of the colour projection",
  interprets: "prop:brings-smoothness-resolution",
  uses: ["prop:brings-smoothness-resolution", "prop:color-elliptic", "rem:color-bundles"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:brings-smoothness-resolution` (item 2 and its proof) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The Lean `bring_intrinsic_resolution` is only a ring identity and does not prove it.",
    },
    { kind: "note", date: "2026-12-14", body: "This argument is not in Lean; the Lean proves only the smoothness of S (moved from prose)." },
  ],
  tags: ["brings-surface", "branch-point", "resolution", "color"],
});
