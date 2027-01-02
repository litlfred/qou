import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-dimension-with-a-long-first-row",
  of: "prop:q-dimension-with-a-long-first-row",
  title: "Proof: The $q$-dimension of a shape with a long first row",
  uses: ["prop:q-dimension-with-a-long-first-row"],
  lean: { ref: "qou:QOU.Mass.PaddedShapeLevelRational.qDim_cons_level_rational" },
});
