import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-on-allowed-states",
  of: "prop:braid-on-allowed-states",
  title: "Two positive exchanges with the braid relation are equal",
  lean: { ref: "qou:QOU.Nuclear.AllowedExchange.positive_exchange_eq" },
  uses: ["prop:braid-on-allowed-states"],
});
