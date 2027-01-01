import { remark } from "../../schema/builders";

export default remark({
  label: "rem:watson-fcc-thomson-blob-coulomb",
  renamedFrom: ["conj:watson-fcc-thomson-blob-coulomb"],
  title: "Reading: the helium-3 Coulomb energy as one Watson pair with the annular blob",
  interprets: "prop:fcc-charge-pair-energy",
  uses: ["prop:fcc-charge-pair-energy"],
  tags: ["coulomb", "fcc-lattice", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a proved fact plus a reading becomes a proposition with the reading in a remark. Kind conjecture -> remark; no number changed. The proved part is `prop:fcc-charge-pair-energy`. One clause of the former text was false as stated: on the whole lattice the nearest-neighbour pair is not the ground state, because there is none (`FccPairGroundState.exists_lt_of_poisson`, `FccPairGroundState.exists_lt_nearest`). It holds on three mutually touching sites (`FccPairGroundState.pair_energy_of_triangle`). The Lean class `QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass` stays as the formal record of the reading and has no instance on the model. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-coulomb-lattice/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): FccLatticeGreen (owner card 2026-12-04, Split the class)" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `WatsonFccThomsonBlobCoulombClass` and theorem `watsonFccThomsonBlob_three_times_split_eq` in [`KashiwaraCrystalAndA3D3RootLattice.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-jzsq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
