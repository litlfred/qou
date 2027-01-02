import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-gap-collapse",
  title: "Proof of the quantum gap collapse",
  uses: ["thm:quantum-gap-collapse", "def:classical-limit-functor", "prop:aether-classical-limit-canonical-ring", "prop:bring-canonical-ring-serre-duality"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): quantum_gap_collapse, planck_tendsto_zero, jacksonDeriv_polynomial_tendsto, jacksonDeriv_tendsto, jacksonDeriv_pow, qNat_tendsto, reebPeriod_tendsto_atTop, braiding_monodromy_collapse; #rem:quantum-gap-collapse-serre-duality" },
  ],
  lean: { ref: "qou:QOU.AlgebraicSubstrate.quantum_gap_collapse_every_item" },
});
