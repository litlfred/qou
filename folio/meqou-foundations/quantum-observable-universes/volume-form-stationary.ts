import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-form-stationary",
  title: "The volume form as a stationary action",
  proofs: ["prf:volume-form-stationary"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.volume_form_stationary", validation: "not_checked" },
  uses: ["def:fundamental-object"],
  tags: ["fundamental-strand", "volume-form", "action", "noether"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner tap 2026-12-29 18:18Z, \"Yes, open a PR: page + Lean\". Lean: MathlibExt/VolumeFormAction.lean, MathlibExt/VolumeFormActionChain.lean and the block file, no sorry. Item 7 derives the hypothesis of item 5 from the exact chain of MathlibExt/VolumeFormChain.lean. Bean qou-vact." },
  ],
});
