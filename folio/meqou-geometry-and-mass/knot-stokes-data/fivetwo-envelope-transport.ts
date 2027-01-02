import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-envelope-transport",
  renamedFrom: ["meqou-annexes:prop:fivetwo-envelope-transport"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoDeformedSaddle.envelope_every_item",
    validation: "not_checked",
  },
  title:
    "The $5_2$ envelope transports to $S(\\pi) - S(0) = \\pi^2$, tolerating the one point where the root labelling fails",
  tags: [
    "five-two",
    "envelope",
    "monodromy",
    "symmetric-function",
    "deformed-saddle",
    "non-vacuity",
  ],
  uses: ["prop:fivetwo-saddle-sum-rule"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FiveTwoDeformedSaddle.envelope_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    {
      kind: "status",
      date: "2026-08-19",
      body:
        "**Proved sorry-free** — Lean " +
        "`QOU.QBeta.FiveTwoDeformedSaddle.envelopeS_total` " +
        "(`FiveTwoTransport.lean`), via `envelope_integrate`, together with " +
        "`envelopeS_total_nonvacuous`. The arc machinery (`arcX`, " +
        "`hasDerivAt_arcX`, `arcX_arg`, the branch-cut avoidance lemmas) is " +
        "proved in the same file.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body:
        "**Updated 2026-12-07.** The 2026-08-19 caveat said the derivative " +
        "$dS/d\\varphi = 2\\varphi$ was a hypothesis supported only " +
        "numerically and the root-paths were parameters. Both are now " +
        "discharged for the concrete labelling in " +
        "`FiveTwoEnvelopeInstance.lean`: " +
        "`hasDerivAt_envelopeS_concrete_of_ne` (derivative off the collision), " +
        "`continuousOn_envelopeS_concrete` (continuity on $[0,\\pi]$), and " +
        "`envelopeS_total_concrete_final` (the unconditional total). The block " +
        "keeps the conditional statement; its Scope section points to the " +
        "concrete result.",
    },
    {
      kind: "note",
      date: "2026-08-19",
      body:
        "The non-vacuity theorem is worth noticing as authoring practice. A " +
        "conditional whose hypotheses are unsatisfiable proves nothing, and " +
        "`envelopeS_total_nonvacuous` rules that reading out explicitly by " +
        "exhibiting $S(\\varphi) = \\varphi^2$. The example is deliberately " +
        "trivial — it exists to establish non-emptiness, not to supply " +
        "evidence — and the file says so. This is the honest counterpart to " +
        "the anti-vacuity discipline in AGENTS.md §Strict Lean Discipline.",
    },
    {
      kind: "note",
      date: "2026-08-19",
      body:
        "The reusable structural point, stated in the block body: a " +
        "**symmetric** function of a family of roots is insensitive to the " +
        "monodromy that permutes them, so an obstruction to labelling the " +
        "branches is not an obstruction to the symmetric total. That is why " +
        "one exceptional point suffices here, and it is not specific to " +
        "$5_2$.",
    },
  ],
});
