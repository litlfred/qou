import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wave-step-photon-directions",
  title: "The ordered wave steps span the photon directions, and the vertex enters at second order",
  lean: { ref: "qou:QOU.StandardModel.PhotonWaveTangent.wave_step_photon_directions" },
  uses: ["def:wave-step", "def:photon", "def:photon-chart"],
  tags: ["photon", "pilot-wave", "hecke-algebra", "tangent-space"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Owner card 2026-12-27, option \"Open the pull request\" (issue #20882). Lean `wave_step_photon_directions`, from `step_eq_photon`, `span_steps`, `step_first_order`, `V_not_first_order` and `photon_is_step_iff`; the first three hold in any algebra, the other two where the six normal forms are independent (`isH3_model`).",
      see: "https://github.com/litlfred/qou/issues/20882",
    },
  ],
  proofs: ["prf:wave-step-photon-directions"],
});
