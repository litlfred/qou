import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-ended-share-half",
  title: "The two-ended projector share is at most one half",
  lean: { ref: "qou:QOU.Nuclear.TwoEndedProjectorShare.two_ended_share_le_half" },
  uses: ["conj:bond-energy-counts-both-ends", "prop:projector-share-port-bound"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.TwoEndedProjectorShare: two_ended_budget, two_ended_budget_six, two_ended_projector_share, two_ended_share_le_half, two_ended_share_eq_half_iff. Bean qou-h1e0." },
  ],
});
