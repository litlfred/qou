import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional "Kashaev hbar-derivative readout" row of the epistemic-status
 * table (owner tap "Wire conditional", 2026-12-06; carrier = prefactor-stripped log, owner tap
 * 2026-12-06). Axiomatised as a content-bearing Lean class with no instance for a physical family.
 * def:mass-identity is unchanged.
 */
export default conjecture({
  label: "conj:hbar-derivative-reading",
  title: "The hbar-derivative of the stripped log-mass of Kashaev's sequence reads as Vol over hbar squared",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier" },
  uses: ["conj:muon-lepton-relation", "meqou-geometry-and-mass:prop:log-mass-slope-not-volume"],
  tags: ["mass-theory", "kashaev"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `HbarDerivativeCarrier` and theorems `hbarReading_normLog`, `hbarReading_withPrefactor_ne`, `hbarReading_normLog_lt` under [`HbarCarrier`](../../quantum-observable-universe/lean/QOU/Transcendental/MassTheory/HbarCarrier/Defs.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ifhs: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
