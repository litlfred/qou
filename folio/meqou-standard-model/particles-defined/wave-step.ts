import { definition } from "../../schema/builders";

export default definition({
  label: "def:wave-step",
  title: "Ordered wave step",
  lean: { ref: "qou:QOU.StandardModel.PhotonWaveTangent.step" },
  uses: ["def:photon", "meqou-foundations:rem:stationary-measure-is-pivotal-trace"],
  defines: ["wave-step"],
  tags: ["photon", "pilot-wave", "hecke-algebra", "tangent-space", "definition"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Owner card 2026-12-27, option \"Open the pull request\" (issue #20882). The step and its order are a choice, labelled as one in the text.",
      see: "https://github.com/litlfred/qou/issues/20882",
    },
  ],
});
