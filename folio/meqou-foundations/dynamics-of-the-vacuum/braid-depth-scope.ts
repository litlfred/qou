import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-depth-scope",
  title: "What the depth of a braid says",
  interprets: "def:braid-depth",
  uses: ["def:braid-depth"],
  tags: ["braid", "pure-braid", "pre-transcription"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.RingAround.step_cube" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Goes with def:braid-depth; owner card tap 2026-12-29 19:28:47Z. The displayed identity is step_cube, for any three objects of a braided category. The commutator step of the paragraph on size is commutator_sub_one_mem_filtration in QOU.BraidsAndKnots.HeckeAugmentationFiltrationBorromean; the induction to every depth, and so the statement on precision, is by hand (Owner question 19:29:56Z: \"is it a \"computational observability\" like Noether axioms?\"). That deeper factors change the trace was checked with exact fractions at q = 1.11 and 1.001." },
  ],
});
