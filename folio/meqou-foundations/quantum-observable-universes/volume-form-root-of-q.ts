import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-form-root-of-q",
  title: "A volume form of degree $k$ gives a $k$-th root of $q$",
  proofs: ["prf:volume-form-root-of-q"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.volume_form_root",
    validation: "not_checked",
  },
  uses: ["thm:vacuum-ring-sqrt-q", "def:aether-parameter", "def:fundamental-object"],
  tags: ["vacuum-ring", "aether-ring", "braiding", "colour"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Owner tap 2026-12-29 17:41Z, \"PR with a paper page\". Lean: MathlibExt/StrandRootOfQ.lean. The unit value in item 1 is a hypothesis. For W it follows by hand from the Noetherian colour vacuum ring when q^2 - 1 is not a zero divisor; see docs/audits/2026-12-29-cube-root-of-q.md. Bean qou-cbrt.",
    },
  ],
});
