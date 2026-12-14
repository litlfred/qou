import { proposition } from "../../schema/builders";

/**
 * The Chern-Simons part of the complex volume can carry the hypercharge sign only on a chiral
 * knot complement, where the bit becomes the knot's mirror choice; it is blind on UT(Sigma4).
 */
export default proposition({
  label: "prop:complex-volume-sign-placement",
  title: "The hypercharge sign in the complex volume",
  uses: [
    "prop:hypercharge-sign-is-bring-orientation",
    "prop:braid-chirality-blind-to-hypercharge-sign",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexVolumeSign.mirror_flips_readout",
  },
  tags: ["appendix", "standard-model", "brings-surface", "chirality"],
  authorNotes: [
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
  ],
});
