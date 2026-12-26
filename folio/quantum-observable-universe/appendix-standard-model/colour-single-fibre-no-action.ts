import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-single-fibre-no-action",
  title: "Colour cannot act on the single-fibre three-strand states while commuting with the braiding and the fibre gauge algebra",
  lean: { ref: "qou:QOU.StandardModel.ColourOnSingleFibre.no_colour_action_commuting_with_braiding_and_su2" },
  uses: ["conj:sm-colour-stabilizer-action"],
  tags: ["colour", "commutant", "exclusion", "three-strand"],
  proofs: ["prf:colour-single-fibre-no-action"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers ColourOnSingleFibreThreeStrands (namespace ColourOnSingleFibre). Classical (q = 1) statement over ℚ. The commutant dimensions 5 and 20 quoted for comparison are exact linear algebra, not formalised. Sorry-free, no measured value." },
  ],
});
