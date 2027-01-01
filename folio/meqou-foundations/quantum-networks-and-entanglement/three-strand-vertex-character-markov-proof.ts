import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-vertex-character-markov",
  renamedFrom: ["prf:vertex-sum-is-weighted-character-sum"],
  of: "prop:three-strand-vertex-character-markov",
  title: "Proof: On three strands the vertex-model sum, the weighted character sum and the Markov trace agree",
  uses: ["prop:three-strand-vertex-character-markov", "prop:hecke-standard-basis"],
  lean: { ref: "qou:HeckeTemperleyLieb.ThreeStrandCharacters.vertex_sum_is_weighted_character_sum" },
});
