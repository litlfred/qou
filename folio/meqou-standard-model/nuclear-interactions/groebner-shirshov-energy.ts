import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:groebner-shirshov-energy",
  title:
    "Energy as a Gröbner--Shirshov invariant of the nuclear braid",
  tags: [
    "groebner-shirshov",
    "hecke-algebra",
    "energy",
    "braid-word",
    "normal-form",
    "division-algorithm",
    "topological-invariant",
  ],
  lean: { ref: "qou:QOU.MassTheory.Archimedean.groebner_shirshov_energy_statement",
    validation: "validated",
  },
  uses: [
    "unital-groebner-bases:thm:ugb-main",
    "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
    "meqou-geometry-and-mass:def:habiro-ring",
    "def:archimedean-realization-functor",
  ],
  cites: ["bergman1978"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Item 2 no longer takes confluence as a hypothesis: the Lean bundle uses `heckeCompleted_normalForm_unique` and `normal_form_exists` for every number of generators and real q > 0, q ≠ 1 (`energyPathChange_completePath`, `exists_completePath`). Supersedes the Part 2 remark of the 2026-12-07 caveat. Bean qou-n2un." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Lean statement pending\" for the cited composition-diamond theorem." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Merge with main (2026-12-11): statement items 1-2 and the Lean bundle groebner_shirshov_energy_statement are main's (owner card 2026-12-07: item 1 for terms isolated in xi, with the merge counterexample; item 2 given a common endpoint, confluence cited). From the drain branch: the aether-value and 11-letter-model observations moved to rem:groebner-shirshov-energy-scope (standing rule 3), and the narrative proof explains each item.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "Updated 2026-12-07 (owner card, Lean-backing pass): the ref `groebner_shirshov_energy_statement` proves Part 1 for isolated terms, Part 2 with confluence as a hypothesis (cited, bergman1978), Parts 3 and 4, and the short-model β-decay difference; `lengthPreserving_step_can_change_energy_on_merge` proves the merge counterexample that narrowed Part 1.",
    },
    {
      kind: "caveat",
      date: "2026-11-21",
      body: "The Lean sibling carried `beta_decay_energy_negative` with the statement `∃ (𝒮_par E_dau : ℝ), E_dau < 𝒮_par`, proved by `⟨1, 0, one_pos⟩`: the reals were tied to no parent or daughter and every hypothesis was unused, so it asserted nothing. Its docstring claim \"computationally verified for all A ≤ 6\" has no located producer. Replaced by `beta_decay_energy_sub_shortModel` (E(p) − E(n) = −|h|, every real h) and `beta_decay_energy_negative_shortModel` (daughter lower for q > 1), both sorry-free and scoped to the short typed-crossing model. PR #8682 measured the nucleon-only sign as opposite in the 11-letter model (+0.06389 at the proton q₀) and zero on V³, so no model-free statement is supported (scope (a)). Beans `qou-n2un`, `qou-99qc`.",
    },
  ],
});
