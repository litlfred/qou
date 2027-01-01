import { definition } from "../../schema/builders";

export default definition({
  label: "def:strand-degree",
  title: "Exterior powers, degree and type of a strand",
  defines: ["strand-degree", "strand-determinant", "force-type"],
  tags: ["exterior-power", "degree", "determinant", "pre-transcription"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.HasDegree", validation: "leanok" },
  uses: ["def:strand-force", "def:rigid-monoidal-category", "meqou-annexes:rem:glossary-braided-monoidal-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
