import { proposition } from "../../schema/builders";

/**
 * The two spin-isospin elements used by the magnetic and axial rows, compared exactly.
 */
export default proposition({
  label: "prop:shared-g-within-large-nc-band",
  renamedFrom: ["conj:shared-g-within-large-nc-band"],
  title: "When the magnetic and axial spin-isospin elements in use agree, exactly and within the large-$N_c$ band",
  lean: { ref: "qou:QOU.StandardModel.SpinIsospinTwoElements.two_elements_compared", validation: "leanok" },
  uses: ["def:shared-spin-isospin-element", "def:constituent-magnetic-moment", "def:standard-model"],
  proofs: ["prf:shared-g-within-large-nc-band"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon", "large-nc"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> proposition: for the two elements in use the band is decided exactly. The former text justified the band with the gap between the values the measurements need; the proposition uses no measured value. The Lean class `SharedGWithinLargeNcBand` is kept and has no instance. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-wk5c (open work on this conjecture)." },
  ],
});
