import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ocneanu-trace-level-three-row-cap",
  renamedFrom: ["prop:sm-colour-homfly-level-three"],
  title: "At the level-three Ocneanu point four-row diagrams vanish and the three-row singlet has unit weight",
  proofs: ["prf:ocneanu-trace-level-three-row-cap"],
  uses: ["prop:three-strand-sl3-schur-weyl-commutant", "prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.SchurWeyl.colour_point_every_item",
  },
  cites: ["wenzl1988", "orellana1998", "crampe-poulain-dandecy2020"],
  tags: ["hecke-algebra", "markov-trace", "ocneanu-trace", "schur-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "colour_point_every_item moved to lean/BraidKnotOctonion/ColourPointEveryItem.lean and now also states that every Markov trace at z_N is the normalised weighted trace of the Jimbo action. Issue #21250." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.colour_point_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Sorry-free over generic commutative rings in `BraidKnotOctonion/OcneanuWeightColourPoint.lean` (`ocneanuWeight_colourPoint_eq_zero_of_four_rows`, `ocneanuWeight_colourPoint_oneCubed_isUnit`) and `BraidKnotOctonion/LevelTraceFactors.lean` (`levelFamily`, `tr_eq_level`).",
    },
  ],
});
