import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exchange-statistics-at-one",
  title: "Proof of the exchange statistics at $q = 1$",
  of: "prop:exchange-statistics-at-one",
  uses: ["prop:exchange-statistics-at-one", "meqou-foundations:prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.SchurWeyl.ExchangeStatisticsAtOne.exchange_statistics" },
});
