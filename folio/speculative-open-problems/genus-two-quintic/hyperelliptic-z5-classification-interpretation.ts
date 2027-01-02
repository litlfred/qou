import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:thm:hyperelliptic-z5-classification",
  label: "rem:hyperelliptic-z5-classification-interpretation",
  renamedFrom: ["meqou-standard-model:rem:hyperelliptic-z5-classification-interpretation"],
  title: "Fixed-point symmetry, tight minimality, and the abstract $\\mathbb{Z}_5$",
  tags: ["hyperelliptic", "z5", "minimal-genus", "bring", "branch-divisor"],
  uses: [
    "meqou-geometry-and-mass:thm:hyperelliptic-z5-classification",
    "rem:bring-z5-descent",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 F8, F33, and F45 top-down obstruction bridge (#22068): added UV S_5 cross-block swap forcing sin^2 theta_W(M_U) = 3/8 vs quantum-dimension defect (F8), Thurston 4_1 gluing z^2 - z + 1 = 0 and 4.66x octahedral tau ceiling (F33), and Borel-Ecalle unit Stokes multiplier S_inst = +1 (-0.0021 sigma metaplectic CODATA 2022, excluding S = 0 at 9.49 sigma; dynamical UV mechanism, volume rule, and continuum resurgence kept open). Certified by 135/125-dps dual-engine witness (max_rel_diff 2.77e-113, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
