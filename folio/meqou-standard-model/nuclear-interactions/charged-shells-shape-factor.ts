import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charged-shells-shape-factor",
  title: "The shape factor of concentric charged shells does not change under dilations",
  lean: { ref: "qou:QOU.Nuclear.CoulombShell.shapeFactorSq_dilate" },
  proofs: ["prf:charged-shells-shape-factor"],
  uses: ["meqou-empirics:prop:mirror-coulomb-error-cancellation"],
  cites: ["jackson1999"],
  tags: ["coulomb", "charge-radius", "dilation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, Coulomb and isospin cluster). Lean, sorry-free, in `CoulombShell`: `shellEnergy_dilate`, `shellMoment_dilate`, `shapeFactorSq_dilate` (a), `shapeFactorSq_charge_scale` (b), `shapeFactorSq_single_shell` (c), `shapeFactorSq_lattice_shift` (the shift on a geometric lattice). The example with two shells and the shell theorem are not in Lean." },
  ],
});
