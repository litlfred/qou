import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-holonomy-charge-symmetry",
  of: "prop:chiral-holonomy-charge-symmetry",
  title: "Conjugation by the half twist and trace cyclicity",
  uses: ["prop:chiral-holonomy-charge-symmetry"],
  cites: ["kassel2008"],
  lean: {
    ref: "qou:HeckeTemperleyLieb.WeightReversal.charge_symmetry_every_item",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "(Superseded 2026-12-28.) Machine-checked in `QOU/Nuclear/ChiralHolonomyChargeSymmetry.lean` (0 `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): item 1 is `trace_weight_symm` with `reflected_one`, `reflected_mul`, `reflected_of_inverse`; item 2 is `rCheck_flipConj` and `rCheck_mirror`; item 3 is `braid_relation`, `flipRev3_sigma1/2`, `delta_sigma1/2`, `sigma1/2_reflected`, `flipRev3_wtProj`, `delta_wtProj`, assembled in `charge_symmetry_three_strands`.",
    },
  ],
});
