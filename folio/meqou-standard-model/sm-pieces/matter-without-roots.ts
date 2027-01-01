import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:matter-without-roots",
  title: "Matter crossings need no root of $q$",
  tags: ["standard-model", "crossing", "hypercharge", "volume-form"],
  proofs: ["prf:matter-without-roots"],
  lean: { ref: "qou:QOU.StandardModel.matter_without_roots", validation: "leanok" },
  uses: ["def:standard-model", "meqou-foundations:thm:volume-form-root-of-q", "meqou-foundations:prop:coherent-strands"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 21:58:55Z, option \"Yes, both in one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMH8qZg5sPqmdCJJ4a5SBvsu). Lean: QOU/StandardModel/MatterWithoutRoots.lean, any commutative ring, no sorry. matter_without_roots_of_datum checks the hypotheses in the explicit universes; split_transparent gives that V and W do not see each other from S0." },
  ],
});
