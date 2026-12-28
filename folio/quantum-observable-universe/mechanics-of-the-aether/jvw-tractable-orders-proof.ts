import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jvw-tractable-orders",
  title: "Proof of the orders of the Jones-tractable points",
  lean: { ref: "qou:QOU.Information.JonesTractable.jvw_tractable_orders_every_item" },
  uses: ["prop:jvw-tractable-orders"],
});
