import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sector-independence",
  title: "Independence is decided on the strands",
  tags: ["sector", "transparency", "determinant", "pre-transcription"],
  proofs: ["prf:sector-independence"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.independent_sectors", validation: "leanok" },
  uses: ["def:strand-sector", "def:strand-degree", "prop:phase-or-force"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
