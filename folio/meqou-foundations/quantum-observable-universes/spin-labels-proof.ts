import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-labels",
  title: "Proof of Spin labels and the fundamental object",
  uses: ["prop:spin-labels", "prop:su2-clebsch-gordan"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The classification is proved in `UqSl2Mod.spin_labels` (`exists_iso_of_isSimple`, `isSimple_V`); the proof text now gives the argument." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean theorem `spin_labels` checks the dimension bookkeeping:»" },
  ],
});
