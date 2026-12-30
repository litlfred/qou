import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brings-smoothness-resolution",
  title: "Smoothness of Bring's surface",
  tags: ["brings-surface", "smooth", "resolution", "branch-point", "color"],
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringSmoothRing.bring_smooth_every_item",
    validation: "not_checked",
  },
  uses: [
    "rem:color-bundles",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.BringSmoothRing.bring_smooth_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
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
