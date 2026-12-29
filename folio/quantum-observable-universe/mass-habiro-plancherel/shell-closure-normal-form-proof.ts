import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-closure-normal-form",
  title: "Proof of Shell closure as symmetric Poincaré distribution in the Hecke normal form",
  uses: [
    "prop:shell-closure-normal-form",
    "prop:hecke-normal-word-basis",
    "def:hecke-normal-form",
    "prop:nuclear-groebner-reduction",
    "thm:groebner-shirshov-energy",
    "thm:optimal-normal-form-valley",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"is treated separately\": \" in the [optimal normal form](#thm:optimal-normal-form-valley)\" (later section). Reversed: that theorem now links back to prop:shell-closure-normal-form." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): We formally prove this in Lean." },
  ],
});
