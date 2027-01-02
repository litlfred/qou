import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional "Kashaev hbar-derivative readout" row of the epistemic-status
 * table (owner tap "Wire conditional", 2026-12-06; carrier = prefactor-stripped log, owner tap
 * 2026-12-06). Axiomatised as a content-bearing Lean class with no instance for a physical family.
 * def:mass-identity is unchanged.
 */
export default conjecture({
  label: "conj:hbar-derivative-reading",
  title: "The muon mass relation reads the limiting hbar-slope of Kashaev's sequence",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier" },
  uses: ["prop:hbar-slope-limit", "def:muon-lepton-relation", "meqou-geometry-and-mass:prop:log-mass-slope-not-volume"],
  tags: ["mass-theory", "kashaev"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". The exact form L'(hbar) = -V/hbar^2 is false for the figure-eight values and is removed; the limit form is proved as prop:hbar-slope-limit. What stays a conjecture is that the mass relation is read from such a sequence. The accuracy row stays Conditional and its number does not change. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `HbarDerivativeCarrier` and theorems `hbarReading_normLog`, `hbarReading_withPrefactor_ne`, `hbarReading_normLog_lt` under [`HbarCarrier`](../../quantum-observable-universe/lean/QOU/Transcendental/MassTheory/HbarCarrier/Defs.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ifhs: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
