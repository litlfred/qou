import { proof } from "../../schema/builders";

export default proof({
  lean: { ref: "qou:MathlibExt.StrandsJoined.further_line", validation: "leanok" },
  of: "prop:further-line",
  uses: ["prop:further-line", "prop:sm-anomalies"],
  label: "prf:further-line",
  title: "Proof of The charges of a further line",
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 17:45:10Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMK9PwrRiccmTFz25mMDGNN1) \"can we recast them very mathematcally as well as the physics?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\"" },
  ],
});
