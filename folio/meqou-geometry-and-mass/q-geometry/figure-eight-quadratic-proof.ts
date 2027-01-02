import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-quadratic",
  of: "prop:figure-eight-quadratic",
  title: "Proof: norms in the aether ring",
  uses: ["prop:figure-eight-quadratic", "meqou-foundations:def:aether-parameter"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.StationaryRing.figure_eight_quadratic_every_item",
    validation: "leanok",
  },
});
