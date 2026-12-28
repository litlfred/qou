import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quartet-weight-not-port-share",
  title: "Proof that the quartet weight is not a reallocation of ports",
  uses: ["prop:quartet-weight-not-port-share"],
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.quartet_share_every_item" },
});
