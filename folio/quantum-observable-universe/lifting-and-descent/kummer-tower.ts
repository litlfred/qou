import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-characteristic-classes",
  label: "rem:kummer-tower",
  title: "The Kummer tower and persistence of the obstruction",
  lean: { ref: "qou:MathlibExt.RootsOfUnityLevels.kummer_levels_every_item" },
  tags: [
    "kummer",
    "filtration",
    "obstruction",
    "euler-characteristic",
  ],
  uses: [
    "thm:qu-to-qou",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxc. Lean: MathlibExt/RootsOfUnityLevels.lean. The theorem has the order of the groups of roots of unity, the exact Kummer sequence on the circle, the vanishing levels of an integer class with their number, and that the integers have no non-trivial complementary subgroups. The identification of the obstruction with the Euler class is item 2 of thm:qu-to-qou. The vanishing of H^2(S, G_m) on a curve and of H^2(S, O_S) is standard and not in Lean. Corrected: the page displayed the groups mu_1, mu_2, mu_3, ... as an increasing chain; they are ordered by divisibility." },
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): earlier versions of this remark derived a perpetual obstruction at every level of the jet-prolongation tower from a complementary-subgroup decomposition $\\kappa_n = \\kappa_0 + \\delta_n$; that decomposition was retracted." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see the [proof of QU-to-QOU](#prf:qu-to-qou)." },
  ],
});
