import { proposition } from "../../schema/builders";

/**
 * Under Bring's sign twist, the odd elements of S3 x S2 send hypercharge Y to -Y;
 * the twist does not fix the hypercharge sign.
 */
export default proposition({
  label: "prop:bring-twist-flips-hypercharge",
  title: "Bring's sign twist exchanges hypercharge with its negative",
  uses: [
    "meqou-geometry-and-mass:prop:bring-orientation-twist-flips-levi-grading",
    "prop:strand-charges-are-holomorphic-differentials",
    "prop:chirality-sign-is-hypercharge-sign",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BringTwist.bring_twist_flips_hypercharge",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BringTwist.bring_twist_flips_hypercharge. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`BringTwistFlipsHypercharge.lean`). Excludes the twisted S3 x S2 " +
        "action as a source of the hypercharge sign; other upstream sources are not " +
        "excluded. The sign stays open. Bean qou-h0zz.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Item 2 narrowed to the elements twist_flips_Y_colour / twist_flips_Y_isospin / twist_fixes_Y_even check: (01), (34), (01)(34) generate a Klein four-group, not S3 x S2. The sign-character statement on all twelve elements is moved to a Remark pointing to prop:hypercharge-sign-is-bring-orientation, where BringOrientation.twist_colourIsospin proves it (not added to uses: that block already uses this one). Review sm1 (disagree).",
    },
  ],
});
