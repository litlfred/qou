import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-clock",
  title: "Strands bound to a line share one clock",
  tags: ["twist", "time", "crossing", "line", "pre-transcription"],
  proofs: ["prf:one-clock"],
  lean: { ref: "qou:QOU.Foundations.OneClock.one_clock", validation: "leanok" },
  uses: ["def:categorical-time", "prop:categorical-time-calculus", "def:bound-to-a-line", "def:face-weight", "def:strand-force", "def:hecke-strand"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card, 2027-01-02, relayed by the swarm manager, on \"The one-clock theorem and the light definition are ready for the book. Where should the clock condition go?\": \"Further assumption (Recommended)\". Lean: QOU/Foundations/OneClock.lean, no sorry: one_clock, made of product_rule_iff (item 1), force_one_number (item 2, from force_one_clock), bound_clocks and bound_one_clock (item 3, in any commutative group). By hand: the paragraphs after the statement. Audit docs/audits/2027-01-02-clock-condition-and-light-drafts.md." },
  ],
});
