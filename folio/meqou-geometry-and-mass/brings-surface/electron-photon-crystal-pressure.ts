import { example } from "../../schema/builders";

export default example({
  label: "ex:electron-photon-crystal-pressure",
  title: "Задача: an electron and one photon on the three-site crystal",
  interprets: "prop:relational-quantum-pressure-gradient",
  lean: { ref: "qou:QOU.FluidDynamics.ElectronPhotonCrystalPressure.electron_photon_order", validation: "leanok" },
  uses: [
    "ex:electron-crystal-pressure",
    "meqou-standard-model:def:photon",
    "meqou-standard-model:prop:photon-gauge-blind-readout",
    "meqou-standard-model:prop:crystal-photon-collision-invariant",
    "prop:relational-quantum-pressure-gradient",
  ],
  tags: ["zadachi", "electron", "photon", "quantum-pressure", "crystal", "polarisation", "worked-problem"],
});
