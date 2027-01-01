import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fcc-discrete-poisson-coulomb",
  renamedFrom: ["conj:fcc-discrete-poisson-coulomb"],
  title: "Reading: the helium-3 to tritium Coulomb split as one rigid lattice pair",
  interprets: "prop:fcc-charge-pair-energy",
  uses: ["prop:fcc-charge-pair-energy", "rem:watson-fcc-thomson-blob-coulomb"],
  cites: ["nogga2003"],
  tags: ["coulomb", "fcc-lattice", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a proved fact plus a reading becomes a proposition with the reading in a remark. Kind conjecture -> remark; no number changed. The proved part is `prop:fcc-charge-pair-energy`. The Lean class `QOU.Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass` stays as the formal record of the reading and has no instance on the model. That the two readings agree only for matching lengths is `QOU.Nuclear.FccPairGroundState.pair_energies_eq_iff`. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-coulomb-lattice/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FccLatticeGreen" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): link label conj:watson-fcc-thomson-blob-coulomb | Lean: class `FccDiscretePoissonCoulombClass` and theorems `e3he_eq_scale_mul_origin_sub_one`, `watson_blob_vs_poisson` in [`FccDiscretePoissonCoulomb.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/FccDiscretePoissonCoulomb.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-nkm8: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
