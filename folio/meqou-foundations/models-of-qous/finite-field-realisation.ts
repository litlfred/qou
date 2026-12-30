import { example } from "../../schema/builders";

export default example({
  interprets: "def:aether-parameter",
  label: "ex:finite-field-realisation",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.CharacteristicP.characteristic_p_every_item" },
  title: "Realisation in characteristic $\\pp$",
  uses: ["thm:comodule-universe", "rem:haar-integral-hypotheses"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxo. Lean: CompactQuantumMetrics/CharacteristicPUniverse.lean, for every prime p and every field of characteristic p. Corrected: over a finite field every parameter is a root of unity, so there is no normalised Haar integral, and the fusion category at a root of unity is not the category of comodules. The model needs a parameter that is transcendental over the prime field." },
  ],
});
