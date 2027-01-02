import { proof } from "../../schema/builders";

export default proof({
  label: "prf:five-one-and-ten-one-thirty-two-share-every-skein-value",
  of: "prop:five-one-and-ten-one-thirty-two-share-every-skein-value",
  title: "Proof: The knots 5_1 and 10_132 have the same value for every HOMFLY–PT skein rule",
  uses: ["prop:five-one-and-ten-one-thirty-two-share-every-skein-value"],
  lean: { ref: "qou:BraidKnotOctonion.FiveOneTenOneThirtyTwo.Skein.skein_value" },
});
