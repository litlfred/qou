import { remark } from "../../schema/builders";

/**
 * Why the selection rule (S) of the typed spectral sunset holds: isometry
 * invariance of the triple integral and Schur's lemma. Not formalised.
 */
export default remark({
  label: "rem:bring-sunset-selection-schur",
  title: "Proof of the sunset selection rule",
  interprets: "prop:bring-spectral-sunset-selection",
  uses: ["prop:bring-spectral-sunset-selection", "prop:bring-reflection-parity"],
  cites: ["serre1977"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of the proof of `prop:bring-spectral-sunset-selection` by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The argument is standard but not in Lean; bean `qou-kmno` tracks formalising it (an invariant trilinear form on an isotypic triple with no invariants vanishes).",
    },
    { kind: "note", date: "2026-12-14", body: "Neither step is formalised in Lean (moved from prose)." },
  ],
  tags: ["brings-surface", "representation-theory", "schur", "selection-rule"],
});
