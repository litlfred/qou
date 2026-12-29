import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordered-word-trace-factorisation",
  title: "The Markov trace of an ordered word factorises over the generators",
  lean: { ref: "qou:QOU.Archimedean.generator_volume_decomposition_ordered" },
  uses: ["thm:markov-trace-ring-level"],
  tags: ["hecke-algebra", "markov-trace", "transfer-matrix", "factorization", "ring-first"],
  proofs: ["prf:ordered-word-trace-factorisation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from steps 1 and 2 of `prf:generator-volume-decomposition`, so that Volume II applies it to the nuclear word in one line (owner plan DR-3662, issue #21446, step 5; owner card \"All five\", 2026-12-29). Lean, sorry-free, in the Volume II sibling `nuclear-interactions/generator-volume-decomposition.lean` (namespace `QOU.Archimedean`): `hecke_transfer_step` (item 1), `orderedWord_mem_adjoin` and `generator_volume_decomposition_ordered` (item 2), `generator_volume_decomposition_log` (item 3), `non_ordered_sigma010_trace` (item 4), `total_crossing_steps_eq_choose_two` (item 5). No Lean change.",
    },
  ],
});
