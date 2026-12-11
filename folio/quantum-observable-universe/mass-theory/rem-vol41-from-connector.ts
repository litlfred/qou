import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vol41-from-connector",
  title: "The electron–muon connector is a figure-eight monodromy",
  interprets: "rem:calibration-inputs",
  uses: ["rem:calibration-inputs", "rem:cal2-carrier-stokes-relation", "def:photon", "prop:markov-theorem"],
  lean: { ref: "qou:QOU.Observations.ConnectorVol41Chain.PuncturedTorusBundleCitations.vol_bundle_g" },
  tags: ["cal-2", "muon", "figure-eight", "cat-map", "punctured-torus-bundle", "open-derivation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner, 2026-11-29: *\"make sure intro (brielf) and paper (more fully) explain why Vol(4_1) pops out in the muon, electron mass ratio\"*. Every claim here is taken from `QOU/Observations/ConnectorVol41Chain.lean` (proved steps, plus the cited fields C1–C3 and C5 of `PuncturedTorusBundleCitations`). The τ side results come from the same file. The tests showing that the prefactor $1/\\hbar_q^2$ and the $\\widehat A^2$ dressing are not derived are in `rem:cal2-carrier-stokes-relation` and `/mnt/project-files/lepton-ratio-2026-11-29/ahat-one-loop/report.md`.",
    },
  ],
});
