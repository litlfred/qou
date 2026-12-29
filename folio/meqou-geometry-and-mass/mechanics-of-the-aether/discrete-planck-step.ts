import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:planck-time",
  label: "rem:discrete-planck-step",
  title: "The Planck step: a share of one Reeb circuit",
  tags: [
    "planck-time",
    "discrete-time",
    "big-bang",
    "reeb-flow",
    "information-theory",
    "dynamical-flow",
    "primordial-vortex",
    "finite-field",
    "p-adic",
    "algebraic-dynamics",
  ],
  uses: [
    "def:planck-time",
    "prop:reeb-operations-per-planck",
    "meqou-foundations:ex:q-reeb-flow",
    "meqou-foundations:def:categorical-time",
  ],
  cites: ["thooft2016"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Time clean-up (issue #21231, owner card 06:10Z, verbatim: All four, in order). Merges rem:planck-time-interpretation into this remark and moves it beside def:planck-time. One step is a share of a circuit, as prop:reeb-operations-per-planck proves; the earlier text also called one step a full circuit. The earlier text of both pages is in fsh-guts/retired-blocks/time-wording-2026-12-28." },
    {
      kind: "note",
      date: "2026-07-25",
      body:
        "**Atomicity claim now has a Lean carrier (primary conjecture, open).** " +
        "This remark's claim that a step has no parts " +
        "claim is formalized as the content-bearing §3b-tax primary conjecture class " +
        "`QOU.AlgebraicSubstrate.SubstrateClock.PlanckStepAtomicity` " +
        "(`lean/QOU/AlgebraicSubstrate/PlanckStepAtomicity.lean`, no instance — the ℕ-indexing of " +
        "`InformationTheoreticTime.stepCount` is a modeling chart, not a derivation). " +
        "Atomicity conditionally discharges substrate clock uniqueness (SCU) via " +
        "`substrateClockUniqueness_of_planckStepAtomicity`. Per §3a a remark cannot carry the claim; " +
        "promoting it to a dedicated conjecture block with this Lean as sibling is a recorded follow-up.",
      see: "docs/audits/2026-07-25-planck-step-atomicity-formalization.md",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([bundle initial conditions](#def:bundle-initial-conditions))" },
  ],
});
