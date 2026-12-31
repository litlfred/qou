import { proposition } from "../../schema/builders";

/**
 * The Chern-Simons part of the complex volume can carry the hypercharge sign only on a chiral
 * knot complement, where the bit becomes the knot's mirror choice; it is blind on UT(Sigma4).
 */
export default proposition({
  label: "prop:complex-volume-sign-placement",
  title: "The hypercharge sign in the complex volume",
  uses: [
    "meqou-geometry-and-mass:prop:complex-volume-levi-sign-placement",
    "prop:hypercharge-sign-is-bring-orientation",
    "prop:braid-chirality-blind-to-hypercharge-sign",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement",
  },
  tags: ["appendix", "standard-model", "brings-surface", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`ComplexVolumeSignPlacement.lean`). CS is abstract and orientation-odd; " +
        "no analytic value enters. Places the sign bit in the matter knot's mirror choice; " +
        "does not fix it. Owner idea 2026-11-28. Bean qou-h0zz.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Item 1 scoped to the Lean: ut_cs_blind rests on the definition liftSign eps = eps*eps and models CS on UT(Sigma_4) as a function cs : Z^x -> A of the lift orientation alone. Both are now stated as inputs in item 1, matching the braid-chirality block. Items 2-3 unchanged. Review sm1 (disagree).",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body:
        "Item 1: the lift sign eps*eps is now proved (fibre_factor, fibre_factor_unique, lift_orientation_sign_of_area in BraidChiralityBlindToHyperchargeSign.lean); the remaining input is that CS on UT(Sigma_4) depends only on the lift orientation. Bean qou-7t4v.",
    },
  ],
});
