import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strands-turn-by-every-angle",
  of: "prop:three-strands-turn-by-every-angle",
  title: "The square of the commutator is a negative number on the two-dimensional representation",
  lean: { ref: "qou:QOU.QBeta.EigenphaseAnyAngle.turn_quadratic" },
  uses: ["meqou-foundations:def:hecke-normal-form"],
});
