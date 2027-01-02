import { definition } from "../../schema/builders";

export default definition({
  label: "def:bound-to-a-line",
  title: "Strands bound to a line",
  defines: ["bound-to-a-line"],
  tags: ["hecke", "crossing", "line", "charge", "pre-transcription"],
  lean: { ref: "qou:QOU.StandardModel.BoundToLine", validation: "leanok" },
  uses: ["def:coherent-strands", "def:hecke-strand", "def:strand-degree", "def:strand-force", "def:elementary-strand", "thm:volume-form-root-of-q"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "DRAFT, waits for the owner's card on the exact wording. Owner 2027-01-02, as relayed by the swarm manager: \"we have \\\"coherent\\\" strnads, maybe we also need \\\"bound to charge line L\\\" or something?\" and \"change SM axioms so V and W bound to L. where does that get us?\". Lean: QOU/StandardModel/BoundToLine.lean (BoundToLine; three_bound for the last paragraph, in units), no sorry." },
  ],
});
