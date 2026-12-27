import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-averaged-crossing-is-charge-symmetric",
  of: "prop:colour-averaged-crossing-is-charge-symmetric",
  title: "Proof: The colour-averaged crossing squares to a scalar and is charge symmetric",
  uses: ["prop:colour-averaged-crossing-is-charge-symmetric"],
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.colour_sector_charge_conjugation_and_zero_nucleon_charm" },
});
