import { proposition } from "../../schema/builders";

export default proposition({
  lean: { ref: "qou:MathlibExt.StrandsJoined.further_line_complete", validation: "leanok" },
  proofs: ["prf:further-line"],
  uses: ["def:standard-model", "prop:sm-anomalies"],
  label: "prop:further-line",
  title: "The charges of a further line",
  tags: ["hypercharge", "anomaly", "beyond-standard-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Items in Lean, namespace MathlibExt.StrandsJoined: 1 further_line; 2 further_line_span; 3 left_right_charge. Owner Carl 2026-12-29: 17:45:10Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMK9PwrRiccmTFz25mMDGNN1) \"can we recast them very mathematcally as well as the physics?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\"" },
  ],
});
