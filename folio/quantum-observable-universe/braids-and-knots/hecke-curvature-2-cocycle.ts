import { definition } from "../../schema/builders";

export default definition({
  label: "def:hecke-curvature-2-cocycle",
  defines: ["hecke-curvature-2-cocycle"],
  title: "Hecke curvature $F$ on the BMW algebra",
  lean: {
    ref: "qou:QOU.KohnoBCD.BMW.heckeDefect_eq",
    validation: "leanok",
  },
  uses: [],
  cites: ["wenzl1990", "kassel1995"],
  tags: [
    "hecke",
    "curvature",
    "2-cocycle",
    "hochschild",
    "yang-baxter",
    "gb-filtration",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Restated (owner cards 2026-12-26 21:38Z \"Read it from the trace\", 21:41Z \"On the free algebra of words\", 21:51Z \"BMW trace, cup-cap depth\"; bean qou-31mb). On H_n every value of F is zero (Hecke relation, braid relation, far commutation), and the Leibniz extension of a 2-cochain was not defined. F is now the defect of the Hecke relations in the BMW algebra, where only the Hecke defect is nonzero: t_i^2 - z t_i - 1 = -z r e_i. Lean: `heckeDefect_eq`, `map_heckeQuad_of_map_E` in `BraidKnotOctonion/BMWHeckeDefect.lean`, over any commutative ring." },
  ],
});
