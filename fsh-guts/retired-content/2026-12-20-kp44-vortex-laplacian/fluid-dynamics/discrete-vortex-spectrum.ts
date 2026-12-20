import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:discrete-vortex-spectrum",
  renamedFrom: ["prop:discrete-vortex-spectrum"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-kp44 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "Items 1–3 are fields of `DiscreteVortexSpectrumContext` in the Lean and are not derived. The `lean.ref` names the one proved part, the $q = 1$ value of the $q$-integer in item 4 (`discrete_vortex_classical_limit`, with `discrete_vortex_classical_energy` for the rigid-rotor levels)." },
  ],
  lean: { ref: "qou:QOU.FluidDynamics.discrete_vortex_classical_limit", validation: "not_checked" },
  title: "Discrete vortex mode spectrum",
  uses: ["rem:vortex-intensity-modes"],
  tags: ["vortex", "quantization", "spectral"],
});
