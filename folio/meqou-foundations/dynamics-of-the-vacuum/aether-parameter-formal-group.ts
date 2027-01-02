import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-parameter-formal-group",
  title: "The deviation from the classical point is a coordinate of the multiplicative formal group",
  lean: { ref: "qou:QCalculus.MultiplicativeFormalGroupLogarithm.aether_parameter_formal_group_every_item" },
  uses: ["def:aether-parameter"],
  tags: ["deformation", "formal-group", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QCalculus.MultiplicativeFormalGroupLogarithm.aether_parameter_formal_group_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "status", date: "2026-12-17", body: "Owner 2026-12-17 (\"y\" to \"change that statement to units of a commutative ring\"): the statement is for units of a commutative ring, matching the Lean `QOU.PhotonDiscussionChecks.hbar_mul` since #15414 (stratum V2, no field)." },
    { kind: "status", date: "2026-12-14", body: "Issue #14267: closing paragraph adds the bar-invariant coordinate δ − 2 (Lean `QOU.StandardModel.VacuumRingDescent.classical_point`, q(δ − 2) = (q − 1)²). No forward link." },
    { kind: "status", date: "2026-12-14", body: "Owner card 2026-12-14 (\"All six, including Lean closure\", issue #14247, item 5): closing paragraph separates this group (a deformation of the braiding) from the photon's tangent directions (inside one End algebra). No forward link: the photon is defined later, in brings-surface." },
    {
      kind: "status",
      date: "2026-12-03",
      body: "Owner card 2026-12-03 (\"All three\", proposal docs/proposals/2026-12-03-exposition-rework-formal-groups-pilot-wave.md, move 1). Lean: `QOU.PhotonDiscussionChecks.hbar_mul` (sorry-free, lean-direct exit 0). The link to Witt vectors through Cartier duality is standard and needs a library reference before it is stated as more than a pointer.",
    },
  ],
});
