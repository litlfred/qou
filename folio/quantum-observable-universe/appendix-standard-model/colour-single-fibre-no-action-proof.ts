import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-single-fibre-no-action",
  of: "prop:colour-single-fibre-no-action",
  title: "Proof of colour cannot act on the single-fibre three-strand states while commuting with the braiding and the fibre gauge algebra",
  lean: { ref: "qou:QOU.StandardModel.ColourOnSingleFibre.finrank_commutant_le_two" },
  uses: ["prop:colour-single-fibre-no-action"],
});
