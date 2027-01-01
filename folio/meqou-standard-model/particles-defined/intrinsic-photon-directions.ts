import { remark } from "../../schema/builders";

export default remark({
  label: "rem:intrinsic-photon-directions",
  title: "Directions that do not depend on the representative include the electron word",
  lean: { ref: "qou:QOU.StandardModel.PhotonWaveTangent.inG_least" },
  uses: ["prop:wave-step-photon-directions", "prop:photon-lie-closure-trace-kernel", "prop:photon-gauge-blind-readout"],
  tags: ["photon", "electron", "conjugation", "tangent-space"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Owner card 2026-12-27, option \"Open the pull request\" (issue #20882). Lean `inG_conjStable`, `inG_of_inW`, `inG_least`, `electron_of_stable`, `electron_not_photon`, `reversed_step_not_photon`.",
      see: "https://github.com/litlfred/qou/issues/20882",
    },
  ],
});
