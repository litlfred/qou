import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ocneanu-trace-level-three-row-cap",
  renamedFrom: ["prop:sm-colour-homfly-level-three"],
  title: "At the level-three Ocneanu point four-row diagrams vanish and the three-row singlet has unit weight",
  proofs: ["prf:ocneanu-trace-level-three-row-cap"],
  uses: ["prop:three-strand-sl3-schur-weyl-commutant", "prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ocneanuWeight_colourPoint_eq_zero_of_four_rows",
  },
  cites: ["wenzl1988", "orellana1998", "crampe-poulain-dandecy2020"],
  tags: ["hecke-algebra", "markov-trace", "ocneanu-trace", "schur-weyl"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Sorry-free over generic commutative rings in `BraidKnotOctonion/OcneanuWeightColourPoint.lean` (`ocneanuWeight_colourPoint_eq_zero_of_four_rows`, `ocneanuWeight_colourPoint_oneCubed_isUnit`) and `BraidKnotOctonion/LevelTraceFactors.lean` (`levelFamily`, `tr_eq_level`).",
    },
  ],
});
