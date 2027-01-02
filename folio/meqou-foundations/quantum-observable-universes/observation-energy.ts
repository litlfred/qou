import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observation-energy",
  lean: { ref: "qou:QOU.Transcendental.Core.ObservationRemainderSharp.observation_energy_sharp", validation: "not_checked" },
  title:
    "Observation increases quantum energy and deforms the action",
  tags: [
    "observation",
    "energy",
    "substrate-perturbation",
    "action",
    "probe-increment",
  ],
  uses: [
    "def:probe-increment",
    "def:quantum-planck-constant",
    "def:categorical-action",
  ],
  proofs: ["prf:observation-energy"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The remainder has the explicit and best constant $L(\\delta q)^2/2$ (it was $O((\\delta q)^2)$, with $L(\\delta q)^2$ in the proof). `lean.ref` moves from `QOU.QuantumObservableUniverse.observation_energy` to `observation_energy_sharp`, which states all three parts for a differentiable action; `quadratic_remainder` (`QOU/Core/ExactJetRemainders.lean`) is the equality case." },
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "The Lean context ObservationEnergyContext now assumes q > 0 (field q_pos), matching the statement; the proofs use only positivity. The calculus constructor ObservationEnergyContext.ofHasDerivAt (QOU/Transcendental/Core/observation_energyReal.lean) derives the chord-slope bound from differentiability and a Lipschitz derivative on |x − q| ≤ δq only, as the statement says (C^{1,1} near q). The module is real-analytic (ordering, inverses, HasDerivAt), so it sits on the archimedean side of the §7c wall.",
    },
  ],
});
