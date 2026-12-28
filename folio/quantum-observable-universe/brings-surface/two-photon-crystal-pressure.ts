import { example } from "../../schema/builders";

export default example({
  label: "ex:two-photon-crystal-pressure",
  title: "Задача: two photons at one point and their quantum pressure",
  interprets: "prop:relational-quantum-pressure-gradient",
  lean: { ref: "qou:QOU.FluidDynamics.ElectronPhotonCrystalPressure.two_photon_pressure", validation: "leanok" },
  uses: [
    "ex:electron-photon-crystal-pressure",
    "def:photon",
    "def:quantum-pressure",
    "prop:crystal-photon-collision-invariant",
    "prop:relational-quantum-pressure-gradient",
    "def:breit-wheeler-pair-production",
    "prop:pair-inactive",
  ],
  tags: ["zadachi", "photon", "two-photon", "quantum-pressure", "crystal", "colour-weights", "worked-problem"],
});
