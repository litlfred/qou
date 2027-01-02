import { prose } from "../../schema/builders";

export default prose({
  label: "sec:confinement-selection-intro",
  uses: [
    "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
    "rem:borromean-topological-confinement",
  ],
  cites: [
    "bokut2001",
    "kangleeleeoh2002",
    "sturmfels-thomas1997",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-17 Track-2 Pillar 1 generic-QOU Molien/Chevalley operator-basis exhaustion (#22094): added universal A_d* cubic e_3 (killed by Z_2) and quartic e_4 anisotropy for d >= 3, baryon-violating dimension law 2 d = 3(r_V + 1) locking SU(3) d = 6 and SU(7)_dark d = 12 hyper-stability, and exact Warsaw d = 6 count 2499 + 546 = 3045 real operators. Certified by 135/125-dps dual-engine witness (max_rel_diff 9.54e-124, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave17-track2-bring-and-ae.md",
    },
  ],
});
