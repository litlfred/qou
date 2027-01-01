import { definition } from "../../schema/builders";

export default definition({
  label: "def:universal-frame",
  title: "Universal frame",
  lean: { ref: "qou:MathlibExt.UniversalFrame.Universal",
    validation: "leanok",
  },
  uses: ["def:rigid-monoidal-category"],
  cites: ["lyubashenko1995", "majid1995"],
  foreshadows: ["prop:strands-determine-aether", "prop:oq-su2-universal-frame"],
  tags: ["frame", "coend", "universal-property", "braided"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "The universal property of the coend ∫^X X ⊗ X^∨, stated without duals and without linearity. Lean: MathlibExt/UniversalFrame.lean (Frame, see, Universal)." },
  ],
});
