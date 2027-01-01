import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:optimal-normal-form-valley-coefficients",
  title: "The nuclear normal form in the valley of stability has a prefix-closed support, with traced-volume coefficients",
  interprets: "thm:optimal-normal-form-valley",
  uses: [
    "thm:optimal-normal-form-valley",
    "meqou-standard-model:prop:shell-closure-normal-form",
    "meqou-standard-model:def:transfer-matrix-operator",
  ],
  tags: ["groebner-basis", "normal-form", "valley-of-stability", "markov-trace", "nuclear-structure"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Open conjecture, tracked by bean qou-5q6x (prove, cite as proved elsewhere, refute, or retire with the owner's consent).",
    },
  ],
});
