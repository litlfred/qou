import { proof } from "../../schema/builders";

export default proof({
  lean: { ref: "qou:MathlibExt.StrandsJoined.joined_crossing", validation: "leanok" },
  of: "prop:strands-joined",
  uses: ["prop:strands-joined", "meqou-foundations:def:independent-strands"],
  label: "prf:strands-joined",
  title: "Proof of When two strands are parts of one",
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 17:45:10Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMK9PwrRiccmTFz25mMDGNN1) \"can we recast them very mathematcally as well as the physics?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\"" },
  ],
});
