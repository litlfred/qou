import { proof } from "../../schema/builders";

export default proof({
  label: "prf:murphy-octet-q-deformed-gmo",
  of: "prop:murphy-octet-q-deformed-gmo",
  title: "Proof of the orientation signs for the weighted Murphy operator",
  uses: ["prop:murphy-octet-q-deformed-gmo"],
  lean: { ref: "qou:QOU.EightfoldWay.MurphyOctetQDeformedGmo.q_deformed_gmo_every_item" },
});
