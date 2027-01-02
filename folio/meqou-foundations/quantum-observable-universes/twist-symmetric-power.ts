import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twist-symmetric-power",
  title: "The twist of a symmetric power",
  lean: {
    ref: "qou:QOU.PreTranscription.T2TwistTensorPower.twist_symmetric_power",
    validation: "leanok",
  },
  proofs: ["prf:twist-symmetric-power"],
  uses: ["def:quantum-universe"],
  cites: ["kassel1995"],
  tags: ["twist", "casimir", "braiding", "full-twist"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: `twist_symmetric_power` is items 1 to 4, with `tpow V m` for the tensor power with m + 1 factors, so a = m + 1. Word length of the full twist: `word_fullTwist`. The conditional classes `Sl2CasimirTwist` and `WeightTwist` are derived in `sl2CasimirTwist_of_symmetric` and `weightTwist_of_symmetric`.",
    },
  ],
});
