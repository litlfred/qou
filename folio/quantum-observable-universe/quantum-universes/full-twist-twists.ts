import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:full-twist-twists",
  title: "The full twist on three strands acts by twists",
  tags: ["braid", "twist", "full-twist", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0FullTwist.full_twist_every_item",
    validation: "not_checked",
  },
  uses: ["thm:markov-moves-trace-identities", "rem:markov-curl-twist"],
  proofs: ["prf:full-twist-twists"],
  cites: ["turaev1994", "bakalovkirillov2001", "egno2015"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PreTranscription.T0FullTwist.full_twist_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10 (tetraplectic-note salvage, full-twist lemma). Lean: `cyclic_braid_cube` (hexagons and Mathlib's `yang_baxter`), `full_twist_eq_twists` (balancing axiom twice), `full_twist_on_hom` (naturality of θ). Mathlib has no twist; it is a hypothesis structure `Twist`." },
  ],
});
