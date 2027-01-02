import { example } from "../../schema/builders";

export default example({
  label: "ex:electron-pair-pressure",
  title: "Задача: the interacting pressure of an electron–positron pair",
  interprets: "prop:interacting-quantum-pressure",
  lean: { ref: "qou:QOU.FluidDynamics.ElectronPairPressure.volume_defect", validation: "leanok" },
  uses: [
    "ex:two-photon-crystal-pressure",
    "meqou-standard-model:def:electron-knot",
    "meqou-standard-model:def:breit-wheeler-pair-production",
    "meqou-standard-model:prop:pair-inactive",
    "def:quantum-pressure",
    "prop:interacting-quantum-pressure",
  ],
  tags: ["zadachi", "electron", "positron", "quantum-pressure", "interacting", "divided-powers", "worked-problem"],
});
