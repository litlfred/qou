import { definition } from "../../schema/builders";

export default definition({
  label: "def:gibbs-weight",
  defines: ["gibbs-weight"],
  title: "The Gibbs weight of a doublet state",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.gibbsUp" },
  tags: ["beta-decay", "gibbs"],
  uses: [],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Lean: `gibbsUp`, `gibbsDown` in [`GibbsVertexState.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/GibbsVertexState.lean).\"" },
  ],
});
