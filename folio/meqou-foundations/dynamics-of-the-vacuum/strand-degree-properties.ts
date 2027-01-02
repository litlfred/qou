import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-degree-properties",
  title: "The degree, the determinant and the charge",
  tags: ["exterior-power", "degree", "charge", "pre-transcription"],
  proofs: ["prf:strand-degree-properties"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.degree_and_determinant", validation: "leanok" },
  uses: ["def:strand-degree", "def:strand-force"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
