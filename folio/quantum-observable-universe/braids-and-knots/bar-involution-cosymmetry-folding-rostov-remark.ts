import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-cosymmetry-folding-rostov",
  interprets: "thm:bar-involution-cosymmetry-folding",
  title:
    "Rostov Involutive-Operator Block-Diagonalization and Cosymmetry Degeneracy on Markov-Gram Cones",
  uses: ["def:bar-involution", "thm:bar-involution-cosymmetry-folding"],
  citations: ["karapetiants-samko2001", "yudovich1991", "vaksman-soibelman1988"],
  tags: [
    "bar-invariance",
    "involutive-operators",
    "cosymmetry",
    "rostov-school",
    "markov-trace",
  ],
});
