import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-form-stationary",
  title: "The volume form as a stationary action",
  proofs: ["prf:volume-form-stationary"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.volume_form_stationary", validation: "not_checked" },
  uses: ["def:fundamental-object"],
  tags: ["fundamental-strand", "volume-form", "action", "noether"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner tap 2026-12-29 18:18Z, \"Yes, open a PR: page + Lean\". Lean: MathlibExt/VolumeFormAction.lean and the block file, no sorry. Item 5 assumes the lowest-degree part of exactness; that N2 gives it over a field is proved by hand in the proof. Bean qou-vact." },
  ],
});
