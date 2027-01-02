import { definition } from "../../schema/builders";

export default definition({
  label: "def:vortex-q-rotor",
  defines: ["q-rotor"],
  title: "The $q$-rotor and the energy of a vortex",
  lean: { ref: "qou:QOU.FluidDynamics.VortexRotorSpectrum.IsQRotor", validation: "not_checked" },
  uses: ["meqou-foundations:def:q-casimir", "meqou-foundations:def:aether-parameter"],
  cites: ["minkov1996"],
  tags: ["vortex", "q-rotor", "casimir", "hamiltonian", "su-q-2"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Owner card 2026-12-22, 'Define the vortex energy as the q-rotor and open the pull request?', option verbatim 'Define it and prove'. The operator is a modelling choice (bean qou-kp44)." },
  ],
});
