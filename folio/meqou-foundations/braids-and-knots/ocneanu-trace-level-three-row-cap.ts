import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ocneanu-trace-level-three-row-cap",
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
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:sm-colour-homfly-level-three. Proved sorry-free over generic commutative rings in BraidKnotOctonion/OcneanuWeightColourPoint.lean:56 and BraidKnotOctonion/LevelTraceFactors.lean.",
    },
  ],
});
