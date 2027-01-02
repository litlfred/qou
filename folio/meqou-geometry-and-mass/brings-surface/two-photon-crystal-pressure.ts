import { example } from "../../schema/builders";

export default example({
  label: "ex:two-photon-crystal-pressure",
  title: "Задача: two photons at one point and their quantum pressure",
  interprets: "prop:relational-quantum-pressure-gradient",
  lean: { ref: "qou:QOU.FluidDynamics.ElectronPhotonCrystalPressure.two_photon_pressure", validation: "leanok" },
  uses: [
    "ex:electron-photon-crystal-pressure",
    "def:quantum-pressure",
    "meqou-standard-model:prop:crystal-photon-collision-invariant",
    "prop:relational-quantum-pressure-gradient",
    "meqou-standard-model:def:breit-wheeler-pair-production",
    "meqou-standard-model:prop:pair-inactive",
  ],
  tags: ["zadachi", "photon", "two-photon", "quantum-pressure", "crystal", "colour-weights", "worked-problem"],
});
