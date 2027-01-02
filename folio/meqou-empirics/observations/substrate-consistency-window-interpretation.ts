import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:aether-consistency-window",
  label: "rem:aether-consistency-window-interpretation",
  renamedFrom: ["rem:substrate-consistency-window-interpretation"],
  title: "Falsifiability of the aether consistency window",
  tags: [
    "substrate-parameter",
    "falsifiability",
    "consistency",
    "interpretation",
  ],
  uses: ["rem:aether-consistency-window"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21937 (QOU.StandardModel.CosmicDawn21cmAndDarkMatterStructureBridge; witness computations/standard_model/cosmic-dawn-21cm-and-dm-structure.witness.json): standard 21-cm absorption ceiling (-211 to -265 mK, consistent with SARAS 3 / HERA), SU(7)_dark clearing Lyman-alpha WDM limits by >19.4 decades, and monotonic cosmic |Delta q/q_0|(z) ladder from z=1089.9 -> 17.2 -> 5.0 -> 0.",
    },
  ],
});
