import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to a later chapter; original wording: \"the identity is proved in [the Faddeev–Kashaev pentagon in the quantum plane](#prop:faddeev-kashaev-pentagon-quantum-plane).\" The target proposition links back to this definition, and the next sentence cites Kirillov." },
  ],
  label: "def:quantum-bloch-group",
  defines: ["quantum-bloch-group"],
  title: "Quantum Bloch group and the pentagon identity",
  cites: ["baseilhac-benedetti2007", "arxiv-2304.12545v1", "neumann2004", "kirillov1995", "kashaev1996-heisenberg-double"],
  uses: ["def:habiro-ring", "def:quantum-dilogarithm-disambiguation"],
  lean: { ref: "qou:QOU.QuantumBlochGroup" },
});
