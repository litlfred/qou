import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", body: "Lean sibling: the amplitude $s = q - q^{-1}$ and the rate $s^4$ are stated over any field; only the positivity statement needs an ordered field (AGENTS.md §7c)." },
  ],
  label: "rem:strangelet-double-beta",
  renamedFrom: ["prop:strangelet-double-beta"],
  title:
    "Strangelet interactions descend from the degree-2 fiber via double beta decay",
  tags: [
    "strangelet",
    "double-beta-decay",
    "degree-2-fiber",
    "cinquefoil",
    "skein-amplitude",
    "crossing-change",
    "electromagnetic-signature",
    "falsifiability",
  ],
  lean: { ref: "qou:QOU.Archimedean.strangelet_double_beta",
    validation: "not_checked",
  },
  uses: ["rem:strangelet-witten-stability", "meqou-geometry-and-mass:prop:skein-bar-antisymmetry"],
});
