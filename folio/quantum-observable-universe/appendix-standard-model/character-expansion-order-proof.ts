import { proof } from "../../schema/builders";

export default proof({
  label: "prf:character-expansion-order",
  of: "prop:character-expansion-order",
  title: "Proof of in the full character expansion the string tension survives: the order is 8·Rt·Rx, reached only by the flat disc in the fundamental",
  lean: { ref: "qou:QOU.StandardModel.ColourCharacterExpansionOrder.leading_terms_are_flat_fundamental" },
  uses: ["prop:character-expansion-order"],
});
