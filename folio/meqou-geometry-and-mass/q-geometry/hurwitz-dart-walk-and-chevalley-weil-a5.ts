import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hurwitz-dart-walk-and-chevalley-weil-a5",
  title:
    "Hurwitz {5,4} dart-walk embedding energy and cellular Chevalley–Weil $A_5$ decomposition $H^1 = 2 W_4$",
  lean: {
    ref: "qou:QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5.hurwitz_dart_walk_and_chevalley_weil_a5_master",
  },
  proofs: ["prf:hurwitz-dart-walk-and-chevalley-weil-a5"],
  uses: ["lem:bring-map-euler-characteristic", "rem:fivefold-symmetry"],
  cites: [
    "hurwitz1891",
    "gross-tucker1987",
    "chevalley-weil1934",
    "edge1978",
    "broughton1991",
    "broughton-paulhus-wootton2022",
    "paulhus-wootton2025",
  ],
  tags: [
    "brings-surface",
    "combinatorial-map",
    "hurwitz-monodromy",
    "chevalley-weil",
    "icosahedral",
    "S5",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Stage-T2 closure for beans qou-pzsi (+ qou-gu23) and qou-w8es in QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean (0 sorry, 0 axiom, 0 Matrix, 0 Real/Complex, 0 native_decide).",
    },
  ],
});
