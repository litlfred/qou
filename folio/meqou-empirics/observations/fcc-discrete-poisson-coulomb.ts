import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (PR #10883 reworked as
 * Conditional, owner card 2026-12-07 "Rework it as Conditional").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:fcc-discrete-poisson-coulomb",
  title: "FCC discrete Poisson Coulomb for the helium-3 to tritium split",
  lean: { ref: "qou:QOU.Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass" },
  cites: ["watson1939-triple", "inoue1974", "mano1974", "joyce1998", "nogga2003"],
  tags: ["coulomb", "fcc-lattice", "mirror-nuclei"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FccLatticeGreen" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): link label conj:watson-fcc-thomson-blob-coulomb | Lean: class `FccDiscretePoissonCoulombClass` and theorems `e3he_eq_scale_mul_origin_sub_one`, `watson_blob_vs_poisson` in [`FccDiscretePoissonCoulomb.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/FccDiscretePoissonCoulomb.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-nkm8: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
