import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-loop-extension",
  title: "Proof: The vacuum extension of a loop value",
  uses: ["prop:vacuum-loop-extension"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean theorem `vacuum_loop_extension` states the seven items together. The identities are ring identities, checked in Lean (mostly by `linear_combination` from the defining relation; the basis comes from division with remainder by a monic quadratic, stated as existence and uniqueness of the coordinates); no step" },
  ],
});
