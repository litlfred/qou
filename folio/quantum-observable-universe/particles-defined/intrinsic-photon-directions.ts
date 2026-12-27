import { remark } from "../../schema/builders";

export default remark({
  label: "rem:intrinsic-photon-directions",
  title: "Directions that do not depend on the representative include the electron word",
  lean: { ref: "qou:QOU.StandardModel.PhotonWaveTangent.gW_least" },
  uses: ["prop:wave-step-photon-directions", "prop:photon-lie-closure-trace-kernel", "prop:photon-gauge-blind-readout"],
  tags: ["photon", "electron", "conjugation", "tangent-space"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Owner card 2026-12-27, option \"Open the pull request\" (issue #20882). Lean `gW_conj_stable`, `W_le_gW`, `gW_least`, `electron_mem_of_stable`, `electron_not_mem_W`, `reversed_step_not_photon`.",
      see: "https://github.com/litlfred/qou/issues/20882",
    },
  ],
});
