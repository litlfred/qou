import { proof } from "../../schema/builders";

export default proof({
  label: "prf:young-weights-not-superdimensions",
  of: "prop:young-weights-not-superdimensions",
  title: "Proof of no super-dimension of a vector space gives the three-strand block weights one, zero and minus one through its supertrace",
  lean: { ref: "qou:QOU.AlphaEM.YoungTrace.no_superdim_gives_young_trace" },
  uses: ["prop:young-weights-not-superdimensions"],
});
