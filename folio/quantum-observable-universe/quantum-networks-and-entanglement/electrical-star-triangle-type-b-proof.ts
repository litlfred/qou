import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-star-triangle-type-b",
  title: "Proof: the star–triangle move of type B",
  uses: ["prop:electrical-star-triangle-type-b", "prop:electrical-braid-relation"],
  lean: { ref: "qou:MathlibExt.Electrical.TypeB.typeB_move" },
});
