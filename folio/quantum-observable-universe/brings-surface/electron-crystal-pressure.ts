import { example } from "../../schema/builders";

export default example({
  label: "ex:electron-crystal-pressure",
  title: "Задача: the quantum pressure of one electron on the three-site crystal",
  interprets: "prop:relational-quantum-pressure-gradient",
  lean: { ref: "qou:QOU.FluidDynamics.ElectronPhotonCrystalPressure.electron_pressure", validation: "leanok" },
  uses: [
    "def:electron-knot",
    "def:photon",
    "prop:crystal-photon-collision-invariant",
    "prop:relational-quantum-pressure-gradient",
    "prop:discrete-quantum-pressure",
  ],
  tags: ["zadachi", "electron", "quantum-pressure", "crystal", "bohm", "worked-problem"],
});
