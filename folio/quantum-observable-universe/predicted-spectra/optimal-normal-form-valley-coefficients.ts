import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:optimal-normal-form-valley-coefficients",
  title: "The nuclear normal form in the valley of stability has a prefix-closed support, with traced-volume coefficients",
  interprets: "thm:optimal-normal-form-valley",
  uses: [
    "thm:optimal-normal-form-valley",
    "prop:shell-closure-normal-form",
    "def:transfer-matrix-operator",
  ],
  tags: ["groebner-basis", "normal-form", "valley-of-stability", "markov-trace", "nuclear-structure"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Split off thm:optimal-normal-form-valley (owner card 2026-12-07, 'Draft all fixes as PRs'): these were the unproved parts of the old theorem statement." },
  ],
});
