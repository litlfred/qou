import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-parameter-formal-group",
  title: "The deviation from the classical point is a coordinate of the multiplicative formal group",
  lean: { ref: "qou:QOU.PhotonDiscussionChecks.hbar_mul" },
  uses: ["def:aether-parameter"],
  tags: ["deformation", "formal-group", "classical-limit"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "Owner card 2026-12-03 (\"All three\", proposal docs/proposals/2026-12-03-exposition-rework-formal-groups-pilot-wave.md, move 1). Lean: `QOU.PhotonDiscussionChecks.hbar_mul` (sorry-free, lean-direct exit 0). The link to Witt vectors through Cartier duality is standard and needs a library reference before it is stated as more than a pointer.",
    },
  ],
});
