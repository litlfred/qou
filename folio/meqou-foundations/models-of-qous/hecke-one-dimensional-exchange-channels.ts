import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-one-dimensional-exchange-channels",
  renamedFrom: ["prop:exchange-statistics-at-one", "conj:kazhdan-lusztig-classical-limit"],
  title: "One-dimensional exchange channels of the Hecke algebra and their specialisation at $q = 1$",
  lean: {
    ref: "qou:QOU.SchurWeyl.ExchangeStatisticsAtOne.exchange_statistics",
    validation: "leanok",
  },
  uses: ["prop:hecke-standard-basis"],
  proofs: ["prf:hecke-one-dimensional-exchange-channels"],
  tags: ["classical-limit", "hecke-algebra", "symmetric-group", "exclusion-channel", "symmetric-channel"],
});
