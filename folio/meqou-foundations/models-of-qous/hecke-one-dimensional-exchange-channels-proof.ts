import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-one-dimensional-exchange-channels",
  title: "Proof of prop:hecke-one-dimensional-exchange-channels",
  proves: "prop:hecke-one-dimensional-exchange-channels",
  uses: ["prop:hecke-one-dimensional-exchange-channels", "prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.SchurWeyl.ExchangeStatisticsAtOne.exchange_statistics" },
  tags: ["classical-limit", "hecke-algebra", "symmetric-group", "exclusion-channel", "symmetric-channel"],
});
