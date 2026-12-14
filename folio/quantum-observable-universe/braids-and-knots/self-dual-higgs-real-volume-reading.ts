import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:self-dual-higgs-real-volume",
  label: "rem:self-dual-higgs-real-volume-reading",
  title: "Reading: the self-dual Higgs knot has no decay face",
  uses: ["prop:self-dual-higgs-real-volume"],
  tags: ["figure-eight", "higgs", "complex-volume", "q-beta"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Moved from the statement of prop:self-dual-higgs-real-volume on the owner's card of 2026-12-07 (\"Fix the derivation, then prove\"): the decay-face and saddle sentences are a reading, not part of the proved result.",
    },
  ],
});
