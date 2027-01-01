import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:five-two-angles-exceed-two-ninths-pi",
  title:
    "Every dihedral angle of the $5_2$ tetrahedron exceeds $2\\pi/9$, by a polynomial argument",
  tags: ["five-two", "ideal-tetrahedron", "dihedral-angles"],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoNinthPower.all_angles_gt_two_pi_div_nine",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant", "lem:five-two-shape-bounds"],
});
