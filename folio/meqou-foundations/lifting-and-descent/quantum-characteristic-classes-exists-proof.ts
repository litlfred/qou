import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-characteristic-classes-exists",
  title: "Proof of existence for quantum characteristic classes",
  uses: ["prop:quantum-characteristic-classes-exists"],
  authorNotes: [
    { kind: "status", date: "2026-12-20", body: "Restated at the Čech level (owner card 2026-12-20): the proof now proves the Čech statement in full, matching `QOU.QuantumCharClasses.defect_is_band_cocycle` (band-valued defect, cocycle identity, coboundary iff lift). The gerbe reading is in `rem:quantum-characteristic-classes-gerbe`, cited. The two notes below describe the earlier gerbe-level wording." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The Lean declaration `QOU.QuantumCharClasses.defect_is_band_cocycle` checks the cocycle step on the Čech data of a fixed cover. The passage from gerbes to this Čech model and the lifting theorem are cited and not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The cocycle-level statement is proved in Lean as `CentralExtension.CechGerbe.CentralGerbeExtension.exists_lift_iff`, for gerbes modelled by their Čech cocycle data on a fixed cover." },
  ],
});
