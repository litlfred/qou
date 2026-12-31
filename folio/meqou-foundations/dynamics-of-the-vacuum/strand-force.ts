import { definition } from "../../schema/builders";

export default definition({
  label: "def:strand-force",
  title: "Phase operator, carrier and force of a strand",
  defines: ["strand-force", "phase-operator", "force-carrier"],
  tags: ["braided-monoidal", "force", "phase", "pre-transcription"],
  cites: ["mueger2012-modular-categories"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.force", validation: "leanok" },
  uses: ["def:rigid-monoidal-category", "meqou-annexes:rem:glossary-braided-monoidal-category", "def:snake-identity", "def:categorical-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (messages in the project thread, 03:46 to 03:57 ET): \"so we need to define phase operator and such formally\", \"can we have one unified definition (none, electric, weak, strong, ...) with potential k > 3\", \"how do we define the notion of a sector\", \"formalize and write up\", \"generalize Furey definition categorically in Vol 1\". Pre-transcription: no functor, basis, simple object or quantum group is used. Epic qou-x2v3." },
  ],
});
