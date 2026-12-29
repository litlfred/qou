import { proof } from "../../schema/builders";

export default proof({
  label: "prf:murphy-octet-middle-orders",
  of: "prop:murphy-octet-middle-orders",
  title: "Proof of the Murphy-operator signs in the other flavour orders",
  uses: ["prop:murphy-octet-middle-orders"],
  lean: { ref: "qou:QOU.EightfoldWay.MurphyOctetMiddleOrders.gmo_lock_fails_USD" },
});
