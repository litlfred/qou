import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-cluster-activation-gate",
  title: "Proof of the alpha-cluster activation gate",
  uses: ["prop:alpha-cluster-activation-gate", "meqou-foundations:prop:milnor-triple-number"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"are cited; its Lean statement is pending.\"" },
    { kind: "status", date: "2026-12-23", body: "Issue #18332: the two facts are proved in prop:milnor-triple-number." },
  ],
});
