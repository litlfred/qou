import { definition } from "../../schema/builders";

export default definition({
  label: "def:strand-sector",
  title: "Sector of a strand, independent sectors",
  defines: ["strand-sector", "independent-sectors"],
  tags: ["sector", "tensor-subcategory", "transparency", "pre-transcription"],
  cites: ["doplicher-haag-roberts1971"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.InSector", validation: "leanok" },
  uses: ["def:strand-force", "def:strand-degree", "meqou-annexes:rem:glossary-braided-monoidal-category", "def:rigid-monoidal-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
