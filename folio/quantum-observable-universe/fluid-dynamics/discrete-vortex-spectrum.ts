import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:discrete-vortex-spectrum",
  renamedFrom: ["prop:discrete-vortex-spectrum"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-kp44 (prove or refute)." },
    { kind: "caveat", date: "2026-12-20", body: "Items 1–2 (intensity levels, transitions) are fields of `DiscreteVortexSpectrumContext` in the Lean and are not derived. The eigenvalue spectrum, item 1 before 2026-12-20, is proved in prop:vortex-filament-q-laplacian (owner card 2026-12-20, 'Square of q-Euler operator'); the context's `spectrum` field states the same formula. The `lean.ref` names the proved $q = 1$ value of the $q$-integer in item 3 (`discrete_vortex_classical_limit`)." },
  ],
  lean: { ref: "qou:QOU.FluidDynamics.discrete_vortex_classical_limit", validation: "not_checked" },
  title: "Discrete vortex mode spectrum",
  uses: ["rem:vortex-intensity-modes", "prop:vortex-filament-q-laplacian"],
  tags: ["vortex", "quantization", "spectral"],
});
