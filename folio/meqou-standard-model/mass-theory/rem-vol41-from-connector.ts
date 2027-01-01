import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vol41-from-connector",
  title: "The electron–muon connector is a figure-eight monodromy",
  interprets: "rem:calibration-inputs",
  uses: ["rem:calibration-inputs", "rem:cal2-carrier-stokes-relation", "def:photon", "meqou-foundations:prop:markov-theorem"],
  lean: { ref: "qou:QOU.Observations.ConnectorVol41Chain.PuncturedTorusBundleCitations.vol_bundle_g" },
  tags: ["cal-q", "muon", "figure-eight", "cat-map", "punctured-torus-bundle", "open-derivation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner, 2026-11-29: *\"make sure intro (brielf) and paper (more fully) explain why Vol(4_1) pops out in the muon, electron mass ratio\"*. Every claim here is taken from `QOU/Observations/ConnectorVol41Chain.lean` (proved steps, plus the cited fields of `PuncturedTorusBundleCitations`; C1 is proved in `QOU/Observations/MappingTorus.lean` and `QOU/Transcendental/Observations/MappingTorusHomeomorph.lean` and the gluing data of C3 in `QOU/Observations/LayeredTriangulation.lean`, 2026-12-14). The τ side results come from the same file. The tests showing that the prefactor $1/\\hbar_q^2$ and the $\\widehat A^2$ dressing are not derived are in `rem:cal2-carrier-stokes-relation` and `/mnt/project-files/lepton-ratio-2026-11-29/ahat-one-loop/report.md`.",
    },
  ],
});
