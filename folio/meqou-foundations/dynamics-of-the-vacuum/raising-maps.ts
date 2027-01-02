import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:raising-maps",
  title: "Raising maps exchange by the crossing scalar",
  tags: ["exterior-power", "ladder", "charge", "pre-transcription"],
  proofs: ["prf:raising-maps"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.ladder", validation: "leanok" },
  uses: ["def:exterior-states", "prop:strand-degree-properties", "def:rigid-monoidal-category", "def:strand-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
