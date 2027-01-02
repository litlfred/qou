import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:casimir-first-q-correction",
  renamedFrom: ["conj:casimir-first-q-correction"],
  title:
    "The figure-eight weight: $J_{4_1}(q) = 1 + \\tfrac{3}{4}h^{2}$ plus an explicit positive remainder",
  lean: {
    ref: "qou:QOU.AppendixSurreals.jones41_three_quarters",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:aether-parameter"],
  tags: ["figure-eight-knot", "jones-polynomial", "casimir"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a known or proved fact plus a reading becomes a proposition with the reading in a remark; a reading or an undefined statement becomes a remark marked as a reading. The previous conjecture text is in the Recycle Bin at `fsh-guts/retired-blocks/appendix-surreals/2027-01-01-one-rule-restatements/`. Lean (no `sorry`): `jones41_three_quarters`, `jones41_taylor`, `jones41_one_le`, `jones41_bar_symmetric` in `MathlibContrib.LowDimTopology.Knots.FigureEightCasimirWeight`. The class `FirstInteractingCasimirCorrection` in the same file (a free function `weight` with `weight q = jones41 q`) is satisfied by taking `weight := jones41` and is no longer cited." },
  ],
});
