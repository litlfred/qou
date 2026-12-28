import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kelvin-dispersion-derivation",
  lean: { ref: "qou:QOU.Transcendental.FluidDynamics.KelvinModes.kelvin_every_item", validation: "not_checked" },
  title: "Eigenvalues of the $q$-Laplacian and the $q$-deformed Kelvin-wave model",
  uses: ["def:q-navier-stokes", "prop:vortex-filament-q-laplacian"],
  tags: ["kelvin-wave", "dispersion", "q-laplacian", "eigenvalue", "derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.FluidDynamics.KelvinModes.kelvin_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
  ],
});
