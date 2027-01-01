import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-conjugation-unit-circle",
  title: "Proof that the mirror is complex conjugation on the unit circle",
  uses: ["prop:mirror-conjugation-unit-circle"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: (Lean `eval₂_invert`) … (Lean `map_eval₂`) … (Lean `eval_invert_unit_circle`) … (Lean `mirror_same_modulus`)" },
  ],
  lean: { ref: "qou:QOU.Observations.MirrorConjugation.mirror_conjugation_every_item" },
});
