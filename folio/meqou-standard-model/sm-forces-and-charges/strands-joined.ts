import { proposition } from "../../schema/builders";

export default proposition({
  lean: { ref: "qou:MathlibExt.StrandsJoined.strands_joined_complete", validation: "leanok" },
  proofs: ["prf:strands-joined"],
  uses: ["meqou-foundations:def:independent-strands"],
  label: "prop:strands-joined",
  title: "When two strands are parts of one",
  tags: ["force", "beyond-standard-model", "braiding"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Items in Lean, namespace MathlibExt.StrandsJoined: 1 Separated.no_maps; 2 joined_crossing, no_joined_sum; 3 cross_mixes, cross_plain, cross_equal, cross_sq, turn_swaps, turn_not_scalar; 4 twelve. That the letters of item 3 are those of the vector module of SU_q(n) is standard and is not formalized. Owner Carl 2026-12-29: 17:45:10Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMK9PwrRiccmTFz25mMDGNN1) \"can we recast them very mathematcally as well as the physics?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\"" },
  ],
});
