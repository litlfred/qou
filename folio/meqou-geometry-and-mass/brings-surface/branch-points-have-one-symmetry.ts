import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:branch-points-have-one-symmetry",
  title: "The branch points of the colour curve have one Möbius symmetry besides the identity",
  lean: { ref: "qou:QOU.Mass.BranchLocusStabiliser.sextic_stabiliser" },
  proofs: ["prf:branch-points-have-one-symmetry"],
  uses: ["prop:color-elliptic", "prop:colour-cubic-inversion-symmetry"],
  tags: ["brings-surface", "discriminant", "symmetry", "invariant-theory"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 1). Lean, sorry-free: (a) `BranchLocusStabiliser.sextic_stabiliser` (module BranchLocusStabiliserFull), which works with the seven coefficient equations and explicit linear combinations; the written proof with covariants is a different one, and its forms i, l, m were computed with a computer algebra system. (b) `ColourCubicDiscriminantReal.colourDiscriminant_pos`. The discriminant of D(z,1) and the two sentences on the colour curve after the statement are on paper only." },
  ],
});
