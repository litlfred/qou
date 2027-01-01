import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:discrete-vortex-spectrum",
  renamedFrom: ["conj:discrete-vortex-spectrum"],
  title: "Discrete intensity levels of a vortex",
  lean: { ref: "qou:QOU.FluidDynamics.VortexRotorSpectrum.discrete_vortex_spectrum", validation: "not_checked" },
  uses: ["def:vortex-q-rotor"],
  proofs: ["prf:discrete-vortex-spectrum"],
  cites: ["kassel1995"],
  tags: ["vortex", "quantization", "spectral", "q-rotor"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Owner card 2026-12-22, option verbatim 'Define it and prove' (bean qou-kp44). The conjecture became def:vortex-q-rotor and this proposition; the eigenvalues of the filament q-Laplacian are in prop:vortex-filament-q-laplacian." },
    { kind: "status", date: "2026-12-22", body: "Machine-checked in `QOU/FluidDynamics/VortexRotorSpectrum.lean` over a commutative ring (`0` `sorry`, no field): `discrete_vortex_spectrum` bundles the levels (`IsQRotor.apply_string`) and the differences (`transition`)." },
  ],
});
