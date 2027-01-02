import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lamb-literature-cut-moment",
  title: "The moment of the literature cut of the electron factor",
  lean: { ref: "qou:QOU.StandardModel.LambSelfEnergyRealState.literatureCutMoment_assembly" },
  proofs: ["prf:lamb-literature-cut-moment"],
  cites: ["eides-grotch-shelyuto2001-light-hydrogenlike"],
  computation: {
    script: "computations/probes/lamb_selfenergy_a50_realstate/stage5_exact_moment.py",
    witness: "computations/probes/lamb_selfenergy_a50_realstate/stage5_exact_moment.witness.json",
    engine: "python",
    status: "verified",
  },
  tags: ["lamb-shift", "hydrogen", "radiative-shifts", "real-states", "provable"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body: "Owner card tap 2026-12-29 18:56Z, \"Restate (math PR)\". Issue #21580, PR #21581. The two finite parts are evaluated in prose (analysis); Lean checks only their assembly, ring-first. The probe checks each partial-fraction step exactly and the value to 1.9e-28. No number changes.",
    },
  ],
});
