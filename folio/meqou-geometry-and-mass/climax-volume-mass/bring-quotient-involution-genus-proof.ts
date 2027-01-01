import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-quotient-involution-genus",
  title: "Proof of the Bring order-two quotient genus and Habiro-norm identities",
  of: "prop:bring-quotient-involution-genus",
  uses: ["prop:bring-quotient-involution-genus"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonQuotientGenusReading.quotientHabiroNorm_one_factor" },
});
