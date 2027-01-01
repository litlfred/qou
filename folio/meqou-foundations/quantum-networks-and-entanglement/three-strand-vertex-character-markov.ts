import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-vertex-character-markov",
  renamedFrom: ["prop:vertex-sum-is-weighted-character-sum"],
  title: "On three strands the vertex-model sum, weighted character sum, and Markov trace coincide",
  lean: {
    ref: "qou:HeckeTemperleyLieb.ThreeStrandCharacters.vertex_sum_is_weighted_character_sum",
    validation: "leanok",
  },
  uses: ["def:hecke-normal-form", "prop:hecke-three-strand-wedderburn"],
  proofs: ["prf:three-strand-vertex-character-markov"],
  cites: ["jones1987"],
  tags: ["hecke-algebra", "markov-trace", "vertex-model", "character", "schur-weyl"],
});
