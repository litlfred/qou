import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-words-carry-no-strand-sign",
  of: "prop:vertex-words-carry-no-strand-sign",
  title: "Proof: Products of photon vertices have writhe zero, and no strand of the nucleon word is singled out by its signed crossing number",
  uses: ["prop:vertex-words-carry-no-strand-sign"],
  lean: { ref: "qou:QOU.Nuclear.NucleonDownQuarkStrand.vertex_words_every_item" },
});
