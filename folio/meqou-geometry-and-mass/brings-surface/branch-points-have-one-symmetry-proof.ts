import { proof } from "../../schema/builders";

export default proof({
  label: "prf:branch-points-have-one-symmetry",
  of: "prop:branch-points-have-one-symmetry",
  title: "Proof: The branch points of the colour curve have one Möbius symmetry besides the identity",
  uses: ["prop:branch-points-have-one-symmetry"],
  lean: { ref: "qou:QOU.Mass.BranchLocusStabiliser.sextic_stabiliser" },
});
