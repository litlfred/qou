import { remark } from "../../schema/builders";

/**
 * Bridge 1 of conj:ckm-hodge-dual-coupling: no isometry of Bring, acting through H^1, gives the
 * up/down flip; the flip must be r J, the Hodge star.
 */
export default remark({
  label: "rem:ckm-bridge-one-no-go",
  title: "The up/down flip is not the image of an isometry of Bring's surface",
  interprets: "conj:ckm-hodge-dual-coupling",
  uses: [
    "meqou-geometry-and-mass:prop:bring-h1-multiplicity-plane",
    "conj:ckm-hodge-dual-coupling",
  ],
  cites: ["riera-rodriguez-1992"],
  lean: {
    ref: "qou:QOU.StandardModel.BringMultiplicityPlane.isometry_images_not_orientation_odd",
  },
  tags: ["appendix", "standard-model", "ckm", "brings-surface", "hodge"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The four steps are checked in `QOU.StandardModel.BringMultiplicityPlane` as `isometry_images_not_orientation_odd`, `holomorphic_orientation_reversing_eq_multJ`, `gauge_fixing_vacForm_diagonal` and `jet_zero_orientation_vacuous`, over a commutative ring with no fractions." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Added on owner card 2026-12-22 (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgDKFAs5q1Wfaso7UBZtYdgS), verbatim option \"Draft PR: both results\": bridge 1 gets a no-go remark and its wording changes to X = rJ. Lean `QOU/StandardModel/BringMultiplicityPlane.lean`, sorry-free: `isometry_images_not_orientation_odd`, `holomorphic_orientation_reversing_eq_multJ`, `gauge_fixing_vacForm_diagonal`, `jet_zero_orientation_vacuous`. Bean qou-cfkj; the open question moves to qou-jyhx.",
    },
  ],
});
