import { definition } from "../../schema/builders";

export default definition({
  label: "def:vertex-factor",
  defines: ["vertex-factor"],
  title: "The vertex factor: uniform weight over Gibbs weight on the legs of a vertex",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.legWeight" },
  tags: ["beta-decay", "gibbs"],
  uses: ["def:gibbs-weight"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"is [the Gibbs vertex-state conjecture](#conj:gibbs-vertex-state);\". Reversed: that conjecture now links back here." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Lean: `legWeight`, `pairWeight`, `charged_pair_extremal` in [`GibbsVertexState.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/GibbsVertexState.lean).\"" },
  ],
});
