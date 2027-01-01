import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:watson-fcc-thomson-blob-coulomb",
  title: "Watson–FCC Thomson ground state with the annular blob",
  lean: { ref: "qou:QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass" },
  tags: ["coulomb", "fcc-lattice", "mirror-nuclei"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FccLatticeGreen (owner card 2026-12-04, Split the class)" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `WatsonFccThomsonBlobCoulombClass` and theorem `watsonFccThomsonBlob_three_times_split_eq` in [`KashiwaraCrystalAndA3D3RootLattice.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-jzsq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
