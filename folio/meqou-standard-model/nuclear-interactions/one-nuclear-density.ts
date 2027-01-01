import { definition } from "../../schema/builders";

export default definition({
  label: "def:one-nuclear-density",
  renamedFrom: ["conj:one-nuclear-density"],
  title: "One nuclear density for the Coulomb term, the shell term and the Pauli ladder",
  lean: { ref: "qou:QOU.Nuclear.OneDensityThreeReadings.OneDensity" },
  uses: ["def:site-packed-charge", "conj:pauli-ladder-fermi-spacing"],
  cites: ["krappe-nix-sierk1979", "moller1995"],
  tags: ["coulomb", "nuclear-radius", "binding", "shell-term", "pauli-ladder"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. The Lean class is kept as the formal record that the three radii are one; it has no instance and holds 2a = λ̄_π for the range, but not the packing value or the kernel. The physical claim is the remark `rem:one-nuclear-density-reading`. Bean qou-djv9. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-density/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `OneDensity` and theorems `coulomb_scale`, `kinetic_scale`, `OneDensity.shared_core` in [`OneDensityThreeReadings.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/OneDensityThreeReadings.lean). The class has no instance. The proved fact $c_{\\mathrm{fcc}}^2 \\ne 11/16$ is `fcc_sq_ne_eleven_sixteenths` in [`FccPackingNotElevenSixteenths.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/Nuclear/FccPackingNotElevenSixteenths.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-djv9: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
