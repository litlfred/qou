import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-sum-is-weighted-character-sum",
  of: "prop:vertex-sum-is-weighted-character-sum",
  title: "Proof: On three strands the vertex-model sum, the weighted character sum and the Markov trace agree",
  uses: ["prop:vertex-sum-is-weighted-character-sum", "prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.ocneanu_frobenius_markov_H3_universal" },
});
