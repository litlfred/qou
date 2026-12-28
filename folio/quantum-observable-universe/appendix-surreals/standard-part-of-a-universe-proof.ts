import { proof } from "../../schema/builders";

export default proof({
  label: "prf:standard-part-of-universe",
  title: "Proof: the standard part of a surreal universe",
  uses: ["prop:standard-part-of-universe"],
  lean: { ref: "qou:QOU.StandardPartOfUniverse.standard_part_of_universe" },
});
