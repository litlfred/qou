import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strands-as-bring-elliptic-quotients",
  of: "prop:strands-as-bring-elliptic-quotients",
  title: "Proof: The five strands as elliptic quotients of Bring's surface",
  uses: ["prop:strands-as-bring-elliptic-quotients"],
  lean: {
    ref: "qou:QOU.StandardModel.StrandQuotients.strands_are_elliptic_quotients",
  },
});
